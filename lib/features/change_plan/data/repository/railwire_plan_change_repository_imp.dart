import 'package:dartz/dartz.dart';
import 'package:kfon_subscriber/core/error/failure.dart';
import 'package:kfon_subscriber/features/change_plan/data/models/railwire_package_change_model.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/railwire_plan_change_preview_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/repository/railwire_plan_change_repository.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';

/// `Subpackagechange` gives the current package and its `sub_status`, which
/// both `verifyplanchange` and `applyplan_subscirber` need, so it's fetched
/// for each call. That also means a plan that's no longer offered is refused
/// here instead of being sent to RailWire.
class RailwirePlanChangeRepositoryImp implements RailwirePlanChangeRepository {
  @override
  Future<Either<Failure, RailwirePlanChangePreviewEntity>> preview(
    String packageId,
  ) async {
    final change = await RailwirePackageChangeModel.fetch();
    return change.fold((failure) async => Left(failure), (model) async {
      final plan = _plan(model, packageId);
      if (plan == null) return Left(_planUnavailable);
      final result = await model.preview(plan);
      return result.map(
        (preview) => RailwirePlanChangePreviewEntity(
          message: preview.message,
          currentBalance:
              preview.hasCurrentBalance ? preview.currentBalance : null,
          advanceBalance: preview.advanceBalance,
          currentValidity: preview.currentValidity,
          newValidity: preview.newValidity,
          isExpired: model.currentSubStatus == '0',
        ),
      );
    });
  }

  @override
  Future<Either<Failure, String>> apply(String packageId) async {
    final change = await RailwirePackageChangeModel.fetch();
    return change.fold((failure) async => Left(failure), (model) async {
      if (_plan(model, packageId) == null) return Left(_planUnavailable);
      return model.apply(packageId);
    });
  }

  RailwirePlan? _plan(RailwirePackageChangeModel model, String packageId) =>
      model.plans.where((plan) => plan.packageId == packageId).firstOrNull;

  Failure get _planUnavailable => ServerFailure(appL10n.planNoLongerAvailable);
}
