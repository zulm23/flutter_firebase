import 'package:flutter/material.dart';
import 'package:flutter_store/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:flutter_store/features/navigation_menu/presentation/pages/navigation_menu.dart';
import 'package:flutter_store/features/authentication/presentation/page/login.dart';
import 'package:flutter_store/features/authentication/presentation/page/onboarding_page.dart';
import 'package:flutter_store/features/authentication/presentation/page/forgot_password.dart';
import 'package:flutter_store/features/authentication/presentation/page/reset_passaword.dart';
import 'package:flutter_store/features/authentication/presentation/page/singup.dart';
import 'package:flutter_store/features/authentication/presentation/page/verify_email.dart';
import 'package:flutter_store/features/personalization/presentation/address/add_new_address.dart';
import 'package:flutter_store/features/personalization/presentation/address/address.dart';
import 'package:flutter_store/features/personalization/presentation/profile/profile.dart';
import 'package:flutter_store/features/shop/screens/all_product/all_product.dart';
import 'package:flutter_store/features/shop/screens/brand/all_brand.dart';
import 'package:flutter_store/features/shop/screens/cart/cart.dart';
import 'package:flutter_store/features/shop/screens/checkout/checkout.dart';
import 'package:flutter_store/features/shop/screens/order/order.dart';
import 'package:flutter_store/features/shop/screens/product_details/product_detail.dart';
import 'package:flutter_store/features/shop/screens/product_reviews/product_reviews.dart';
import 'package:flutter_store/features/shop/screens/sub_cataegories/sub_category.dart';
import 'package:flutter_store/shared/widgets/success_screen/success_screen.dart';
import 'package:flutter_store/splashScreen.dart';
import 'package:go_router/go_router.dart';

import 'route_guard.dart';
import 'route_name.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  // routerNeglect: true,
  initialLocation: RouteName.login,
  debugLogDiagnostics: false,
  redirect: (context, state) => RouteGuard.authGuard(state.matchedLocation),
  routes: [
    GoRoute(
      path: RouteName.splashScreen,
      builder: (context, state) => SplashScreenApp(),
    ),
    GoRoute(
      path: RouteName.singup,
      builder: (context, state) => const SingupScreen(),
    ),
    GoRoute(
      path: RouteName.verify_email,
      builder: (context, state) {
        final email = state.extra as String?;
        return VerifyEmailScreen(email: email);
      },
    ),
    GoRoute(
      path: RouteName.screen_success,
      builder: (context, state) {
        final data = state.extra as SuccessScreenData;
        return SuccessScreen(data: data);
      },
    ),
    GoRoute(
      path: RouteName.forgot_password,
      builder: (context, state) {
        return ForgotPassword();
      },
    ),
    GoRoute(
      path: RouteName.reset_password,
      builder: (context, state) {
        return ResetPassaword();
      },
    ),
    GoRoute(
      path: RouteName.navigation_menu,
      builder: (context, state) {
        return NavigationMenu();
      },
    ),
    GoRoute(
      path: RouteName.login,
      builder: (context, state) {
        return LoginScreen();
      },
    ),
    GoRoute(
      path: RouteName.onBoarding,
      builder: (context, state) => const OnBoardingScreen(),
    ),
    GoRoute(
      path: RouteName.profile,
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: RouteName.product_detail,
      builder: (context, state) => const ProductDetailScreen(),
    ),
    GoRoute(
      path: RouteName.product_reviews,
      builder: (context, state) => const ProductReviewsScreen(),
    ),
    GoRoute(
      path: RouteName.user_address,
      builder: (context, state) => const UserAddressScreen(),
    ),
    GoRoute(
      path: RouteName.add_new_user_address,
      builder: (context, state) => const AddNewAddressScreen(),
    ),
    GoRoute(
      path: RouteName.cart,
      builder: (context, state) => const CartScreen(),
    ),
    GoRoute(
      path: RouteName.checkout,
      builder: (context, state) => const CheckoutScreen(),
    ),
    GoRoute(
      path: RouteName.order,
      builder: (context, state) => const OrderScreen(),
    ),
    GoRoute(
      path: RouteName.sub_category,
      builder: (context, state) => const SubCategoryScreen(),
    ),
    GoRoute(
      path: RouteName.all_product,
      builder: (context, state) => const AllProductScreen(),
    ),
    GoRoute(
      path: RouteName.all_brand,
      builder: (context, state) => const AllBrandScreen(),
    ),
    GoRoute(
      path: RouteName.dashboard,
      builder: (context, state) => const DashboardPage(),
    ),
  ],
);

/*
Setup di app.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';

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
*/
