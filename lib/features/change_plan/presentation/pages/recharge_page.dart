import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kfon_subscriber/core/util/extensions.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/core/error/failure.dart';
import 'package:kfon_subscriber/core/painter/dashed_line_painter.dart';
import 'package:kfon_subscriber/core/util/data_volume_format.dart';
import 'package:kfon_subscriber/core/util/dialog_util.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/features/change_plan/data/source/gateway_service_charges.dart';
import 'package:kfon_subscriber/features/change_plan/data/source/railwire_online_amount_source.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/discount_details_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/package_new_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/payment_gateway_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/params/recharge_change_plan_params.dart';
import 'package:kfon_subscriber/features/change_plan/domain/repository/change_plan_repository.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/bloc/discount_bloc.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/bloc/discount_event.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/bloc/discount_state.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/pages/payment_webview_page.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/pages/components/gateway_charges_sheet.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/pages/components/razorpay_checkout.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/pages/components/url_redirect_checkout.dart';
import 'package:kfon_subscriber/features/home/presentation/bloc/home_bloc.dart';
import 'package:kfon_subscriber/features/home/presentation/bloc/home_event.dart';
import 'package:kfon_subscriber/features/home/presentation/bloc/home_state.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/service_locator.dart';
import 'package:kfon_subscriber/shared/widgets/common_app_bar.dart';
import 'package:kfon_subscriber/shared/widgets/primary_button.dart';
import 'package:kfon_subscriber/shared/widgets/secondary_button.dart';
import 'package:kfon_subscriber/shared/widgets/retry_widget.dart';
import 'package:kfon_subscriber/shared/widgets/shimmer/list_shimmers.dart';
import 'package:kfon_subscriber/shared/widgets/shimmer/shimmer_base.dart';
import 'package:kfon_subscriber/shared/widgets/shimmer/shimmer_box.dart';
import 'package:kfon_subscriber/core/constant/app_assets.dart';

class RechargePage extends StatefulWidget {
  final PackageInfoEntity package;
  final String? referralCode;
  final bool isChangePlan;

  const RechargePage({
    super.key,
    required this.isChangePlan,
    required this.package,
    this.referralCode,
  });

  @override
  State<RechargePage> createState() => _RechargePageState();
}

class _RechargePageState extends State<RechargePage> {
  late TextEditingController _referralController;
  late DiscountBloc _discountBloc;

  final DialogUtil _dialogUtil = DialogUtil();

  /// True while the "verifying payment" loader dialog is on screen.
  bool _verifyingDialogOpen = false;

  /// RailWire recharge only: `onlineamount` reports an earlier payment as
  /// pending, so Check Status replaces Proceed to pay, as in the old RailWire
  /// app. Always false for other brands and for a plan change.
  bool _railwirePaymentPending = false;
  bool _checkingPaymentStatus = false;

  /// RailWire recharge only: `onlineamount` hasn't answered yet, or it failed
  /// ([_railwireUnavailable] is then its message). The page shows a loader or
  /// that message instead of a recharge it can't do.
  late bool _railwireLoading = _checksRailwirePending;
  String? _railwireUnavailable;

  /// RailWire refused recharge (e.g. "Recharge option will be available on
  /// 23-Dec-2026!"), so trying again won't help, unlike a network failure.
  bool _railwireRefused = false;

  bool get _checksRailwirePending => ApiUrls.isRailwire && !widget.isChangePlan;

