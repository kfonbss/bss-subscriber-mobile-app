import 'package:dartz/dartz.dart';
import 'package:kfon_subscriber/core/util/dev_log.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/error/failure.dart';
import 'package:kfon_subscriber/core/network/api_response.dart';
import 'package:kfon_subscriber/core/network/dio_client.dart';
import 'package:kfon_subscriber/core/network/railwire_api.dart';
import 'package:kfon_subscriber/features/change_plan/data/models/railwire_online_amount_model.dart';
import 'package:kfon_subscriber/features/change_plan/data/models/railwire_package_change_model.dart';
import 'package:kfon_subscriber/features/change_plan/data/source/railwire_online_amount_source.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/discount_details_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/package_new_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/package_tab_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/paginated_packages_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/payment_gateway_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/recharge_change_plan_redirect_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/recharge_payment_status_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/seasonal_discount_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/params/get_all_packages_parms.dart';
import 'package:kfon_subscriber/features/change_plan/domain/params/recharge_change_plan_params.dart';
import 'package:kfon_subscriber/features/change_plan/domain/params/subscriber_discount_request_params.dart';
import 'package:kfon_subscriber/features/change_plan/domain/repository/change_plan_repository.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/pages/components/razorpay_checkout.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/pages/components/url_redirect_checkout.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/service_locator.dart';

/// RailWire recharge renews the current plan: `onlineamount` gives the amount
/// (which Home passes in as the package's renewal fee) and the gateways. As in
/// the old RailWire app, Atom opens its `prepare_atom_gate_way` page, Razorpay
/// opens its SDK with `prepare_razorpay_gate_way`'s options, and both are
/// confirmed with `atom_trans_check`. There are no plan or discount APIs yet.
class RailwireChangePlanRepositoryImp extends ChangePlanRepository {
  RailwireChangePlanRepositoryImp({
    required RailwireOnlineAmountSource onlineAmount,
  }) : _onlineAmount = onlineAmount;

  final RailwireOnlineAmountSource _onlineAmount;

  /// The recharge page shows `assets/images/<name lowercased>.png`.
  static const _razorpay = PaymentGatewayEntity(
    id: 'RAZORPAY',
    masterId: 0,
    code: 'RAZORPAY',
    name: 'Razorpay',
    icon: '',
    isActive: true,
  );
  static const _atom = PaymentGatewayEntity(
    id: 'ATOM',
    masterId: 0,
    code: 'ATOM',
    name: 'Atom',
    icon: '',
    isActive: true,
  );

  /// `recharge_history` is asked for orders placed since the payment started,
  /// allowing for a slightly different server clock.
  static const _orderClockSlack = Duration(minutes: 5);
  static const _orderLookupAttempts = 3;
  static const _orderLookupInterval = Duration(seconds: 2);

  /// The current payment, for its status check.
  String _paymentGateway = '';
  DateTime? _paymentStartedAt;
  double _paymentAmount = 0;

  @override
  Future<Either<Failure, List<PaymentGatewayEntity>>>
  getPaymentGateways() async {
    final online = await _onlineAmount.shared();
    return Right([
      if (ApiUrls.railwireRazorpayInApp && online.razorpayEnabled) _razorpay,
      if (online.atomEnabled) _atom,
    ]);
  }

  /// No seasonal discount, so the recharge page asks for the order summary
  /// next and gets no discount either.
  @override
  Future<Either<Failure, SeasonalDiscountEntity>> getSeasonalDiscount(
    String packageId,
  ) async => const Right(SeasonalDiscountEntity());

