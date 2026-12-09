import 'package:equatable/equatable.dart';

/// What changing to a RailWire plan would do, from `verifyplanchange`. The
/// confirm screen shows it before `applyplan_subscirber`, as the old RailWire
/// app's "Upgrade Details" screen does.
class RailwirePlanChangePreviewEntity extends Equatable {
  /// The API's explanation, e.g. "Your upgraded package validity would be
  /// till :09-09-2024".
  final String message;

  /// Null when the API doesn't send `curr_bal`.
  final double? currentBalance;

  /// Null when the API doesn't send `adv_bal`.
  final double? advanceBalance;

  /// End dates as the API sends them, e.g. "09-09-2024"; empty when missing.
  final String currentValidity;
  final String newValidity;

  /// The current plan has expired (`current_data.sub_status` "0"). RailWire
  /// then sends no balance or validity, and the new plan still has to be
  /// paid for, so the old app opens Recharge once the plan is changed.
  final bool isExpired;

  const RailwirePlanChangePreviewEntity({
    required this.message,
    this.currentBalance,
    this.advanceBalance,
    this.currentValidity = '',
    this.newValidity = '',
    this.isExpired = false,
  });

  @override
  List<Object?> get props => [
    message,
    currentBalance,
    advanceBalance,
    currentValidity,
    newValidity,
    isExpired,
  ];
}
