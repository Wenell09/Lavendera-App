import 'package:lavendera/features/subscription/domain/entities/plans.dart';

class PlansModel {
  final String code;
  final String name;
  final String description;
  final int priceMonthly;
  final int priceYearly;
  final LimitsModel limitsModel;
  final FeaturesModel featuresModel;

  PlansModel({
    required this.code,
    required this.name,
    required this.description,
    required this.priceMonthly,
    required this.priceYearly,
    required this.limitsModel,
    required this.featuresModel,
  });

  factory PlansModel.fromJson(Map<String, dynamic> json) {
    return PlansModel(
      code: json["code"] ?? "",
      name: json["name"] ?? "",
      description: json["description"] ?? "",
      priceMonthly: json["price_monthly"] ?? 0,
      priceYearly: json["price_yearly"] ?? 0,
      limitsModel: LimitsModel.fromJson(json["limits"]),
      featuresModel: FeaturesModel.fromJson(json["features"]),
    );
  }

  Plans toEntity() {
    return Plans(
      code: code,
      name: name,
      description: description,
      priceMonthly: priceMonthly,
      priceYearly: priceYearly,
      limits: limitsModel.toEntity(),
      features: featuresModel.toEntity(),
    );
  }
}

class LimitsModel {
  final int maxOutles;
  final int maxUsers;
  final int maxServices;
  final int maxOrdersMonthly;

  LimitsModel({
    required this.maxOutles,
    required this.maxUsers,
    required this.maxServices,
    required this.maxOrdersMonthly,
  });

  factory LimitsModel.fromJson(Map<String, dynamic> json) {
    return LimitsModel(
      maxOutles: json["max_outlets"] ?? 0,
      maxUsers: json["max_users"] ?? 0,
      maxServices: json["max_services"] ?? 0,
      maxOrdersMonthly: json["max_orders_monthly"] ?? 0,
    );
  }

  Limits toEntity() {
    return Limits(
      maxOutles: maxOutles,
      maxUsers: maxUsers,
      maxServices: maxServices,
      maxOrdersMonthly: maxOrdersMonthly,
    );
  }
}

class FeaturesModel {
  final bool financialReport;
  final bool discounts;
  final bool publicOrder;
  final bool outletPaymentMethod;
  final bool auditLogs;
  final bool autoNotifications;

  FeaturesModel({
    required this.financialReport,
    required this.discounts,
    required this.publicOrder,
    required this.outletPaymentMethod,
    required this.auditLogs,
    required this.autoNotifications,
  });

  factory FeaturesModel.fromJson(Map<String, dynamic> json) {
    return FeaturesModel(
      financialReport: json["financial_report"] ?? false,
      discounts: json["discounts"] ?? false,
      publicOrder: json["public_order"] ?? false,
      outletPaymentMethod: json["outlet_payment_method"] ?? false,
      auditLogs: json["audit_logs"] ?? false,
      autoNotifications: json["auto_notifications"] ?? false,
    );
  }

  Features toEntity() {
    return Features(
      financialReport: financialReport,
      discounts: discounts,
      publicOrder: publicOrder,
      outletPaymentMethod: outletPaymentMethod,
      auditLogs: auditLogs,
      autoNotifications: autoNotifications,
    );
  }
}