  /// The order summary, with no discount and no wallet. Changing to a plan
  /// from `Subpackagechange` is previewed with `verifyplanchange`, which gives
  /// its fee and validity days, and a refused change is shown as an error.
  /// Renewing the current plan costs the `onlineamount` amount. The recharge
  /// page only enables Proceed to pay once it has a summary, so an empty list
  /// (nothing to pay) keeps it disabled.
  @override
  Future<Either<Failure, List<DiscountDetailsEntity>>> getSubscriberDiscounts(
    List<SubscriberDiscountRequestParams> params,
  ) async {
    final packageId = params.isEmpty ? '' : params.first.packageId;
    // Renewing the current plan only needs onlineamount (usually kept from
    // Home). Subpackagechange never lists the current plan, so waiting for
    // it only delayed the summary, and with it Proceed to pay.
    if (params.isNotEmpty && params.first.isRenewal) {
      return _renewalSummary(await _onlineAmount.shared());
    }

    final (online, change) =
        await (_onlineAmount.shared(), RailwirePackageChangeModel.fetch()).wait;
    final model = change.fold<RailwirePackageChangeModel?>(
      (_) => null,
      (model) => model,
    );
    final newPlan =
        model?.plans.where((plan) => plan.packageId == packageId).firstOrNull;

    if (model != null && newPlan != null) {
      final preview = await model.preview(newPlan);
      return preview.map(
        (preview) =>
            preview.newPlanFee <= 0
                ? const <DiscountDetailsEntity>[]
                : [
                  // The current balance is offered as the wallet, which is
                  // what applyplan_subscirber pays the change from.
                  _summary(
                    preview.newPlanFee,
                    preview.newPlanFee,
                    0,
                    validity: preview.totalDays > 0 ? preview.totalDays : null,
                    walletBalance: preview.currentBalance,
                  ),
                ],
      );
    }
    return _renewalSummary(online);
  }

  /// Renewing the current plan costs the `onlineamount` amount.
  Either<Failure, List<DiscountDetailsEntity>> _renewalSummary(
    RailwireOnlineAmountModel online,
  ) {
    if (online.amount <= 0) return const Right([]);
    return Right([
      _summary(online.packageFee, online.amount, online.gstAmount),
    ]);
  }

  DiscountDetailsEntity _summary(
    double fee,
    double total,
    double gst, {
    int? validity,
    double? walletBalance,
  }) => DiscountDetailsEntity(
    validity: validity,
    packageFee: fee,
    totalDiscount: 0,
    discountedFee: fee,
    discountRate: 0,
    gstAmount: gst,
    baseAmount: fee,
    finalAmount: total,
    appliedRules: const [],
    walletEligible: walletBalance != null,
    walletBalance: walletBalance,
  );

  /// Opens Atom's payment page from `prepare_atom_gate_way`, or Razorpay's SDK
  /// from `prepare_razorpay_gate_way` ([_startRazorpay]). A plan change goes
  /// to [_applyPlanChange] instead. No payment starts while an earlier one is
  /// pending ([_pendingPaymentFailure]).
  @override
  Future<Either<Failure, RechargeChangePlanResponseEntity>> rechargeChangePlan(
    RechargeChangePlanParams params,
  ) async {
    // The payment or plan change changes what onlineamount returns.
    _onlineAmount.clear();
    if (params.changePlan) return _applyPlanChange(params);

    final pending = await _pendingPaymentFailure();
    if (pending != null) return Left(pending);

    final gateway = params.gateway ?? '';
    if (gateway == _razorpay.code) return _startRazorpay(params);
    if (gateway != _atom.code) return Left(RailwireApi.unavailable);

    final result = await RailwireApi.post(
      ApiUrls.railwirePrepareAtomURL,
      (session) => session.byUsername,
    );
    return result.flatMap((data) {
      final pageUrl = data['PAYGATEWAY']?.toString().trim() ?? '';
      if (!(Uri.tryParse(pageUrl)?.hasScheme ?? false)) {
        return Left(ServerFailure(appL10n.unableToStartPayment));
      }
      _paymentGateway = gateway;
      _paymentStartedAt = DateTime.now();
      _paymentAmount = params.amount;
      // Empty until the API returns it; the status check then looks it up.
      final orderId = data['ordernumber']?.toString().trim() ?? '';
      return Right(
        RechargeChangePlanResponseEntity(
          gatewayType: gateway,
          orderId: orderId,
          redirect: RechargeChangePlanRedirectEntity(
            type: UrlRedirectCheckout.redirectType,
            actionUrl: pageUrl,
            method: 'GET',
            params: const {},
            orderId: orderId,
          ),
        ),
      );
    });
  }

