import 'package:lavendera/features/subscription/domain/entities/subscription.dart';
import 'package:lavendera/features/subscription/domain/repositories/subscription_repository.dart';

class GetSubscriptionUseCase {
  final SubscriptionRepository subscriptionRepository;
  GetSubscriptionUseCase({required this.subscriptionRepository});

  Future<Subscription> call() async {
    return await subscriptionRepository.getSubscription();
  }
}
