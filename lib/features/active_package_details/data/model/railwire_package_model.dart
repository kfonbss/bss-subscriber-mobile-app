import 'package:kfon_subscriber/core/network/railwire_api.dart';
import 'package:kfon_subscriber/features/home/domain/entity/home_entity.dart';

/// The `data` object of the RailWire `currentpackage` response. Speed,
/// validity and renewal fee aren't in it yet, so those screens show their
/// empty values until the API adds them. [category] (e.g. "Fiber Ultra") is
/// read as soon as the API sends it.
class RailwirePackageModel {
  final String packageId;
  final String packageName;
  final DateTime activeUntil;
  final String? category;

  /// `plan_type`, e.g. "FUP"; empty when not sent.
  final String planType;

  /// `balance`; null when not sent, so the caller can use another source.
  final double? balance;

  /// The latest recharge (`recharge_amount`, `order_time`,
  /// `recharged_status`), as the old RailWire app read them from here. Null
  /// when there's no recharge amount.
  final LastTransactionEntity? lastRecharge;
  final String lastRechargeStatus;

  const RailwirePackageModel({
    required this.packageId,
    required this.packageName,
    required this.activeUntil,
    this.category,
    this.planType = '',
    this.balance,
    this.lastRecharge,
    this.lastRechargeStatus = '',
  });

  factory RailwirePackageModel.fromJson(Map<String, dynamic> json) {
    String text(String key) => json[key]?.toString().trim() ?? '';
    final rechargeAmount = text('recharge_amount');
    return RailwirePackageModel(
      packageId: text('packageid'),
      packageName: text('packagename'),
      activeUntil: DateTime.tryParse(text('expiry')) ?? DateTime.now(),
      category: json['category']?.toString().trim(),
      planType: text('plan_type'),
      balance:
          text('balance').isEmpty
              ? null
              : RailwireApi.toDouble(json['balance']),
      lastRecharge:
          rechargeAmount.isEmpty
              ? null
              : LastTransactionEntity(
                amount: RailwireApi.toDouble(rechargeAmount),
                paidOn: DateTime.tryParse(text('order_time')),
              ),
      lastRechargeStatus: text('recharged_status'),
    );
  }

  int get daysLeft {
    final days = activeUntil.difference(DateTime.now()).inDays;
    return days < 0 ? 0 : days;
  }
}