  /// As the old RailWire app: while `onlineamount` reports an earlier payment
  /// as pending, its `transcationid` is checked with `atom_trans_check` (which
  /// updates it on RailWire's side) and no new payment starts, so the
  /// subscriber can't pay twice. Null when nothing is pending.
  Future<Failure?> _pendingPaymentFailure() async {
    final online = await _onlineAmount.fetch();
    if (!online.isPaymentPending) return null;

    final orderNumber = online.transactionId;
    if (orderNumber.isNotEmpty) {
      final session = await RailwireSession.current();
      if (session != null) {
        try {
          final json = await sl<DioClient>().postRailwire(
            ApiUrls.railwireAtomTransCheckURL,
            data: {...session.byUsername, 'ordernumber': orderNumber},
          );
          devLog('💳 pending payment check: $json');
        } catch (e) {
          devLog('❌ pending payment check failed: $e');
        }
      }
    }
    // The check may have changed the amount or the pending flag.
    _onlineAmount.clear();
    return ServerFailure(appL10n.previousPaymentPending);
  }

  /// As the old RailWire app: `prepare_razorpay_gate_way` returns Razorpay's
  /// checkout options in `data.Message` (with `data.STATUS`, not
  /// `data.status`, so it isn't read with [RailwireApi.post]). They open in
  /// Razorpay's SDK as they are, so `notes` and `prefill` reach Razorpay.
  Future<Either<Failure, RechargeChangePlanResponseEntity>> _startRazorpay(
    RechargeChangePlanParams params,
  ) async {
    final session = await RailwireSession.current();
    if (session == null) {
      return Left(AuthFailure(appL10n.yourSessionHasExpiredPleaseLogIn));
    }

    try {
      final json = await sl<DioClient>().postRailwire(
        ApiUrls.railwirePrepareRazorpayURL,
        // Only `stcode` and `username`, as the old RailWire app sends.
        data: session.byUsername,
      );
      final data = json['data'];
      final options = data is Map<String, dynamic> ? data['Message'] : null;
      if (json['STATUS'] != true || options is! Map<String, dynamic>) {
        final message =
            (json['msg'] ?? (options is String ? options : null))?.toString() ??
            '';
        return Left(
          ServerFailure(
            message.isNotEmpty ? message : appL10n.unableToStartPayment,
          ),
        );
      }

      final key = options['key']?.toString().trim() ?? '';
      final orderId = options['order_id']?.toString().trim() ?? '';
      final amount = options['amount']?.toString().trim() ?? '';
      if (key.isEmpty || orderId.isEmpty || amount.isEmpty) {
        devLog('❌ Razorpay options incomplete, got: ${options.keys}');
        return Left(ServerFailure(appL10n.unableToStartPayment));
      }

      _paymentGateway = _razorpay.code;
      _paymentStartedAt = DateTime.now();
      _paymentAmount = params.amount;
      return Right(
        RechargeChangePlanResponseEntity(
          gatewayType: _razorpay.code,
          orderId: orderId,
          redirect: RechargeChangePlanRedirectEntity(
            type: RazorpayCheckout.redirectType,
            actionUrl: null,
            method: 'SDK',
            params: {
              'razorpayKeyId': key,
              'razorpayOrderId': orderId,
              'amount': amount,
              'currency': options['currency']?.toString() ?? 'INR',
            },
            orderId: orderId,
            options: options,
          ),
        ),
      );
    } catch (e) {
      return Left(APIResponse.fromError(e).failure);
    }
  }

