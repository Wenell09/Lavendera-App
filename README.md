# Lavendera — Technical Documentation

## 1. System Overview & Tech Stack
Lavendera is a Flutter multi-platform laundry management application.
- **Dart SDK**: `^3.13.1`
- **UI Framework**: Flutter with `material_ui` (`^1.14.0`)
- **Routing**: `go_router` (`^18.2.1`) via `MaterialApp.router` (`lib/core/router/app_router.dart`)
- **State Management**: `flutter_bloc` (`^9.1.1`), `bloc` (`^9.2.1`)
- **Dependency Injection**: `get_it` (`^9.3.0`)
- **Network Client**: `dio` (`^5.11.1`) via `ApiClient` & `AuthInterceptor` (`lib/core/network/`)
- **Backend Services**: `supabase_flutter` (`^2.18.3`)
- **Local Persistence**: `flutter_secure_storage` (`^11.2.0`)
- **Media**: `image_picker` (`^1.2.4`)
- **Typography**: Poppins font family (`100`–`900` weights, including italic)

---

## 2. Architecture & Directory Structure
Strict Clean Architecture implementation (`Presentation` -> `Domain` -> `Data`) across modular feature slices.

```text
lib/
├── config/
│   ├── base_url/        # API base endpoint configuration
│   ├── colors/          # App color tokens (AppColors)
│   ├── supabase/        # Supabase URL & publishable key configuration
│   ├── theme/           # ThemeData definitions & ThemeBloc
│   └── typography/      # TextStyles definition (AppTextStyles)
├── core/
│   ├── di/              # Service locator setup (GetIt instance in injection.dart)
│   ├── error/           # ApiException & ApiErrorHandler mapping
│   ├── models/          # Shared models (PaginationModel)
│   ├── network/         # ApiClient, Dio setup & AuthInterceptor
│   ├── provider/        # Core state providers
│   ├── router/          # GoRouter configuration (app_router.dart, route_names.dart)
│   └── utils/           # Formatters (CurrencyFormatter, etc.)
├── features/
│   ├── auth/            # Login & registration flows
│   ├── customer/        # Customer CRUD & detail management
│   ├── discount/        # Discount codes & promotional rules
│   ├── home/            # Dashboard overview & quick menu
│   ├── navigation/      # Bottom navigation shell (IndexedStack)
│   ├── order/           # Order creation, listing, & detail tracking
│   ├── outlet/          # Outlet CRUD & detail management
│   ├── outlet_payment_method/ # Payment gateways/methods per outlet
│   ├── outlet_user/     # Staff assignment per outlet
│   ├── profile/         # User profile state & repository
│   ├── report/          # Financial summaries & analytics
│   ├── service/         # Laundry service catalog (kiloan/satuan)
│   ├── service_category/# Laundry service categories
│   ├── splash/          # Initialization & auth token validation gate
│   ├── subscription/    # Subscription plans & billing UI
│   ├── tenant/          # Tenant business profile & edit
│   └── user/            # Staff/user management
└── main.dart            # Application entrypoint (runApp, MaterialApp.router, DI init)
```

---

## 3. Core Modules & Data Flow

### Routing (`lib/core/router/`)
- **`RouteNames`** (`route_names.dart`): Centralized route path constants for all pages.
- **`appRouter`** (`app_router.dart`): `GoRouter` instance wired to `MaterialApp.router` in `main.dart` with `initialLocation: RouteNames.splash`.
- **Navigation**: Pages navigate using `context.push`, `context.go`, `context.pushReplacement`, and `context.pop`, passing entities/IDs via `state.extra` (and Dart 3 records for multi-argument routes such as `EditOutletPaymentMethodPage`).

### Dependency Injection (`lib/core/di/injection.dart`)
- Singleton instances and factory blocs registered via `GetIt.I`.
- Initialized synchronously/asynchronously inside `main()` before `runApp()`.

### Network & Error Handling
- **ApiClient & Dio**: Centralized `ApiClient` backed by Dio with `AuthInterceptor` attaching bearer tokens from `flutter_secure_storage`.
- **Error Mapping**: `ApiErrorHandler` intercepts Dio exceptions (`DioException`), translating network/HTTP status codes into typed `ApiException` instances consumed by BLoC states.

### Feature Architecture Pattern
Each feature folder (`lib/features/[feature_name]/`) strictly contains:
- **`data/`**: Remote data sources, model classes mapping JSON (`fromMap`/`toMap`), and repository implementations.
- **`domain/`**: Pure entities, repository interfaces, and use cases.
- **`presentation/`**: Pages, widgets, and BLoC state management (`Bloc`, `Event`, `State`).

---

## 4. Build, Run, & Test Commands

### Prerequisites
- Dart SDK `^3.13.1` with Flutter SDK installed
- Connected device / emulator / browser

### Setup & Execution
```bash
# Install dependencies
flutter pub get

# Run code generation / asset check if needed
flutter clean
flutter pub get

# Run debug build on target device
flutter run
```

### Testing & Analysis Suite
Static analysis and unit/BLoC tests using `flutter_lints`, `mocktail`, and `bloc_test`:
```bash
flutter analyze
flutter test
```
