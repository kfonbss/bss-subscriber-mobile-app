import 'package:dartz/dartz.dart';
import 'package:kfon_subscriber/core/error/failure.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/railwire_plan_change_preview_entity.dart';

/// RailWire only: changing plan the way the old RailWire app does. There is
/// no payment step; `applyplan_subscirber` settles the change against the
/// subscriber's balance and validity on RailWire's side.
abstract class RailwirePlanChangeRepository {
  /// Previews changing to [packageId] with `verifyplanchange`. A failure is
  /// RailWire refusing the change, or the call failing.
  Future<Either<Failure, RailwirePlanChangePreviewEntity>> preview(
    String packageId,
  );

  /// Changes to [packageId] with `applyplan_subscirber` and returns the API's
  /// message.
  Future<Either<Failure, String>> apply(String packageId);
}
