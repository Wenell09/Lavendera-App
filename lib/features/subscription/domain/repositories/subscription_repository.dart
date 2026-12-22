import 'package:lavendera/features/subscription/domain/entities/plans.dart';

abstract class SubscriptionRepository {
  Future<List<Plans>> getPlans();
}
