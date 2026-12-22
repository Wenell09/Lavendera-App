part of 'plans_bloc.dart';

@immutable
sealed class PlansEvent {}

class GetPlansEvent extends PlansEvent {}
