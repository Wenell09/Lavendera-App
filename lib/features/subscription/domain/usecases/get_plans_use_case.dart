import 'package:lavendera/features/subscription/domain/entities/plans.dart';
import 'package:lavendera/features/subscription/domain/repositories/subscription_repository.dart';

class GetPlansUseCase {
  final SubscriptionRepository subscriptionRepository;
  GetPlansUseCase({required this.subscriptionRepository});

  Future<List<Plans>> call() async {
    return await subscriptionRepository.getPlans();
  }
}
