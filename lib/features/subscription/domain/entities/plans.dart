class Plans {
  final String code;
  final String name;
  final String description;
  final int priceMonthly;
  final int priceYearly;
  final Limits limits;
  final Features features;

  Plans({
    required this.code,
    required this.name,
    required this.description,
    required this.priceMonthly,
    required this.priceYearly,
    required this.limits,
    required this.features,
  });
}

class Limits {
  final int maxOutles;
  final int maxUsers;
  final int maxServices;
  final int maxOrdersMonthly;

  Limits({
    required this.maxOutles,
    required this.maxUsers,
    required this.maxServices,
    required this.maxOrdersMonthly,
  });
}

class Features {
  final bool financialReport;
  final bool discounts;
  final bool publicOrder;
  final bool outletPaymentMethod;
  final bool auditLogs;
  final bool autoNotifications;

  Features({
    required this.financialReport,
    required this.discounts,
    required this.publicOrder,
    required this.outletPaymentMethod,
    required this.auditLogs,
    required this.autoNotifications,
  });
}