  static const _backdropColor = AppColor.kBlack50;
  static const _dialogContainerDecoration = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.all(Radius.circular(20)),
  );

  static final _dashedPainter = DashedLinePainter(
    color: AppColor.kBlack10,
    strokeWidth: 1,
  );
  static final _totalDividerPainter = DashedLinePainter(
    color: AppColor.kTotalDivider,
    strokeWidth: 1,
  );

  static final _currency = rupeeFormat;

  static const _cardShadows = [
    BoxShadow(color: AppColor.kBlack2, blurRadius: 3, offset: Offset(0, 1)),
    BoxShadow(color: AppColor.kBlack3, blurRadius: 10, offset: Offset(0, 2)),
  ];

  static TextStyle _textStyle(
    double size,
    FontWeight weight,
    Color color, {
    double? height,
    double? letterSpacing,
  }) => TextStyle(
    fontFamily: 'GeneralSans',
    fontSize: size.sp,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );

  @override
  void initState() {
    super.initState();
    _referralController = TextEditingController(
      text: widget.referralCode ?? '',
    );
    _discountBloc = DiscountBloc(repository: sl<ChangePlanRepository>());
    _discountBloc
      ..add(GetSeasonalId(packageId: widget.package.id))
      ..add(const LoadPaymentGateways());
    if (_checksRailwirePending) _applyRailwireOnline();
  }

  /// Reads `onlineamount` for the RailWire states: whether a payment is
  /// pending (Check Status), or why recharge isn't possible. Reuses the call
  /// the gateways and summary already make, unless [fresh].
  Future<void> _applyRailwireOnline({bool fresh = false}) async {
    final source = sl<RailwireOnlineAmountSource>();
    final result =
        fresh ? await source.fetchResult() : await source.sharedResult();
    if (!mounted) return;
    setState(() {
      _railwireLoading = false;
      result.fold(
        (failure) {
          _railwireRefused = failure is RailwireRechargeRefused;
          _railwireUnavailable =
              _railwireRefused || failure is AuthFailure
                  ? failure.message
                  : context.bssSubL10n.rechargeDetailsLoadFailed;
          _railwirePaymentPending = false;
        },
        (online) {
          _railwireUnavailable = null;
          _railwirePaymentPending = online.isPaymentPending;
        },
      );
    });
  }

  /// After RailWire's Atom page, as the old RailWire app: no status check,
  /// just a fresh `onlineamount` (Check Status shows while it's pending, and
  /// RailWire's message once recharge is no longer possible) and the amount
  /// and Home reloaded.
  Future<void> _reloadAfterRailwirePayment() async {
    await _applyRailwireOnline(fresh: true);
    if (!mounted) return;
    context.read<HomeBloc>().add(const GetHomeData(loadPackage: true));
    _reloadAmount();
  }

  /// A RailWire error, e.g. a payment refused while an earlier one is
  /// pending, or a Razorpay payment the status check couldn't confirm. A
  /// fresh `onlineamount` decides what to say: a pending payment isn't a
  /// failure (Check Status then shows), and once RailWire refuses recharge
  /// the page shows its message instead.
  Future<void> _showRailwireError(String error) async {
    await _applyRailwireOnline(fresh: true);
    if (!mounted || _railwireUnavailable != null) return;
    if (_railwirePaymentPending) {
      _dialogUtil.showCustomSnackbar(
        context: context,
        content: context.bssSubL10n.paymentStillProcessing,
        backgroundColor: AppColor.kPendingOrange,
      );
    } else {
      _dialogUtil.showCustomSnackbar(
        context: context,
        content: error,
        backgroundColor: AppColor.kSuspendedStatusText,
      );
    }
  }

  /// Back from RailWire's Atom page: straight to Home with its data reloaded,
  /// rather than this page (which would only say recharge isn't available
  /// once the payment went through). A fresh `onlineamount` decides the note
  /// on Home: RailWire refusing recharge means the payment went through; a
  /// pending payment waits for Check Status here.
  Future<void> _returnHomeAfterRailwirePayment() async {
    final navigator = Navigator.of(context);
    final l10n = context.bssSubL10n;
    // Home shows its shimmer until the new plan and values arrive; the note
    // waits for them, so it never sits on top of the shimmer.
    final homeBloc = context.read<HomeBloc>();
    final homeLoaded = homeBloc.stream
        .firstWhere((s) => s is GetDataSuccess || s is GetDataFailure)
        .timeout(const Duration(seconds: 30), onTimeout: () => homeBloc.state);
    homeBloc.add(const GetHomeData(loadPackage: true, showLoader: true));
    navigator.popUntil((route) => route.isFirst);

    final (result, _) =
        await (
          sl<RailwireOnlineAmountSource>().fetchResult(),
          homeLoaded,
        ).wait;
    final homeContext = navigator.context;
    if (!homeContext.mounted) return;
    result.fold(
      (failure) {
        if (failure is! RailwireRechargeRefused) return;
        _dialogUtil.showCustomSnackbar(
          context: homeContext,
          content: l10n.rechargeSuccessPlanUpdated,
          backgroundColor: AppColor.kSuccessGreen,
        );
      },
      (online) {
        if (!online.isPaymentPending) return;
        _dialogUtil.showCustomSnackbar(
          context: homeContext,
          content: l10n.paymentProcessingOpenRecharge,
          backgroundColor: AppColor.kPendingOrange,
        );
      },
    );
  }

  /// RailWire Razorpay closed without success (failed or cancelled). As the
  /// old RailWire app, `onlineamount` and `atom_trans_check` run first, as
  /// the SDK's error doesn't always mean the money wasn't taken; the
  /// outcome they give decides what's shown:
  /// - RailWire refusing recharge: it went through, so Home, as after Atom.
  /// - Still pending: Check Status here, with a note.
  /// - Otherwise: the failure dialog, as the old app's Error screen.
  Future<void> _afterRailwireRazorpayFailure(double amount) async {
    _showVerifyingDialog(context);
    final result =
        await sl<RailwireOnlineAmountSource>().checkLatestPayment();
    if (!mounted) return;
    _closeVerifyingDialog(context);

    if (result.fold((f) => f is RailwireRechargeRefused, (_) => false)) {
      await _returnHomeAfterRailwirePayment();
      return;
    }
    await _applyRailwireOnline();
    if (!mounted) return;
    if (_railwirePaymentPending) {
      _dialogUtil.showCustomSnackbar(
        context: context,
        content: context.bssSubL10n.paymentStillProcessing,
        backgroundColor: AppColor.kPendingOrange,
      );
      return;
    }
    _reloadAmount();
    _showTopUpFailDialog(amount, context);
  }

  /// Opens the page again, so its amount and gateways load from scratch.
  void _retryRailwireRecharge() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder:
            (_, _, _) => RechargePage(
              package: widget.package,
              referralCode: widget.referralCode,
              isChangePlan: widget.isChangePlan,
            ),
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
  }

  /// Reloads the order summary. The one-shot status (e.g. the gateway
  /// redirect) is cleared first, or the reload would reopen the gateway.
  void _reloadAmount() {
    _discountBloc
      ..add(const UpdateRechargeUi())
      ..add(GetSeasonalId(packageId: widget.package.id));
  }

  /// Check Status: `atom_trans_check` on the pending order, then a fresh
  /// `onlineamount` decides the message. Once nothing is pending, the page
  /// reloads its amount and Proceed to pay comes back.
  Future<void> _onCheckPaymentStatus() async {
    final l10n = context.bssSubL10n;
    setState(() => _checkingPaymentStatus = true);
    final result = await sl<RailwireOnlineAmountSource>().checkPendingPayment();
    if (!mounted) return;
    setState(() {
      _checkingPaymentStatus = false;
      if (result == RailwirePendingCheck.cleared) {
        _railwirePaymentPending = false;
      }
    });

    switch (result) {
      case RailwirePendingCheck.cleared:
        // Fresh from the check: RailWire may now refuse recharge, as the
        // payment went through.
        _applyRailwireOnline();
        context.read<HomeBloc>().add(const GetHomeData(loadPackage: true));
        _reloadAmount();
        _dialogUtil.showCustomSnackbar(
          context: context,
          content: l10n.paymentStatusUpdated,
          backgroundColor: AppColor.kSuccessGreen,
        );
      case RailwirePendingCheck.stillPending:
        _dialogUtil.showCustomSnackbar(
          context: context,
          content: l10n.paymentStillProcessing,
          backgroundColor: AppColor.kPendingOrange,
        );
      case RailwirePendingCheck.noOrderNumber:
        _dialogUtil.showCustomSnackbar(
          context: context,
          content: l10n.orderNumberNotFound,
          isError: true,
        );
      case RailwirePendingCheck.failed:
        _dialogUtil.showCustomSnackbar(
          context: context,
          content: l10n.paymentStatusCheckFailed,
          isError: true,
        );
    }
  }

  @override
  void dispose() {
    _referralController.dispose();
    _discountBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.bssSubL10n;

    return BlocConsumer<DiscountBloc, DiscountState>(
      bloc: _discountBloc,
      listener: (context, state) {
        // Payment-status check after the gateway: block the page with a
        // loader until the backend confirms (it polls for a few seconds).
        if (state.status == RechargeStatus.paymentVerifying) {
          _showVerifyingDialog(context);
          return;
        }
        _closeVerifyingDialog(context);

        if (state.status == RechargeStatus.seasonalIDSuccess) {
          _discountBloc.add(
            FetchTopUpDiscount(
              packageId: widget.package.id,
              isRenewal: !widget.isChangePlan,
              seasonId: state.seasonalDiscountEntity!.seasonId,
              referral: false,
              referralCode: '',
            ),
          );
        } else if (state.status == RechargeStatus.paymentRedirectSuccess &&
            state.redirectEntity != null) {
          final redirect = state.redirectEntity!;
          // PaymentWebViewPage opens the Razorpay SDK, or posts the
          // gateway form in a WebView for the others.
          final Future<PaymentOutcome?> payment =
              Navigator.push<PaymentOutcome>(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => PaymentWebViewPage(redirectEntity: redirect),
                ),
              );
          payment.then((outcome) {
            final result = outcome?.status;
            if (!context.mounted) return;
            // RailWire's Atom page (only RailWire sends URL_REDIRECT).
            if (UrlRedirectCheckout.supports(redirect)) {
              _returnHomeAfterRailwirePayment();
              return;
            }
            // RailWire Razorpay failed or was closed: as the old RailWire
            // app, the payment is checked before saying how it ended.
            // Success is confirmed by the status check below.
            if (_checksRailwirePending &&
                result != null &&
                result != RechargeStatus.paymentSuccess) {
              _afterRailwireRazorpayFailure(
                state.discountDetail?.finalAmount ?? widget.package.renewalFee,
              );
              return;
            }
            if (result == RechargeStatus.paymentSuccess) {
              if (state.orderId != null) {
                _discountBloc.add(
                  FetchRechargePaymentStatus(
                    orderId: state.orderId!,
                    razorpayResponse: outcome?.razorpayResponse ?? const {},
                  ),
                );
              }
            } else if (result == RechargeStatus.paymentFailed) {
              _showTopUpFailDialog(
                state.discountDetail?.finalAmount ?? widget.package.renewalFee,
                context,
              );
            } else if (result == RechargeStatus.paymentCancelled) {
              _dialogUtil.showCustomSnackbar(
                context: context,
                content: l10n.rechargePaymentCancelled,
                backgroundColor: AppColor.kPendingOrange,
              );
            }
          });
        } else if (state.status == RechargeStatus.paymentSuccess &&
            state.paymentStatusEntity != null) {
          // loadPackage: true also reloads the plan list, which depends on the
          // (now changed) current package.
          context.read<HomeBloc>().add(const GetHomeData(loadPackage: true));
          _showTopUpSuccessDialog(
            context,
            amount: state.paymentStatusEntity!.amount,
            txnId: state.paymentStatusEntity!.txnId,
          );
        } else if (state.status == RechargeStatus.paymentDeclined) {
          // Gateway payment reported FAILED by the backend's status check.
          if (_checksRailwirePending) _reloadAfterRailwirePayment();
          _showTopUpFailDialog(
            state.paymentStatusEntity?.amount ??
                state.discountDetail?.finalAmount ??
                widget.package.renewalFee,
            context,
          );
        } else if (state.status == RechargeStatus.walletRechargeSuccess) {
          // Wallet payments complete immediately — no gateway, no txn id.
          context.read<HomeBloc>().add(const GetHomeData(loadPackage: true));
          _showTopUpSuccessDialog(
            context,
            amount:
                state.discountDetail?.finalAmount ?? widget.package.renewalFee,
          );
        } else if (state.status == RechargeStatus.error ||
            state.status == RechargeStatus.paymentFailed) {
          final error = l10n.rechargeFailedError(
            state.errorMessage ?? l10n.somethingWentWrong,
          );
          if (_checksRailwirePending) {
            _showRailwireError(error);
          } else {
            _dialogUtil.showCustomSnackbar(
              context: context,
              content: error,
              backgroundColor: AppColor.kSuspendedStatusText,
            );
          }
        }
      },
      builder: (context, state) {
        final discount = state.discountDetail;
        final seasonalId = state.seasonalDiscountEntity?.seasonId;
        final calculatedFinalAmount =
            discount?.finalAmount ?? widget.package.renewalFee;
        return CommonAppBar(
          title: l10n.recharge,
          scaffoldColor: AppColor.kMainBackgroundColor,
          onBackPressed: () => Navigator.of(context).pop(),
          body:
              _checksRailwirePending && _railwireUnavailable != null
                  ? _buildRailwireUnavailable(_railwireUnavailable!)
                  : state.status == RechargeStatus.initial || _railwireLoading
                  ? ListShimmer(
                    padding: EdgeInsetsGeometry.all(16),
                    itemHeight: 200,
                    itemCount: 4,
                    separatorHeight: 20,
                  )
                  : Column(
                    children: [
                      Expanded(
                        child: ListView(
                          // Design: content starts 24 below the toolbar;
                          // CommonAppBar already leaves that gap.
                          padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 16.h),
                          children: [
                            if (discount != null &&
                                discount.appliedRules.isNotEmpty) ...[
                              _buildDiscountBanner(discount),
                              SizedBox(height: 16.h),
                            ],
                            _buildCurrentPackageCard(discount),
                            SizedBox(height: 24.h),
                            if (!_railwirePaymentPending) ...[
                              _buildReferralCode(
                                discount,
                                state.status ==
                                    RechargeStatus.referralCodeLoading,
                                seasonalId,
                                state,
                              ),
                              SizedBox(height: 20.h),
                              _buildPaymentGateways(
                                state,
                                discount,
                                calculatedFinalAmount,
                              ),
                              SizedBox(height: 20.h),
                            ],
                            _buildPackageDetails(
                              discount,
                              calculatedFinalAmount,
                              chargesLink: _buildGatewayChargesLink(
                                discount,
                                state,
                              ),
                              summaryLoading:
                                  _checksRailwirePending &&
                                  state.status ==
                                      RechargeStatus.seasonalIDSuccess,
                            ),
                            SizedBox(height: 20.h),
                            // RailWire with a pending payment: nothing can be
                            // paid until Check Status clears it, so only the
                            // package, its price and Check Status show, as in
                            // the old RailWire app. Never true for others.
                            if (_railwirePaymentPending) ...[
                              _buildRailwirePendingBanner(),
                              SizedBox(height: 24.h),
                            ] else ...[
                              _buildSecureNote(),
                              SizedBox(height: 24.h),
                              _buildTermsAndConditions(),
                              SizedBox(height: 8.h),
                              _buildAgreeCheckbox(state),
                              SizedBox(height: 24.h),
                            ],
                            SizedBox(
                              width: double.infinity,
                              child:
                                  _railwirePaymentPending
                                      ? PrimaryButton(
                                        label: l10n.checkStatus,
                                        isLoading: _checkingPaymentStatus,
                                        onClicked:
                                            _checkingPaymentStatus
                                                ? null
                                                : _onCheckPaymentStatus,
                                      )
                                      : PrimaryButton(
                                        label: l10n.proceedToPay,
                                        isLoading:
                                            state.status ==
                                                RechargeStatus
                                                    .paymentRedirectLoading ||
                                            state.status ==
                                                RechargeStatus.paymentVerifying,
                                        // Enabled only after a payment method (wallet
                                        // or gateway) is selected and the terms are
                                        // accepted.
                                        onClicked:
                                            _canProceed(discount, state)
                                                ? () => _onProceedToPay(
                                                  state,
                                                  calculatedFinalAmount,
                                                  seasonalId,
                                                )
                                                : null,
                                      ),
                            ),
                            // Keeps the button clear of the system
                            // navigation bar / home indicator.
                            SizedBox(
                              height:
                                  16.h + MediaQuery.of(context).padding.bottom,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
        );
      },
    );
  }

  /// RailWire: why only Check Status is offered while a payment is pending.
  Widget _buildRailwirePendingBanner() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColor.kPendingOrange.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColor.kPendingOrange.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.schedule_rounded,
            size: 20.w,
            color: AppColor.kPendingOrange,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              context.bssSubL10n.previousPaymentProcessingCheckStatus,
              style: _textStyle(
                13,
                FontWeight.w500,
                AppColor.kTextSecondaryDark,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// RailWire can't recharge now: its message, with Back, and Retry when a
  /// network failure (not RailWire refusing) was the reason.
  Widget _buildRailwireUnavailable(String message) {
    final l10n = context.bssSubL10n;
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 24.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72.w,
              height: 72.w,
              decoration: BoxDecoration(
                color: AppColor.kPrimaryColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _railwireRefused
                    ? Icons.event_available_rounded
                    : Icons.wifi_off_rounded,
                size: 36.w,
                color: AppColor.kPrimaryColor,
              ),
            ),
            SizedBox(height: 20.h),
            if (_railwireRefused) ...[
              Text(
                l10n.rechargeNotAvailableYet,
                textAlign: TextAlign.center,
                style: _textStyle(
                  18,
                  FontWeight.w600,
                  AppColor.kTextSecondaryDark,
                ),
              ),
              SizedBox(height: 8.h),
            ],
            Text(
              RailwireRechargeRefused.keepDatesTogether(message),
              textAlign: TextAlign.center,
              style: _textStyle(
                14,
                FontWeight.w500,
                AppColor.kDarkBlue,
                height: 1.45,
              ),
            ),
            SizedBox(height: 28.h),
            if (!_railwireRefused) ...[
              SizedBox(
                width: double.infinity,
                child: PrimaryButton(
                  label: l10n.retry,
                  isLoading: false,
                  height: 52.h,
                  borderRadius: 8,
                  onClicked: _retryRailwireRecharge,
                ),
              ),
              SizedBox(height: 12.h),
            ],
            SizedBox(
              width: double.infinity,
              child:
                  _railwireRefused
                      ? PrimaryButton(
                        label: l10n.back,
                        isLoading: false,
                        height: 52.h,
                        borderRadius: 8,
                        onClicked: () => Navigator.of(context).pop(),
                      )
                      : SecondaryButton(
                        label: l10n.back,
                        height: 52.h,
                        borderRadius: 8,
                        onClicked: () => Navigator.of(context).pop(),
                      ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Actions ────────────────────────────────────────────────────────────────

  bool _isWalletAvailable(DiscountDetailsEntity? discount) =>
      discount?.walletEligible ?? false;

  /// The wallet can pay the full amount on its own.
  bool _isWalletSufficient(DiscountDetailsEntity? discount) =>
      _isWalletAvailable(discount) &&
      (discount!.walletBalance ?? 0) >= discount.finalAmount;

  bool _isWalletSelected(
    DiscountDetailsEntity? discount,
    DiscountState state,
  ) => state.useWallet && _isWalletAvailable(discount);

  /// A sufficient wallet pays alone, so a gateway picked alongside it (before
  /// a referral code lowered the total) is ignored.
  bool _isGatewayInUse(DiscountDetailsEntity? discount, DiscountState state) =>
      state.selectedGateway.isNotEmpty &&
      !(_isWalletSelected(discount, state) && _isWalletSufficient(discount));

  /// A payment method is selected and the terms are accepted. Wallet alone
  /// with an insufficient balance is allowed here; Proceed then explains why
  /// a gateway is needed.
  bool _canProceed(DiscountDetailsEntity? discount, DiscountState state) =>
      discount != null &&
      state.agreedToTerms &&
      (_isWalletSelected(discount, state) || state.selectedGateway.isNotEmpty);

  void _onProceedToPay(
    DiscountState state,
    double calculatedFinalAmount,
    String? seasonalId,
  ) {
    final discount = state.discountDetail;
    if (discount == null || !_canProceed(discount, state)) return;
    final useWallet = _isWalletSelected(discount, state);
    final useGateway = _isGatewayInUse(discount, state);

    // Wallet can't cover the amount and no gateway to pay the rest.
    if (useWallet && !useGateway && !_isWalletSufficient(discount)) {
      _dialogUtil.showInsufficientBalanceDialog(
        context: context,
        title: context.bssSubL10n.insufficientWalletBalance(
          (calculatedFinalAmount - (discount.walletBalance ?? 0))
              .rupees,
        ),
        onRechargeWallet: () => Navigator.of(context).pop(),
      );
      return;
    }

    _discountBloc.add(
      RechargeChangePlan(
        params: RechargeChangePlanParams(
          packageId: widget.package.id,
          // Wallet + gateway: the wallet balance is used first and the
          // gateway pays the rest.
          gateway: useGateway ? state.selectedGateway.toUpperCase() : null,
          amount: calculatedFinalAmount,
          durationDays: widget.package.renewPeriod,
          expectedFinalAmount: calculatedFinalAmount,
          seasonId: seasonalId,
          referral: state.appliedReferralCode != null,
          useWallet: useWallet,
          changePlan: widget.isChangePlan,
        ),
      ),
    );
  }

  // ── Current package (gradient) card ────────────────────────────────────────

  Widget _buildCurrentPackageCard(DiscountDetailsEntity? discount) {
    final l10n = context.bssSubL10n;
    final primary = AppColor.kPrimaryColor;
    final category = discount?.category ?? widget.package.category ?? '';
    final validityDays = discount?.validity ?? widget.package.renewPeriod;
    final speed = discount?.speed ?? widget.package.fallbackSpeed;
    // The discount API sends the unit already ("2 Mbps-Fallback"); add
    // "Mbps" only to a bare number.
    final speedLabel =
        speed.toLowerCase().contains('mbps') ? speed : l10n.mbpsValue(speed);
    // allocatedVolume is in GB; 0 means no cap, as on the Home package card.
    final volumeGb = widget.package.allocatedVolume;
    final data = volumeGb > 0 ? formatDataVolume(volumeGb) : l10n.unlimited;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: const Alignment(0.35, -0.35),
          end: const Alignment(0.65, 1.35),
          colors: [
            primary,
            Color.lerp(primary, Colors.black, 0.12)!,
            Color.lerp(primary, Colors.black, 0.25)!,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: primary.withValues(alpha: 0.2),
            blurRadius: 6,
            offset: const Offset(0, 4),
            spreadRadius: -4,
          ),
          BoxShadow(
            color: primary.withValues(alpha: 0.2),
            blurRadius: 15,
            offset: const Offset(0, 10),
            spreadRadius: -3,
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -40.w,
            bottom: -39.5.h,
            child: Container(
              width: 176.w,
              height: 176.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.10),
              ),
            ),
          ),
          Positioned(
            right: 12.w,
            top: 12.h,
            child: Container(
              width: 112.w,
              height: 112.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _pill(
                      color: Colors.white.withValues(alpha: 0.20),
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 2.h,
                      ),
                      child: Text(
                        l10n.currentPackage,
                        style: _textStyle(
                          10,
                          FontWeight.w500,
                          Colors.white.withValues(alpha: 0.95),
                          height: 1.5,
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (category.isNotEmpty)
                      _pill(
                        color: Colors.white.withValues(alpha: 0.15),
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 2.h,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.bolt, size: 14.sp, color: Colors.white),
                            SizedBox(width: 4.w),
                            Text(
                              category,
                              style: _textStyle(
                                11,
                                FontWeight.w700,
                                Colors.white,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 8.h),
                FractionallySizedBox(
                  widthFactor: 0.75,
                  child: Text(
                    widget.package.packageName,
                    style: _textStyle(
                      20,
                      FontWeight.w600,
                      Colors.white,
                      height: 1.4,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                // Design: pill and speed column centred vertically.
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // RW_MOB_SUB_084: RailWire sends no validity for a renewal.
                    if (!ApiUrls.isRailwire || validityDays > 0) ...[
                      _pill(
                        color: AppColor.kSlate900Alpha35,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.15),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 13.w,
                          vertical: 5.h,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.calendar_today_outlined,
                              size: 14.sp,
                              color: Colors.white,
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              l10n.daysValidity('$validityDays'),
                              style: _textStyle(
                                12,
                                FontWeight.w500,
                                Colors.white,
                                height: 1.33,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 12.w),
                    ],
                    // DATA and SPEED take the rest of the row, right-aligned.
                    // Speed can be long ("2 Mbps-Fallback"): it wraps
                    // instead of pushing the row off the card.
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          _packageSpec(l10n.dataCaps, data),
                          SizedBox(width: 16.w),
                          Flexible(
                            child: _packageSpec(l10n.speedCaps, speedLabel),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// A label over a value, right-aligned: the card's DATA and SPEED columns.
  Widget _packageSpec(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 3.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            label,
            style: _textStyle(
              10,
              FontWeight.w500,
              Colors.white.withValues(alpha: 0.80),
              height: 1.5,
            ),
          ),
          SizedBox(height: 5.h),
          Text(
            value,
            textAlign: TextAlign.right,
            style: _textStyle(
              12,
              FontWeight.w600,
              Colors.white,
              height: 1.33,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  // ── Applied discount banner ────────────────────────────────────────────────

  Widget _buildDiscountBanner(DiscountDetailsEntity discount) {
    final l10n = context.bssSubL10n;
    final rule = discount.appliedRules.first;
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColor.kCreamYellowBg,
        border: Border.all(color: AppColor.kLightAmber),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.wb_sunny_rounded, color: Colors.orange, size: 24.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.discountAppliedHeader(
                    rule.ruleName,
                    rule.discountValue.toString(),
                  ),
                  style: _textStyle(
                    13,
                    FontWeight.w600,
                    AppColor.kAmberBrown,
                    height: 1.3,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  l10n.discountAppliedSubtitle,
                  style: _textStyle(
                    10,
                    FontWeight.w400,
                    AppColor.kAmberDark,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pill({
    required Widget child,
    required Color color,
    required EdgeInsetsGeometry padding,
    BoxBorder? border,
  }) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        border: border,
        borderRadius: BorderRadius.circular(9999),
      ),
      child: child,
    );
  }

  // ── Package details / price breakdown ──────────────────────────────────────

  /// [summaryLoading] (RailWire): the order summary is still loading, so the
  /// amounts shimmer instead of showing Home's price as if it were final.
  /// [chargesLink] sits under the price rows; null leaves it out.
  Widget _buildPackageDetails(
    DiscountDetailsEntity? discount,
    double calculatedFinalAmount, {
    Widget? chargesLink,
    bool summaryLoading = false,
  }) {
    final l10n = context.bssSubL10n;
    Widget amount(Widget text, {double width = 64}) =>
        summaryLoading
            ? AppShimmer(
              child: ShimmerBox(
                width: width.w,
                height: 14.h,
                borderRadius: BorderRadius.circular(4),
              ),
            )
            : text;
    final labelStyle = _textStyle(
      12,
      FontWeight.w500,
      AppColor.kSlate600,
      height: 1.33,
    );
    // Special Discount: GeneralSans Medium 12/16, letter-spacing 0, #059669
    final specialDiscountStyle = _textStyle(
      12,
      FontWeight.w500,
      AppColor.kDiscountGreen,
      height: 16 / 12,
      letterSpacing: 0,
    );
    final valueStyle = _textStyle(
      14,
      FontWeight.w600,
      AppColor.kSlate800,
      height: 1.43,
    );

    return _whiteCard(
      padding: EdgeInsets.all(17.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(bottom: 5.h),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColor.kDividerLight)),
            ),
            child: Text(
              l10n.packageDetails,
              style: _textStyle(
                16,
                FontWeight.w600,
                AppColor.kTextSecondaryDark,
                height: 1.3,
              ),
            ),
          ),
          SizedBox(height: 16.h),
          _priceRow(
            label: Text(l10n.packageFee, style: labelStyle),
            value: amount(
              Text(
                _currency.format(
                  discount?.packageFee ?? widget.package.renewalFee,
                ),
                style: valueStyle,
              ),
            ),
          ),
          SizedBox(height: 8.h),
          _priceRow(
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.gstLabel, style: labelStyle),
                SizedBox(width: 4.w),
                _tag(
                  text: l10n.cgstSgst,
                  textColor: AppColor.kTagGreyText,
                  background: AppColor.kSlate100,
                ),
              ],
            ),
            value: amount(
              Text(
                _currency.format(discount?.gstAmount ?? 0),
                style: valueStyle,
              ),
            ),
          ),
          if (discount == null || discount.appliedRules.isEmpty) ...[
            SizedBox(height: 8.h),
            _priceRow(
              label: Text(l10n.specialDiscount, style: labelStyle),
              value: Text(_currency.format(0), style: valueStyle),
            ),
          ] else
            for (final rule in discount.appliedRules) ...[
              SizedBox(height: 8.h),
              _priceRow(
                label: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        l10n.specialDiscount,
                        style: specialDiscountStyle,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    _tag(
                      text: l10n.appliedCaps,
                      textColor: AppColor.kDiscountGreen,
                      background: AppColor.kDiscountGreenBg,
                      borderColor: AppColor.kDiscountGreenBorder,
                    ),
                  ],
                ),
                value: Text(
                  '- ${_currency.format(rule.discountAmount)}',
                  style: valueStyle.copyWith(color: AppColor.kDiscountGreen),
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                l10n.seasonDiscountRule(
                  rule.ruleName,
                  rule.discountValue.toString(),
                ),
                style: _textStyle(
                  10,
                  FontWeight.w400,
                  AppColor.kSlate500,
                  height: 1.4,
                ),
              ),
            ],
          if (chargesLink != null)
            Align(alignment: AlignmentDirectional.centerEnd, child: chargesLink)
          else
            SizedBox(height: 8.h),
          // Design: dashed #DADADA divider, total row 16 below it.
          SizedBox(
            width: double.infinity,
            height: 1,
            child: CustomPaint(painter: _totalDividerPainter),
          ),
          Padding(
            padding: EdgeInsets.only(top: 16.h),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.totalPayable,
                        style: _textStyle(
                          14,
                          FontWeight.w600,
                          AppColor.kSlate900,
                          height: 1.14,
                        ),
                      ),
                      Text(
                        l10n.inclusiveOfAllTaxes,
                        style: _textStyle(
                          10,
                          FontWeight.w400,
                          AppColor.kSlate600,
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
                // Design uses Plus Jakarta Sans ExtraBold for the total.
                amount(
                  Text(
                    _currency.format(calculatedFinalAmount),
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColor.kPrimaryColor,
                      height: 1.4,
                    ),
                  ),
                  width: 96,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _priceRow({required Widget label, required Widget value}) {
    return Row(children: [Expanded(child: label), SizedBox(width: 8.w), value]);
  }

  Widget _tag({
    required String text,
    required Color textColor,
    required Color background,
    Color? borderColor,
  }) {
    return Container(
      // Design: plain tag px 4; bordered tag px 5 / py 1 inside its border.
      padding:
          borderColor != null
              ? EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h)
              : EdgeInsets.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
        color: background,
        border: borderColor != null ? Border.all(color: borderColor) : null,
        borderRadius: BorderRadius.circular(4),
      ),
      // Design uses Inter Semi Bold for these tags.
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 10.sp,
          fontWeight: FontWeight.w600,
          color: textColor,
          height: 1.6,
        ),
      ),
    );
  }

  Widget _whiteCard({
    required Widget child,
    required EdgeInsetsGeometry padding,
    Color borderColor = AppColor.kCardBorderBeige,
  }) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(16),
        boxShadow: _cardShadows,
      ),
      child: child,
    );
  }

  // ── Referral code ──────────────────────────────────────────────────────────

  Widget _buildReferralCode(
    DiscountDetailsEntity? discount,
    bool isProcessing,
    String? seasonalId,
    DiscountState state,
  ) {
    final l10n = context.bssSubL10n;
    final bool isApplied =
        state.appliedReferralCode != null &&
        discount != null &&
        discount.appliedRules.any(
          (r) =>
              r.ruleId.contains('REF') ||
              r.ruleName.toLowerCase().contains('referral'),
        );

    return _whiteCard(
      // Same inset as Package Details so the card titles line up.
      padding: EdgeInsets.all(17.w),
      borderColor: AppColor.kSlate100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.referralCodeLabel,
            style: _textStyle(
              16,
              FontWeight.w600,
              AppColor.kTextSecondaryDark,
              height: 1.3,
            ),
          ),
          SizedBox(height: 6.h),
          Row(
            children: [
              Expanded(
                // Design: input ~37 tall, px 15, radius 12.
                child: Container(
                  height: 37.h,
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColor.kTotalDivider),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: _referralController,
                    enabled: !isProcessing,
                    textCapitalization: TextCapitalization.characters,
                    decoration: InputDecoration(
                      hintText: l10n.referralCodeOptionalHint,
                      hintStyle: _textStyle(
                        10,
                        FontWeight.w500,
                        AppColor.kSlate400,
                        letterSpacing: 0.3,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                    style: _textStyle(
                      13,
                      FontWeight.w600,
                      AppColor.kTextSecondaryDark,
                      height: 1.3,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              SizedBox(
                height: 36.h,
                child: SecondaryButton(
                  label: l10n.apply,
                  borderRadius: 12,
                  height: 36.h,
                  width: 72.w,
                  isLoading: isProcessing,
                  loaderSize: 14,
                  backgroundColor: AppColor.kPrimary5,
                  borderColor: AppColor.kPrimaryColor.withValues(alpha: 0.3),
                  foregroundColor: AppColor.kPrimaryColor,
                  textStyle: _textStyle(
                    12,
                    FontWeight.w700,
                    AppColor.kPrimaryColor,
                    height: 1.33,
                  ),
                  onClicked: () {
                    FocusScope.of(context).unfocus();
                    final code = _referralController.text.trim();
                    _discountBloc.add(
                      UpdateRechargeUi(
                        appliedReferralCode: code,
                        updateReferralCode: true,
                      ),
                    );
                    _discountBloc.add(
                      FetchTopUpDiscount(
                        packageId: widget.package.id,
                        isRenewal: !widget.isChangePlan,
                        seasonId: seasonalId,
                        referral: code.isNotEmpty,
                        referralCode: code,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          if (isApplied) ...[
            SizedBox(height: 10.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColor.kMintGreenBg,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: AppColor.kForestGreen,
                    size: 16,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      l10n.referralCodeApplied,
                      style: _textStyle(
                        11,
                        FontWeight.w500,
                        AppColor.kForestGreen,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      _discountBloc.add(
                        const UpdateRechargeUi(
                          appliedReferralCode: null,
                          updateReferralCode: true,
                        ),
                      );
                      _referralController.clear();
                      _discountBloc.add(
                        FetchTopUpDiscount(
                          packageId: widget.package.id,
                          isRenewal: !widget.isChangePlan,
                          seasonId: seasonalId,
                          referral: false,
                          referralCode: '',
                        ),
                      );
                    },
                    child: Text(
                      l10n.remove,
                      style: _textStyle(
                        11,
                        FontWeight.w600,
                        AppColor.kCrimsonRed,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ── Payment gateways ───────────────────────────────────────────────────────

  Widget _buildPaymentGateways(
    DiscountState state,
    DiscountDetailsEntity? discount,
    double finalAmount,
  ) {
    final l10n = context.bssSubL10n;
    final walletAvailable = discount?.walletEligible ?? false;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Flush with the card edges above/below (was inset 4).
        Text(
          l10n.selectPaymentGateway,
          style: _textStyle(
            16,
            FontWeight.w600,
            AppColor.kTextSecondaryDark,
            height: 1.3,
          ),
        ),
        SizedBox(height: 12.h),
        if (walletAvailable) ...[
          _sectionLabel(l10n.walletCaps),
          SizedBox(height: 6.h),
          _buildWalletOption(discount!.walletBalance ?? 0, finalAmount, state),
          SizedBox(height: 16.h),
          _sectionLabel(l10n.orPayViaGateway),
          SizedBox(height: 6.h),
        ],
        _buildGatewayOptions(state),
      ],
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: EdgeInsets.zero,
      child: Text(
        text,
        style: _textStyle(
          12,
          FontWeight.w600,
          AppColor.kTagGreyText, // #7B7B7B in the design

          height: 1.25,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildWalletOption(
    double walletBalance,
    double finalAmount,
    DiscountState state,
  ) {
    final l10n = context.bssSubL10n;
    final sufficient = walletBalance >= finalAmount;
    final isSelected = state.useWallet;

    return _selectableCard(
      isSelected: isSelected,
      // Sufficient: wallet or a gateway, so picking the wallet clears the
      // gateway. Insufficient: wallet toggles on/off and can be combined
      // with a gateway that pays the rest.
      onTap:
          () => _discountBloc.add(
            sufficient
                ? const UpdateRechargeUi(useWallet: true, selectedGateway: '')
                : UpdateRechargeUi(useWallet: !isSelected),
          ),
      child: Row(
        children: [
          _radio(isSelected),
          SizedBox(width: 13.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.myWallet,
                  style: _textStyle(
                    14,
                    FontWeight.w600,
                    AppColor.kTextSecondaryDark,
                    height: 1.3,
                  ),
                ),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '${l10n.balanceLabel} ',
                        style: _textStyle(
                          11,
                          FontWeight.w500,
                          AppColor.kSlate500,
                          height: 1.5,
                        ),
                      ),
                      TextSpan(
                        text: _currency.format(walletBalance),
                        style: _textStyle(
                          11,
                          FontWeight.w600,
                          AppColor.kSlate800,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _pill(
            color: AppColor.kDiscountGreenBg,
            border: Border.all(color: AppColor.kSufficientBorder),
            padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 3.h),
            child: Text(
              sufficient ? l10n.sufficient : l10n.insufficient,
              style: _textStyle(
                10,
                FontWeight.w500,
                sufficient ? AppColor.kDiscountGreen : AppColor.kStatusFailRed,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGatewayOptions(DiscountState state) {
    switch (state.gatewayStatus) {
      case GatewayStatus.initial:
      case GatewayStatus.loading:
        return AppShimmer(
          child: Column(
            children: [
              for (var i = 0; i < 2; i += 2) ...[
                if (i > 0) SizedBox(height: 12.h),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(right: 6.w),
                          child: ShimmerBox(
                            width: double.infinity,
                            height: 110.h,
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(left: 6.w),
                          child: ShimmerBox(
                            width: double.infinity,
                            height: 110.h,
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      case GatewayStatus.error:
        return SizedBox(
          height: 220.h,
          child: RetryWidget(
            errorMessage: context.bssSubL10n.failedToLoadTapToRetry,
            onRetry: () => _discountBloc.add(const LoadPaymentGateways()),
          ),
        );
      case GatewayStatus.loaded:
        final gateways = state.gateways;
        if (gateways.isEmpty) {
          // Without this the heading sat above an empty gap.
          return Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppColor.kCardBorderBeige),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              context.bssSubL10n.noPaymentGatewaysAvailable,
              textAlign: TextAlign.center,
              style: _textStyle(
                14,
                FontWeight.w500,
                AppColor.kTextSecondary,
                height: 1.3,
              ),
            ),
          );
        }
        // Two cards per row, as in the design.
        return Column(
          children: [
            for (var i = 0; i < gateways.length; i += 2) ...[
              if (i > 0) SizedBox(height: 12.h),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Gap is padding (not a SizedBox) so IntrinsicHeight
                    // measures text wrapping at the real card width.
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(right: 6.w),
                        child: _buildGatewayCard(gateways[i], state),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(left: 6.w),
                        child:
                            i + 1 < gateways.length
                                ? _buildGatewayCard(gateways[i + 1], state)
                                : const SizedBox.shrink(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        );
    }
  }

  Widget _buildGatewayCard(PaymentGatewayEntity gateway, DiscountState state) {
    final discount = state.discountDetail;
    final isSelected =
        state.selectedGateway == gateway.name &&
        _isGatewayInUse(discount, state);

    return _selectableCard(
      isSelected: isSelected,
      // Sufficient wallet: wallet or a gateway, so picking a gateway clears
      // the wallet. Otherwise the wallet selection is kept.
      onTap:
          () => _discountBloc.add(
            UpdateRechargeUi(
              selectedGateway: gateway.name,
              useWallet: _isWalletSufficient(discount) ? false : null,
            ),
          ),
      // Design: radio on top, logo (24, py 4) 8 below it, name 2 below logo.
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _radio(isSelected),
            SizedBox(height: 12.h),
            Image.asset(
              'assets/images/${gateway.name.toLowerCase()}.png',
              height: 24.h,
              fit: BoxFit.contain,
              alignment: Alignment.centerLeft,
            ),
            SizedBox(height: 6.h),
            Text(
              gateway.name,
              style: _textStyle(
                14,
                FontWeight.w600,
                AppColor.kTextSecondaryDark,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// [onTap] null = option unavailable (shown dimmed, not tappable).
  Widget _selectableCard({
    required bool isSelected,
    required VoidCallback? onTap,
    required Widget child,
  }) {
    final primary = AppColor.kPrimaryColor;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 150),
        opacity: onTap == null ? 0.5 : 1,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          // Design: content 16 inside the border either way (selected border
          // is 2, unselected 1).
          padding: EdgeInsets.all(isSelected ? 16.w : 15.w),
          decoration: BoxDecoration(
            color:
                isSelected
                    ? Color.lerp(Colors.white, primary, 0.03)
                    : Colors.white,
            border: Border.all(
              color: isSelected ? primary : AppColor.kCardBorderBeige,
              width: isSelected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow:
                isSelected
                    ? [
                      BoxShadow(
                        color: primary.withValues(alpha: 0.08),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ]
                    : null,
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _radio(bool isSelected) {
    final primary = AppColor.kPrimaryColor;
    return Container(
      width: 16.w,
      height: 16.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? primary : AppColor.kSlate300,
          width: isSelected ? 2 : 1,
        ),
      ),
      alignment: Alignment.center,
      child:
          isSelected
              ? Container(
                width: 8.w,
                height: 8.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: primary,
                ),
              )
              : null,
    );
  }

  // ── Secure note, terms and agreement ──────────────────────────────────────

  /// Opens the selected gateway's service charges and taxes. Java APIs only
  /// (KFON and Lakshadweep); null while no gateway will be charged, or
  /// when its charges aren't known.
  Widget? _buildGatewayChargesLink(
    DiscountDetailsEntity? discount,
    DiscountState state,
  ) {
    if (ApiUrls.isRailwire || !_isGatewayInUse(discount, state)) {
      return null;
    }
    final gateway =
        state.gateways
            .where((g) => g.name == state.selectedGateway)
            .firstOrNull;
    if (gateway == null) return null;
    final charges = GatewayServiceCharges.of(
      code: gateway.code,
      name: gateway.name,
    );
    if (charges == null) return null;

    return InkWell(
      onTap:
          () => showGatewayChargesSheet(
            context,
            gatewayName: gateway.name,
            charges: charges,
          ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Text(
          context.bssSubL10n.viewServiceChargesAndTaxes,
          style: _textStyle(
            12,
            FontWeight.w500,
            AppColor.kPrimaryColor,
            height: 1.33,
          ).copyWith(fontStyle: FontStyle.italic),
        ),
      ),
    );
  }

  Widget _buildSecureNote() {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColor.kSecureNoteBg,
        border: Border.all(color: AppColor.kSecureNoteBorder),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 28.w,
            height: 28.w,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColor.kSecureIconBg,
            ),
            child: Icon(
              Icons.verified_user_outlined,
              size: 16.sp,
              color: AppColor.kEmeraldGreen,
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              context.bssSubL10n.paymentSecureNote,
              style: _textStyle(
                11,
                FontWeight.w500,
                AppColor.kSecureNoteText,
                height: 1.38,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTermsAndConditions() {
    final l10n = context.bssSubL10n;
    return Container(
      height: 112.h,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.70),
        border: Border.all(color: AppColor.kCardBorderBeige),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Scrollbar(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.termsAndConditionsTitle,
                style: _textStyle(
                  16,
                  FontWeight.w600,
                  AppColor.kTextSecondaryDark,
                  height: 1.3,
                ),
              ),
              SizedBox(height: 1.h),
              Text(
                l10n.termsAndConditionsText,
                style: _textStyle(
                  10,
                  FontWeight.w400,
                  AppColor.kSlate600,
                  height: 17.88 / 10,
                ),
              ),
              SizedBox(height: 20.h),
              // Design uses Plus Jakarta Sans for the privacy block.
              Text(
                l10n.privacyPolicyCaps,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColor.kSlate800,
                  height: 1.5,
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(height: 1.h),
              Text(
                l10n.privacyPolicyText,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColor.kSlate600,
                  height: 17.88 / 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAgreeCheckbox(DiscountState state) {
    final primary = AppColor.kPrimaryColor;
    return InkWell(
      onTap:
          () => _discountBloc.add(
            UpdateRechargeUi(agreedToTerms: !state.agreedToTerms),
          ),
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: EdgeInsets.fromLTRB(3.w, 3.h, 0, 3.h),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 18.w,
              height: 18.w,
              decoration: BoxDecoration(
                color: state.agreedToTerms ? primary : Colors.white,
                border: Border.all(
                  color: state.agreedToTerms ? primary : AppColor.kSlate300,
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child:
                  state.agreedToTerms
                      ? Icon(Icons.check, size: 16.sp, color: Colors.white)
                      : null,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                context.bssSubL10n.agreeToTerms,
                style: _textStyle(
                  12,
                  FontWeight.w500,
                  AppColor.kSlate700,
                  height: 1.33,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _backToMainPage(BuildContext context) {
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  void _showVerifyingDialog(BuildContext context) {
    if (_verifyingDialogOpen) return;
    _verifyingDialogOpen = true;
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      barrierColor: _backdropColor,
      builder:
          (_) => PopScope(
            canPop: false,
            child: Center(
              child: CircularProgressIndicator(color: AppColor.kPrimaryColor),
            ),
          ),
    );
  }

  void _closeVerifyingDialog(BuildContext context) {
    if (!_verifyingDialogOpen) return;
    _verifyingDialogOpen = false;
    Navigator.of(context, rootNavigator: true).pop();
  }

  /// [txnId] is null for wallet payments, which have no gateway transaction.
  void _showTopUpSuccessDialog(
    BuildContext context, {
    required double amount,
    String? txnId,
  }) {
    final l10n = context.bssSubL10n;
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: _backdropColor,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 30),
          child: Container(
            decoration: _dialogContainerDecoration,
            // Design: 316 wide; content 24 from the sides, 27 from the top.
            padding: EdgeInsets.fromLTRB(24.w, 27.h, 24.w, 25.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  AppAssets.topUpSuccessfull,
                  width: 100.w,
                  height: 100.w,
                ),
                SizedBox(height: 26.h),
                Text(
                  l10n.rechargeSuccessful,
                  style: TextStyle(
                    color: AppColor.kTextSecondaryDark,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                    fontFamily: 'GeneralSans',
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  l10n.rechargeSuccessMessage(amount.rupees),
                  style: TextStyle(
                    color: AppColor.kDarkBlue,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    height: 1.54,
                    fontFamily: 'GeneralSans',
                  ),
                  textAlign: TextAlign.center,
                ),
                if (txnId != null && txnId.isNotEmpty) ...[
                  SizedBox(height: 18.h),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    height: 1.h,
                    child: CustomPaint(painter: _dashedPainter),
                  ),
                  SizedBox(height: 18.h),
                  Text(
                    l10n.transactionId(txnId),
                    style: TextStyle(
                      color: AppColor.kDarkBlue,
                      fontSize: 14.sp,
                      fontFamily: 'GeneralSans',
                      fontWeight: FontWeight.w500,
                      height: 1.43,
                    ),
                  ),
                ],
                SizedBox(height: 24.h),
                SizedBox(
                  width: double.infinity,
                  height: 52.h,
                  child: PrimaryButton(
                    label: l10n.ok,
                    isLoading: false,
                    borderRadius: 10,
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                      fontFamily: 'GeneralSans',
                    ),
                    onClicked: () => _backToMainPage(context),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showTopUpFailDialog(double amount, BuildContext context) {
    final l10n = context.bssSubL10n;

    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: _backdropColor,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 30),
          child: Container(
            decoration: _dialogContainerDecoration,
            // Design: 316 wide; content 24 from the sides, 27 from the top.
            padding: EdgeInsets.fromLTRB(24.w, 27.h, 24.w, 25.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  AppAssets.topUpFail,
                  width: 100.w,
                  height: 100.w,
                ),
                SizedBox(height: 26.h),
                Text(
                  l10n.rechargeFailed,
                  style: TextStyle(
                    color: AppColor.kTextSecondaryDark,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                    fontFamily: 'GeneralSans',
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  l10n.rechargeFailedMessage(amount.rupees),
                  style: TextStyle(
                    color: AppColor.kDarkBlue,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    height: 1.54,
                    fontFamily: 'GeneralSans',
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 13.h),
                Text(
                  l10n.topUpFailedRetryMessage,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColor.kDarkBlue,
                    fontSize: 13.sp,
                    fontFamily: 'GeneralSans',
                    fontWeight: FontWeight.w500,
                    height: 1.54,
                  ),
                ),
                SizedBox(height: 18.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  height: 1.h,
                  child: CustomPaint(painter: _dashedPainter),
                ),
                SizedBox(height: 24.h),
                SizedBox(
                  width: double.infinity,
                  height: 52.h,
                  child: PrimaryButton(
                    label: l10n.ok,
                    isLoading: false,
                    borderRadius: 10,
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                      fontFamily: 'GeneralSans',
                    ),
                    onClicked: () => _backToMainPage(context),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
