import 'package:dartz/dartz.dart';
import 'package:kfon_subscriber/core/util/dev_log.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/error/failure.dart';
import 'package:kfon_subscriber/core/network/api_response.dart';
import 'package:kfon_subscriber/core/network/dio_client.dart';
import 'package:kfon_subscriber/core/network/railwire_api.dart';
import 'package:kfon_subscriber/features/change_plan/data/models/railwire_online_amount_model.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/service_locator.dart';

/// RailWire's `onlineamount`, shared by the RailWire Home and Change plan
/// repositories. One instance lives in the service locator (RailWire only), so
/// the Recharge screen's gateways and order summary make one request.
class RailwireOnlineAmountSource {
  RailwireOnlineAmountSource({
    this.sharedFor = const Duration(seconds: 30),
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  /// How long [shared] reuses the last result.
  final Duration sharedFor;

  /// The clock, replaceable in tests.
  final DateTime Function() _now;

  _Call? _last;

  /// A fresh call, e.g. for Home and its refresh. The result is kept for
  /// [shared]. [RailwireOnlineAmountModel.empty] when the call fails.
  Future<RailwireOnlineAmountModel> fetch() async =>
      _modelOf(await fetchResult());

  /// The last result for this subscriber while it's under [sharedFor] old,
  /// else a fresh call. Calls made while one is running share it.
  /// [RailwireOnlineAmountModel.empty] when the call fails.
  Future<RailwireOnlineAmountModel> shared() async =>
      _modelOf(await sharedResult());

  /// [fetch], keeping why it failed: a [RailwireRechargeRefused] when RailWire
  /// answers `STATUS: false` (e.g. "Recharge option will be available on
  /// 23-Dec-2026!"), else the network or session failure.
  Future<Either<Failure, RailwireOnlineAmountModel>> fetchResult() async =>
      _start(await _key());

  /// [shared], keeping why it failed, as [fetchResult].
  Future<Either<Failure, RailwireOnlineAmountModel>> sharedResult() async {
    final key = await _key();
    final last = _last;
    if (last != null &&
        last.key == key &&
        _now().difference(last.startedAt) < sharedFor) {
      return last.value;
    }
    return _start(key);
  }

  static RailwireOnlineAmountModel _modelOf(
    Either<Failure, RailwireOnlineAmountModel> result,
  ) => result.getOrElse(() => RailwireOnlineAmountModel.empty);

  /// Drops the kept result, so the next [shared] call is fresh. Called when a
  /// payment or plan change starts, as either changes the amount.
  void clear() => _last = null;

  /// As the old RailWire app's Check Status: while `onlineamount` reports a
  /// payment as pending, its `transcationid` is checked with
  /// `atom_trans_check` (which updates it on RailWire's side), then
  /// `onlineamount` is loaded again to see whether it's still pending.
  ///
  /// RailWire refusing recharge (`STATUS: false`) means nothing is pending:
  /// that's what `onlineamount` says once a payment has gone through.
  Future<RailwirePendingCheck> checkPendingPayment() async {
    final online = await fetchResult();
    final model = online.fold<RailwireOnlineAmountModel?>(
      (failure) =>
          failure is RailwireRechargeRefused
              ? RailwireOnlineAmountModel.empty
              : null,
      (model) => model,
    );
    if (model == null) return RailwirePendingCheck.failed;
    if (!model.isPaymentPending) return RailwirePendingCheck.cleared;

    final orderNumber = model.transactionId;
    if (orderNumber.isEmpty) return RailwirePendingCheck.noOrderNumber;

    if (!await _transCheck(orderNumber)) {
      clear();
      return RailwirePendingCheck.failed;
    }

    final after = await fetchResult();
    return after.fold(
      (failure) =>
          failure is RailwireRechargeRefused
              ? RailwirePendingCheck.cleared
              : RailwirePendingCheck.failed,
      (model) =>
          model.isPaymentPending
              ? RailwirePendingCheck.stillPending
              : RailwirePendingCheck.cleared,
    );
  }

  /// As the old RailWire app once Razorpay's checkout closes without success:
  /// a fresh `onlineamount`, `atom_trans_check` on its `transcationid` (which
  /// updates the payment on RailWire's side), then `onlineamount` again,
  /// which says how the payment ended: RailWire refusing recharge means it
  /// went through, `onpending` that it's still being processed.
  Future<Either<Failure, RailwireOnlineAmountModel>>
  checkLatestPayment() async {
    final online = await fetchResult();
    final orderNumber = online.fold((_) => '', (model) => model.transactionId);
    if (orderNumber.isNotEmpty) await _transCheck(orderNumber);
    return fetchResult();
  }

  /// `atom_trans_check` on [orderNumber]; false when the call failed. Read
  /// directly: a successful check can come back with STATUS false, which
  /// [RailwireApi.post] would treat as an error.
  Future<bool> _transCheck(String orderNumber) async {
    final session = await RailwireSession.current();
    if (session == null) return false;
    try {
      final json = await sl<DioClient>().postRailwire(
        ApiUrls.railwireAtomTransCheckURL,
        data: {...session.byUsername, 'ordernumber': orderNumber},
      );
      devLog('💳 payment check $orderNumber: $json');
      return true;
    } catch (e) {
      devLog('❌ payment check $orderNumber failed: $e');
      return false;
    }
  }

  Future<Either<Failure, RailwireOnlineAmountModel>> _start(String key) async {
    final call = _Call(key, _now(), _request());
    _last = call;
    final result = await call.value;
    // A failure isn't kept: the next call tries again.
    if (result.isLeft() && identical(_last, call)) _last = null;
    return result;
  }

  /// Read directly rather than with [RailwireApi.post], so RailWire refusing
  /// recharge (`STATUS: false`) can be told apart from a network failure.
  Future<Either<Failure, RailwireOnlineAmountModel>> _request() async {
    final session = await RailwireSession.current();
    if (session == null) {
      return Left(AuthFailure(appL10n.yourSessionHasExpiredPleaseLogIn));
    }

    final Map<String, dynamic> json;
    try {
      json = await sl<DioClient>().postRailwire(
        ApiUrls.railwireOnlineAmountURL,
        data: session.byUsername,
      );
    } catch (e) {
      return Left(APIResponse.fromError(e).failure);
    }

    if (json['STATUS'] != true) {
      return Left(RailwireRechargeRefused.withMessage(json['msg']));
    }
    final data = json['data'];
    // Some responses have no `data`; the payload is then the response itself.
    if (data == null) return Right(RailwireOnlineAmountModel.fromJson(json));
    if (data is! Map<String, dynamic>) {
      return Left(ServerFailure(appL10n.invalidResponse));
    }
    if (data['status'] != true) {
      return Left(RailwireRechargeRefused.withMessage(data['Message']));
    }
    return Right(RailwireOnlineAmountModel.fromJson(data));
  }

  /// Per subscriber, so another login never reuses this one's amount.
  Future<String> _key() async {
    final session = await RailwireSession.current();
    return session == null ? '' : '${session.stateCode}|${session.username}';
  }
}

/// RailWire answered `onlineamount` with `STATUS: false`: the subscriber
/// can't recharge now, e.g. "Recharge option will be available on
/// 23-Dec-2026!". [message] is RailWire's, ready to show.
class RailwireRechargeRefused extends ServerFailure {
  const RailwireRechargeRefused(super.message);

  /// [message] for display: a date such as 23-Dec-2026 never breaks across
  /// lines at its hyphens (they become non-breaking hyphens).
  static String keepDatesTogether(String message) => message.replaceAllMapped(
    RegExp(r'\b(\d{1,2})-([A-Za-z]{3,9})-(\d{2,4})\b'),
    (m) => '${m[1]}\u2011${m[2]}\u2011${m[3]}',
  );

  /// Extra spaces collapsed (RailWire sends "on  23-Dec-2026").
  factory RailwireRechargeRefused.withMessage(dynamic message) {
    final text = (message?.toString() ?? '').replaceAll(RegExp(r'\s+'), ' ');
    return RailwireRechargeRefused(
      text.trim().isNotEmpty ? text.trim() : appL10n.rechargeNotAvailable,
    );
  }
}

/// What [RailwireOnlineAmountSource.checkPendingPayment] found.
enum RailwirePendingCheck {
  /// Nothing is pending (any more).
  cleared,

  /// `atom_trans_check` ran, but the payment is still pending.
  stillPending,

  /// Pending, but `onlineamount` gave no `transcationid` to check.
  noOrderNumber,

  /// A call failed, so the status is unknown.
  failed,
}

class _Call {
  _Call(this.key, this.startedAt, this.value);

  final String key;
  final DateTime startedAt;
  final Future<Either<Failure, RailwireOnlineAmountModel>> value;
}
