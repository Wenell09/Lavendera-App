import 'package:lavendera/features/subscription/domain/entities/plans.dart';

class Subscription {
  final Plans plans;
  final String status;
  final String billingCycle;
  final DateTime currentPeriodStart;
  final DateTime currentPeriodEnd;
  final Usage usage;
  Subscription({
    required this.plans,
    required this.status,
    required this.billingCycle,
    required this.currentPeriodStart,
    required this.currentPeriodEnd,
    required this.usage,
  });
}

class Usage {
  final int outlets;
  final int users;
  final int services;
  final int ordersThisMonth;
  Usage({
    required this.outlets,
    required this.users,
    required this.services,
    required this.ordersThisMonth,
  });
}
