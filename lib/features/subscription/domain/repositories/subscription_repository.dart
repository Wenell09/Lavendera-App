import 'package:lavendera/features/subscription/domain/entities/plans.dart';
import 'package:lavendera/features/subscription/domain/entities/subscription.dart';

abstract class SubscriptionRepository {
  Future<List<Plans>> getPlans();
  Future<Subscription> getSubscription();
}
