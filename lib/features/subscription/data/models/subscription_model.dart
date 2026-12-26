import 'package:lavendera/features/subscription/data/models/plans_model.dart';
import 'package:lavendera/features/subscription/domain/entities/subscription.dart';

class SubscriptionModel {
  final PlansModel plansModel;
  final String status;
  final String billingCycle;
  final DateTime currentPeriodStart;
  final DateTime currentPeriodEnd;
  final UsageModel usageModel;
  SubscriptionModel({
    required this.plansModel,
    required this.status,
    required this.billingCycle,
    required this.currentPeriodStart,
    required this.currentPeriodEnd,
    required this.usageModel,
  });

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
      plansModel: PlansModel.fromJson(json["plan"]),
      status: json["status"],
      billingCycle: json["billing_cycle"] ?? "",
      currentPeriodStart: json["current_period_start"] != null
          ? DateTime.parse(json["current_period_start"])
          : DateTime.now(),
      currentPeriodEnd: json["current_period_end"] != null
          ? DateTime.parse(json["current_period_end"])
          : DateTime.now(),
      usageModel: UsageModel.fromJson(json["usage"]),
    );
  }

  Subscription toEntity() {
    return Subscription(
      plans: plansModel.toEntity(),
      status: status,
      billingCycle: billingCycle,
      currentPeriodStart: currentPeriodStart,
      currentPeriodEnd: currentPeriodEnd,
      usage: usageModel.toEntity(),
    );
  }
}

class UsageModel {
  final int outlets;
  final int users;
  final int services;
  final int ordersThisMonth;
  UsageModel({
    required this.outlets,
    required this.users,
    required this.services,
    required this.ordersThisMonth,
  });

  factory UsageModel.fromJson(Map<String, dynamic> json) {
    return UsageModel(
      outlets: json["outlets"] ?? 0,
      users: json["users"] ?? 0,
      services: json["services"] ?? 0,
      ordersThisMonth: json["orders_this_month"] ?? 0,
    );
  }

  Usage toEntity() {
    return Usage(
      outlets: outlets,
      users: users,
      services: services,
      ordersThisMonth: ordersThisMonth,
    );
  }
}
