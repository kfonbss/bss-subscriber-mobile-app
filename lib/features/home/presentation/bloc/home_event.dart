import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class GetHomeData extends HomeEvent {
  final bool loadPackage;

  /// Show Home's shimmer instead of the old values until the new data
  /// arrives, e.g. after a RailWire payment changed them. Off by default, so
  /// a refresh keeps the current content on screen.
  final bool showLoader;

  const GetHomeData({required this.loadPackage, this.showLoader = false});

  @override
  List<Object?> get props => [loadPackage, showLoader];
}

class GetPlans extends HomeEvent {
  final String packageId;
  final String subscriberUuid;

  const GetPlans({required this.packageId, required this.subscriberUuid});

  @override
  List<Object?> get props => [packageId, subscriberUuid];
}
