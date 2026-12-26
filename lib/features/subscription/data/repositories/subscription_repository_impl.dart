import 'package:lavendera/features/subscription/data/datasources/subscription_remote_data_source.dart';
import 'package:lavendera/features/subscription/domain/entities/plans.dart';
import 'package:lavendera/features/subscription/domain/entities/subscription.dart';
import 'package:lavendera/features/subscription/domain/repositories/subscription_repository.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SubscriptionRemoteDataSource subscriptionRemoteDataSource;
  SubscriptionRepositoryImpl({required this.subscriptionRemoteDataSource});

  @override
  Future<List<Plans>> getPlans() async {
    final result = await subscriptionRemoteDataSource.getPlans();
    return result.map((e) => e.toEntity()).toList();
  }

  @override
  Future<Subscription> getSubscription() async {
    final result = await subscriptionRemoteDataSource.getSubscription();
    return result.toEntity();
  }
}
