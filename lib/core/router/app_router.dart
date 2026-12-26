import 'package:go_router/go_router.dart';
import 'package:lavendera/core/router/route_names.dart';
import 'package:lavendera/features/auth/presentation/pages/login_page.dart';
import 'package:lavendera/features/auth/presentation/pages/register_page.dart';
import 'package:lavendera/features/customer/domain/entities/customer.dart';
import 'package:lavendera/features/customer/presentation/pages/add_customer_page.dart';
import 'package:lavendera/features/customer/presentation/pages/customer_detail_page.dart';
import 'package:lavendera/features/customer/presentation/pages/customer_page.dart';
import 'package:lavendera/features/customer/presentation/pages/edit_customer_page.dart';
import 'package:lavendera/features/discount/domain/entities/discount.dart';
import 'package:lavendera/features/discount/presentation/pages/add_discount_page.dart';
import 'package:lavendera/features/discount/presentation/pages/discount_detail_page.dart';
import 'package:lavendera/features/discount/presentation/pages/discount_page.dart';
import 'package:lavendera/features/navigation/presentation/pages/navigation_page.dart';
import 'package:lavendera/features/order/presentation/pages/create_order_page.dart';
import 'package:lavendera/features/order/presentation/pages/order_detail_page.dart';
import 'package:lavendera/features/outlet/domain/entities/outlet.dart';
import 'package:lavendera/features/outlet/presentation/pages/add_outlet_page.dart';
import 'package:lavendera/features/outlet/presentation/pages/edit_outlet_page.dart';
import 'package:lavendera/features/outlet/presentation/pages/outlet_detail_page.dart';
import 'package:lavendera/features/outlet/presentation/pages/outlet_page.dart';
import 'package:lavendera/features/outlet_payment_method/domain/entities/outlet_payment_method.dart';
import 'package:lavendera/features/outlet_payment_method/presentation/pages/add_outlet_payment_method_page.dart';
import 'package:lavendera/features/outlet_payment_method/presentation/pages/edit_outlet_payment_method_page.dart';
import 'package:lavendera/features/outlet_payment_method/presentation/pages/outlet_payment_method_page.dart';
import 'package:lavendera/features/outlet_user/presentation/pages/outlet_user_page.dart';
import 'package:lavendera/features/service/domain/entities/service_item.dart';
import 'package:lavendera/features/service/presentation/pages/add_service_page.dart';
import 'package:lavendera/features/service/presentation/pages/service_detail_page.dart';
import 'package:lavendera/features/service/presentation/pages/service_page.dart';
import 'package:lavendera/features/service_category/domain/entities/service_category.dart';
import 'package:lavendera/features/service_category/presentation/pages/add_service_category_page.dart';
import 'package:lavendera/features/service_category/presentation/pages/service_category_detail_page.dart';
import 'package:lavendera/features/service_category/presentation/pages/service_category_page.dart';
import 'package:lavendera/features/splash/presentation/pages/splash_page.dart';
import 'package:lavendera/features/subscription/presentation/bloc/pages/plans_page.dart';
import 'package:lavendera/features/tenant/domain/entities/tenant.dart';
import 'package:lavendera/features/tenant/presentation/pages/edit_tenant_page.dart';
import 'package:lavendera/features/tenant/presentation/pages/tenant_detail_page.dart';
import 'package:lavendera/features/user/domain/entities/user.dart';
import 'package:lavendera/features/user/presentation/pages/add_user_page.dart';
import 'package:lavendera/features/user/presentation/pages/edit_user_page.dart';
import 'package:lavendera/features/user/presentation/pages/user_detail_page.dart';
import 'package:lavendera/features/user/presentation/pages/user_page.dart';

