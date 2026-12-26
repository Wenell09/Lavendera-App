part of 'subscription_bloc.dart';

@immutable
sealed class SubscriptionState {}

final class SubscriptionInitial extends SubscriptionState {}

final class SubscriptionLoading extends SubscriptionState {}

final class SubscriptionLoaded extends SubscriptionState {
  final Subscription subscription;
  SubscriptionLoaded({required this.subscription});
}

final class SubscriptionError extends SubscriptionState {
  final String message;
  SubscriptionError({required this.message});
}
