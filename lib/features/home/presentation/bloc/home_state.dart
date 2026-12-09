import 'package:equatable/equatable.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/package_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/package_new_entity.dart';
import 'package:kfon_subscriber/features/home/domain/entity/home_entity.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  /// See [GetHomeData.showLoader].
  final bool showLoader;

  const HomeLoading({this.showLoader = false});

  @override
  List<Object?> get props => [showLoader];
}

class GetDataSuccess extends HomeState {
  final HomeEntity homeEntity;
  final bool loadPackage;

  const GetDataSuccess({required this.homeEntity, required this.loadPackage});

  @override
  List<Object?> get props => [homeEntity, loadPackage];
}

class GetPlansSuccess extends HomeState {
  final List<PackageInfoEntity> packageEntities;

  const GetPlansSuccess({required this.packageEntities});

  @override
  List<Object?> get props => [packageEntities];
}

class GetDataFailure extends HomeState {
  final String errorMessage;

  /// RailWire only: the session has ended, so the user must log in again.
  final bool sessionExpired;

  const GetDataFailure({
    required this.errorMessage,
    this.sessionExpired = false,
  });

  @override
  List<Object?> get props => [errorMessage, sessionExpired];
}

class GetPlansFailure extends HomeState {
  final String errorMessage;

  const GetPlansFailure({required this.errorMessage});

  @override
  List<Object?> get props => [errorMessage];
}