final appRouter = GoRouter(
  initialLocation: RouteNames.splash,
  routes: [
    GoRoute(
      path: RouteNames.splash,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: RouteNames.login,
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: RouteNames.register,
      builder: (context, state) => const RegisterPage(),
    ),
    GoRoute(
      path: RouteNames.navigation,
      builder: (context, state) => const NavigationPage(),
    ),
    GoRoute(
      path: RouteNames.plans,
      builder: (context, state) => const PlansPage(),
    ),
    GoRoute(
      path: RouteNames.serviceCategories,
      builder: (context, state) => const ServiceCategoryPage(),
    ),
    GoRoute(
      path: RouteNames.addServiceCategory,
      builder: (context, state) => const AddServiceCategoryPage(),
    ),
    GoRoute(
      path: RouteNames.serviceCategoryDetail,
      builder: (context, state) =>
          ServiceCategoryDetailPage(category: state.extra as ServiceCategory),
    ),
    GoRoute(
      path: RouteNames.services,
      builder: (context, state) => const ServicePage(),
    ),
    GoRoute(
      path: RouteNames.addService,
      builder: (context, state) => const AddServicePage(),
    ),
    GoRoute(
      path: RouteNames.serviceDetail,
      builder: (context, state) =>
          ServiceDetailPage(service: state.extra as LaundryService),
    ),
    GoRoute(
      path: RouteNames.customers,
      builder: (context, state) => const CustomerPage(),
    ),
    GoRoute(
      path: RouteNames.addCustomer,
      builder: (context, state) => const AddCustomerPage(),
    ),
    GoRoute(
      path: RouteNames.customerDetail,
      builder: (context, state) =>
          CustomerDetailPage(customerId: state.extra as String),
    ),
    GoRoute(
      path: RouteNames.editCustomer,
      builder: (context, state) =>
          EditCustomerPage(customer: state.extra as Customer),
    ),
    GoRoute(
      path: RouteNames.discounts,
      builder: (context, state) => const DiscountPage(),
    ),
    GoRoute(
      path: RouteNames.addDiscount,
      builder: (context, state) => const AddDiscountPage(),
    ),
    GoRoute(
      path: RouteNames.discountDetail,
      builder: (context, state) =>
          DiscountDetailPage(discount: state.extra as Discount),
    ),
    GoRoute(
      path: RouteNames.outlets,
      builder: (context, state) => const OutletPage(),
    ),
    GoRoute(
      path: RouteNames.addOutlet,
      builder: (context, state) => const AddOutletPage(),
    ),
    GoRoute(
      path: RouteNames.outletDetail,
      builder: (context, state) =>
          OutletDetailPage(outlet: state.extra as Outlet),
    ),
    GoRoute(
      path: RouteNames.editOutlet,
      builder: (context, state) =>
          EditOutletPage(outlet: state.extra as Outlet),
    ),
    GoRoute(
      path: RouteNames.outletUsers,
      builder: (context, state) =>
          OutletUserPage(outlet: state.extra as Outlet),
    ),
    GoRoute(
      path: RouteNames.outletPaymentMethods,
      builder: (context, state) =>
          OutletPaymentMethodPage(outlet: state.extra as Outlet),
    ),
    GoRoute(
      path: RouteNames.addOutletPaymentMethod,
      builder: (context, state) =>
          AddOutletPaymentMethodPage(outlet: state.extra as Outlet),
    ),
    GoRoute(
      path: RouteNames.editOutletPaymentMethod,
      builder: (context, state) {
        return EditOutletPaymentMethodPage(
          outlet: state.extra as Outlet,
          paymentMethod: state.extra as OutletPaymentMethod,
        );
      },
    ),
    GoRoute(
      path: RouteNames.users,
      builder: (context, state) => const UserPage(),
    ),
    GoRoute(
      path: RouteNames.addUser,
      builder: (context, state) => const AddUserPage(),
    ),
    GoRoute(
      path: RouteNames.userDetail,
      builder: (context, state) =>
          UserDetailPage(userId: state.extra as String),
    ),
    GoRoute(
      path: RouteNames.editUser,
      builder: (context, state) => EditUserPage(user: state.extra as User),
    ),
    GoRoute(
      path: RouteNames.tenantDetail,
      builder: (context, state) =>
          TenantDetailPage(tenantId: state.extra as String),
    ),
    GoRoute(
      path: RouteNames.editTenant,
      builder: (context, state) =>
          EditTenantPage(tenant: state.extra as Tenant),
    ),
    GoRoute(
      path: RouteNames.createOrder,
      builder: (context, state) => const CreateOrderPage(),
    ),
    GoRoute(
      path: RouteNames.orderDetail,
      builder: (context, state) =>
          OrderDetailPage(orderId: state.extra as String),
    ),
  ],
);