  /// Changes the plan with `applyplan_subscirber`, paid from the current
  /// balance (offered as the wallet). A gateway can't pay for it: neither
  /// prepare API takes the new plan, so the payment would renew the current
  /// one. On success the recharge page shows its wallet success sheet.
  Future<Either<Failure, RechargeChangePlanResponseEntity>> _applyPlanChange(
    RechargeChangePlanParams params,
  ) async {
    final paysFromBalance =
        params.useWallet && (params.gateway?.isEmpty ?? true);
    if (!paysFromBalance) {
      return Left(ServerFailure(appL10n.changePlanPaymentUnavailable));
    }

    final change = await RailwirePackageChangeModel.fetch();
    final applied = await change.fold<Future<Either<Failure, String>>>(
      (failure) async => Left(failure),
      (model) => model.apply(params.packageId),
    );
    return applied.map(
      (message) => RechargeChangePlanResponseEntity(
        gatewayType: 'WALLET',
        orderId: '',
        activated: true,
        message: message,
      ),
    );
  }

  /// Confirms the payment with `atom_trans_check`, for Razorpay too, as the
  /// old RailWire app does ([_razorpayOrderNumber]). Never reports PENDING:
  /// the recharge page would show a pending payment as successful, so an
  /// unclear result is a failure with the API's message.
  @override
  Future<Either<Failure, RechargePaymentStatusEntity>> getRechargePaymentStatus(
    String orderId,
  ) async {
    _onlineAmount.clear();
    final isRazorpay = _paymentGateway == _razorpay.code;
    final orderNumber =
        isRazorpay
            ? await _razorpayOrderNumber()
            : orderId.isNotEmpty
            ? orderId
            : await _latestOrderNumber();
    if (orderNumber == null) {
      return Left(ServerFailure(appL10n.paymentNotConfirmed));
    }

    final session = await RailwireSession.current();
    if (session == null) {
      return Left(AuthFailure(appL10n.yourSessionHasExpiredPleaseLogIn));
    }

    try {
      // Read directly: Atom's successful check currently comes back with
      // STATUS false, which RailwireApi.post would treat as an error.
      final json = await sl<DioClient>().postRailwire(
        ApiUrls.railwireAtomTransCheckURL,
        data: {...session.byUsername, 'ordernumber': orderNumber},
      );
      final data =
          json['data'] is Map<String, dynamic>
              ? json['data'] as Map<String, dynamic>
              : const <String, dynamic>{};
      final message = (data['Message'] ?? json['msg'])?.toString() ?? '';
      final status = paymentStatusOf(
        paymentStatus: data['payment_status']?.toString(),
        message: message,
      );
      if (status == null) {
        return Left(
          ServerFailure(
            message.isNotEmpty ? message : appL10n.paymentNotConfirmed,
          ),
        );
      }

      final amount = RailwireApi.toDouble(data['amount']);
      return Right(
        RechargePaymentStatusEntity(
          orderId: orderNumber,
          gatewayType: isRazorpay ? _razorpay.code : _atom.code,
          txnId: data['txnid']?.toString() ?? orderNumber,
          referenceNo: orderNumber,
          transactionDate: DateTime.now().toIso8601String(),
          amount: amount > 0 ? amount : _paymentAmount,
          paymentStatus: status,
        ),
      );
    } catch (e) {
      return Left(APIResponse.fromError(e).failure);
    }
  }

  /// As the old RailWire app: after Razorpay, a fresh `onlineamount`'s
  /// `transcationid` is the order `atom_trans_check` takes. Falls back to the
  /// newest `recharge_history` order.
  Future<String?> _razorpayOrderNumber() async {
    final online = await _onlineAmount.fetch();
    if (online.transactionId.isNotEmpty) return online.transactionId;
    return _latestOrderNumber();
  }

