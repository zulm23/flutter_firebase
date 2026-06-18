import 'package:flutter_store/core/storage/local_storage.dart';

import '../../core/constants/storage_key.dart';
import 'route_name.dart';

class RouteGuard {
  RouteGuard._();

  /// Cek login
  static bool get isLoggedIn {
    return LocalStorage().shared.getBool(StorageKey.isLogin);
  }

  /// Cek first time
  static bool get isFirstTimeInstall =>
      LocalStorage().shared.getBool(StorageKey.firstInstall);

  /// Cek verify email
  static bool get isVerifyEmail =>
      LocalStorage().shared.getBool(StorageKey.verifyEmail);

  /// Auth Guard
  static String? authGuard(String location) {
    /// fitst install
    if (!isFirstTimeInstall) {
      return RouteName.onBoarding;
    }
    if (isVerifyEmail) {
      return RouteName.verify_email;
    }

    /// cek user login
    final loggedIn = isLoggedIn;

    final isAuthRoute =
        location == RouteName.login ||
        location == RouteName.singup ||
        location == RouteName.forgot_password;

    /// belum login
    if (!loggedIn && !isAuthRoute) {
      return RouteName.login;
    }

    /// sudah login
    /// jangan ke login lagi
    if (loggedIn && isAuthRoute) {
      return RouteName.navigation_menu;
    }

    return null;
  }
}
