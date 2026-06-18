Struktur:

core/router/
├── app_router.dart
├── route_name.dart
└── route_guard.dart

Fitur:

✅ Auth guard (login redirect)
✅ Guest guard (sudah login tidak bisa ke login page)
✅ Named route
✅ Typed navigation lebih aman
✅ Siap untuk role-based guard nanti

1. route_name.dart

Tujuan:
Centralized route path dan route name.

Lokasi:

lib/core/router/route_name.dart

Isi:

abstract final class RouteName {
  RouteName._();

  /// Splash
  static const String splash =
      '/';

  /// Auth
  static const String login =
      '/login';

  static const String register =
      '/register';

  /// Dashboard
  static const String dashboard =
      '/dashboard';

  /// Profile
  static const String profile =
      '/profile';

  /// Student
  static const String students =
      '/students';

  static const String studentDetail =
      '/student-detail';
}
Kenapa begini?

Daripada hardcode:

❌

context.go('/dashboard');

Lebih aman:

✅

context.go(RouteName.dashboard);

Kalau route berubah:

/dashboard
↓
/home

cukup ubah satu tempat.

2. route_guard.dart

Tujuan:
Proteksi halaman.

Lokasi:

lib/core/router/route_guard.dart

Isi:

import '../../core/constants/storage_key.dart';
import '../../core/storage/shared_pref_service.dart';
import 'route_name.dart';

class RouteGuard {
  RouteGuard._();

  /// Cek login
  static bool get isLoggedIn {
    return SharedPrefService()
        .getBool(
      StorageKey.isLogin,
    );
  }

  /// Auth Guard
  static String? authGuard(
    String location,
  ) {

    final loggedIn =
        isLoggedIn;

    final isAuthRoute =
        location ==
            RouteName.login ||
        location ==
            RouteName.register;

    /// belum login
    if (!loggedIn &&
        !isAuthRoute) {
      return RouteName.login;
    }

    /// sudah login
    /// jangan ke login lagi
    if (loggedIn &&
        isAuthRoute) {
      return RouteName.dashboard;
    }

    return null;
  }
}
Cara kerja guard
Case 1

User belum login buka:

/dashboard

Redirect:

/login
Case 2

User sudah login buka:

/login

Redirect:

/dashboard
3. app_router.dart

Lokasi:

lib/core/router/app_router.dart

Isi:

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import 'route_guard.dart';
import 'route_name.dart';

part '../../core/router/app_router.g.dart';

final _rootNavigatorKey =
    GlobalKey<NavigatorState>();

@riverpod
GoRouter appRouter(
  Ref ref,
) {

  return GoRouter(
    navigatorKey:
        _rootNavigatorKey,

    initialLocation:
        RouteName.splash,

    debugLogDiagnostics:
        true,

    redirect: (
      context,
      state,
    ) {

      return RouteGuard
          .authGuard(
        state.matchedLocation,
      );
    },

    routes: [
      /// Splash
      GoRoute(
        path:
            RouteName.splash,
        name: 'splash',
        builder: (
          context,
          state,
        ) =>
            const SplashPage(),
      ),

      /// Login
      GoRoute(
        path:
            RouteName.login,
        name: 'login',
        builder: (
          context,
          state,
        ) =>
            const LoginPage(),
      ),

      /// Dashboard
      GoRoute(
        path:
            RouteName.dashboard,
        name: 'dashboard',
        builder: (
          context,
          state,
        ) =>
            const DashboardPage(),
      ),
    ],
  );
}

Generate:

dart run build_runner build -d
Setup di app.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/router/core/router/app_router.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {

    final router =
        ref.watch(
      appRouterProvider,
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner:
          false,

      routerConfig: router,
    );
  }
}
Navigasi
Pindah halaman
Replace screen
context.go(
  RouteName.dashboard,
);
Push screen
context.push(
  RouteName.profile,
);
Back
context.pop();
Passing data
Kirim object
context.push(
  RouteName.studentDetail,
  extra: student,
);

Terima:

final student =
    state.extra
        as StudentEntity;
Nested route besar

Untuk aplikasi besar:

router/
├── app_router.dart
├── route_name.dart
├── route_guard.dart
├── auth_routes.dart
├── dashboard_routes.dart
└── student_routes.dart

Contoh:

final authRoutes = [
  GoRoute(
    path: RouteName.login,
    builder: (_, __) =>
        const LoginPage(),
  ),
];

Lalu:

routes: [
  ...authRoutes,
  ...dashboardRoutes,
]

Ini jauh lebih maintainable ketika sudah 50+ screen.

Flow login
App Start
    ↓
Splash
    ↓
cek isLogin
    ↓
false → Login
true  → Dashboard
Struktur final
core/
└── router/
    ├── app_router.dart
    ├── route_name.dart
    └── route_guard.dart

Dengan pola ini, nanti tinggal tambah:

role guard
permission guard
deep link
web route
desktop route
shell route (sidebar/dashboard layout)

tanpa merombak arsitektur.