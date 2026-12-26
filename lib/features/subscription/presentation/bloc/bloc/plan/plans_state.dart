part of 'plans_bloc.dart';

@immutable
sealed class PlansState {}

final class PlansInitial extends PlansState {}

final class PlansLoading extends PlansState {}

final class PlansLoaded extends PlansState {
  final List<Plans> plans;
  PlansLoaded({required this.plans});
}

final class PlansError extends PlansState {}
