abstract final class StorageKey {
  StorageKey._();

  /// Authentication
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';

  static const String isLogin = 'is_login';
  // static const String emailLogin = 'email_login';
  // static const String passwordLogin = 'password_login';

  static const String verifyEmail = 'verify_email';

  /// User
  // static const String user = 'user';
  // static const String userId = 'user_id';
  // static const String userRole = 'user_role';

  /// Settings
  // static const String language = 'language';
  static const String themeMode = 'theme_mode';
  static const String firstInstall = 'first_install';

  /// Cache
  // static const String cachedProfile = 'cached_profile';
  // static const String cachedStudent = 'cached_student';

  /// Auth
  static const rememberMe = "REMEMBER_ME";
  static const rememberMeEmail = "REMEMBER_ME_EMAIL";
  static const rememberMePassword = "REMEMBER_ME_PASSWORD";
}
