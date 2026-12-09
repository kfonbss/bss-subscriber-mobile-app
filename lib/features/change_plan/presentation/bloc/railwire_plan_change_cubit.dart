import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/railwire_plan_change_preview_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/repository/railwire_plan_change_repository.dart';

enum RailwirePlanChangeStatus {
  loading,

  /// The preview couldn't load; the page offers a retry.
  loadFailed,
  ready,
  applying,

  /// `applyplan_subscirber` refused or failed; the preview stays on screen.
  applyFailed,
  applied,
}

class RailwirePlanChangeState extends Equatable {
  final RailwirePlanChangeStatus status;
  final RailwirePlanChangePreviewEntity? preview;
  final bool agreed;

  /// The failure's message for [RailwirePlanChangeStatus.loadFailed] and
  /// [RailwirePlanChangeStatus.applyFailed], or the API's message once
  /// [RailwirePlanChangeStatus.applied].
  final String message;

  const RailwirePlanChangeState({
    this.status = RailwirePlanChangeStatus.loading,
    this.preview,
    this.agreed = false,
    this.message = '',
  });

  bool get canConfirm =>
      agreed &&
      preview != null &&
      (status == RailwirePlanChangeStatus.ready ||
          status == RailwirePlanChangeStatus.applyFailed);

  RailwirePlanChangeState copyWith({
    RailwirePlanChangeStatus? status,
    RailwirePlanChangePreviewEntity? preview,
    bool? agreed,
    String? message,
  }) => RailwirePlanChangeState(
    status: status ?? this.status,
    preview: preview ?? this.preview,
    agreed: agreed ?? this.agreed,
    message: message ?? this.message,
  );

  @override
  List<Object?> get props => [status, preview, agreed, message];
}

/// RailWire only: preview a plan change, then apply it once the subscriber
/// agrees, as the old RailWire app does.
class RailwirePlanChangeCubit extends Cubit<RailwirePlanChangeState> {
  RailwirePlanChangeCubit({required this.repository, required this.packageId})
    : super(const RailwirePlanChangeState());

  final RailwirePlanChangeRepository repository;
  final String packageId;

  Future<void> load() async {
    emit(const RailwirePlanChangeState());
    final result = await repository.preview(packageId);
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => RailwirePlanChangeState(
          status: RailwirePlanChangeStatus.loadFailed,
          message: failure.message,
        ),
        (preview) => RailwirePlanChangeState(
          status: RailwirePlanChangeStatus.ready,
          preview: preview,
        ),
      ),
    );
  }

  void toggleAgreed() => emit(state.copyWith(agreed: !state.agreed));

  Future<void> confirm() async {
    if (!state.canConfirm) return;
    emit(state.copyWith(status: RailwirePlanChangeStatus.applying));
    final result = await repository.apply(packageId);
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          status: RailwirePlanChangeStatus.applyFailed,
          message: failure.message,
        ),
        (message) => state.copyWith(
          status: RailwirePlanChangeStatus.applied,
          message: message,
        ),
      ),
    );
  }
}