  /// SUCCESS, FAILED, or null when unclear. Uses `payment_status` when the API
  /// sends it, otherwise the message (e.g. "Transaction Successful").
  static String? paymentStatusOf({String? paymentStatus, String message = ''}) {
    final explicit = paymentStatus?.trim().toUpperCase() ?? '';
    if (explicit == 'SUCCESS' || explicit == 'FAILED') return explicit;

    final text = message.toLowerCase();
    // "Unsuccessful" contains "success", so failures are checked first.
    const failures = [
      'unsuccess',
      'fail',
      'declin',
      'cancel',
      'abort',
      'reject',
    ];
    if (failures.any(text.contains)) return 'FAILED';
    if (text.contains('success')) return 'SUCCESS';
    return null;
  }

  /// The newest order in `recharge_history` placed since the payment
  /// started, retried briefly because the order can appear late. Its `txnid`
  /// is what the `*_trans_check` APIs take as `ordernumber`; the history's own
  /// `ordernumber` is the gateway's id.
  Future<String?> _latestOrderNumber() async {
    final startedAt = _paymentStartedAt;
    if (startedAt == null) return null;
    final since = startedAt.subtract(_orderClockSlack);

    for (var attempt = 1; attempt <= _orderLookupAttempts; attempt++) {
      final result = await RailwireApi.post(
        ApiUrls.railwireRechargeHistoryURL,
        (session) => {...session.byUsername, 'history_type': '2'},
      );
      final orderNumber = result.fold<String?>((_) => null, (data) {
        String? latest;
        DateTime? latestTime;
        for (final order
            in (data['recharge_details'] as List<dynamic>? ?? [])
                .whereType<Map<String, dynamic>>()) {
          final time = DateTime.tryParse('${order['order_time']}');
          final number = order['txnid']?.toString().trim() ?? '';
          if (time == null || number.isEmpty || time.isBefore(since)) continue;
          if (latestTime == null || time.isAfter(latestTime)) {
            latest = number;
            latestTime = time;
          }
        }
        return latest;
      });
      if (orderNumber != null) return orderNumber;
      if (attempt < _orderLookupAttempts) {
        await Future<void>.delayed(_orderLookupInterval);
      }
    }
    return null;
  }

  @override
  Future<Either<Failure, void>> notifyRazorpayPayment({
    required String orderId,
    required Map<String, String> razorpayResponse,
  }) async => Left(RailwireApi.unavailable);

  /// The plans the subscriber can change to, from `Subpackagechange`.
  @override
  Future<Either<Failure, PackageNewEntity>> getPackages(
    GetAllPackagesParams params,
  ) async {
    final result = await RailwirePackageChangeModel.fetch();
    return result.map(
      (model) => RailwirePackageChangeModel.packagePage(
        model.matching(params.search),
        params.page,
        params.size,
      ),
    );
  }

  /// The Change plan screen's list, from `Subpackagechange`. Only the name
  /// search applies: the plans have no type, kind or speed to filter by.
  @override
  Future<Either<Failure, PaginatedPackagesEntity>> getSeasonalPackages({
    required int page,
    required int size,
    required String subscriberId,
    required String packageId,
    String? type,
    String? targetKind,
    String? subscriptionType,
    String? packageType,
    String? search,
    int? speedMbps,
  }) async {
    final result = await RailwirePackageChangeModel.fetch();
    return result.map(
      (model) => RailwirePackageChangeModel.paginatedPage(
        model.matching(search),
        page,
        size,
      ),
    );
  }

  /// RailWire only has a change-plan list, so that's the one tab.
  @override
  Future<Either<Failure, PackageTabEntity>> getPackageTabs({
    required String subscriberId,
    required String packageId,
  }) async => Right(
    PackageTabEntity(
      subscriberId: subscriberId,
      packageId: packageId,
      changePackage: const EligibilityEntity(eligible: true),
    ),
  );
}
