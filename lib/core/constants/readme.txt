Berikut contoh isi file untuk api_constant.dart, app_constant.dart, dan storage_key.dart yang cocok untuk arsitektur Flutter + Clean Architecture + Dio + Riverpod Generator + GoRouter.

Saya buat dengan pola yang enterprise-friendly, scalable, dan mudah di-maintain.

1. api_constant.dart

Lokasi:

lib/core/constants/api_constant.dart

Isi:

abstract final class ApiConstant {
  ApiConstant._();

  /// Base URL
  static const String baseUrl =
      'https://api.domainanda.com/api/v1';

  /// Timeout
  static const Duration connectTimeout =
      Duration(seconds: 30);

  static const Duration receiveTimeout =
      Duration(seconds: 30);

  static const Duration sendTimeout =
      Duration(seconds: 30);

  /// Headers
  static const String contentType =
      'application/json';

  static const String accept =
      'application/json';

  /// Auth endpoint
  static const String login =
      '/auth/login';

  static const String register =
      '/auth/register';

  static const String logout =
      '/auth/logout';

  static const String refreshToken =
      '/auth/refresh-token';

  /// User endpoint
  static const String profile =
      '/user/profile';

  static const String updateProfile =
      '/user/update';

  /// Student endpoint (contoh PPDB)
  static const String students =
      '/students';

  static const String studentDetail =
      '/students/detail';

  /// Header Key
  static const String authorization =
      'Authorization';

  static const String bearer =
      'Bearer';
}
Kenapa seperti ini?

Daripada hardcode:

dio.post('/login')

lebih aman:

dio.post(ApiConstant.login)

Keuntungan:

typo lebih sedikit
gampang refactor
endpoint terpusat
mudah pindah versi API (v1 → v2)
2. app_constant.dart

Lokasi:

lib/core/constants/app_constant.dart

Isi:

import 'package:flutter/material.dart';

abstract final class AppConstant {
  AppConstant._();

  /// App Info
  static const String appName =
      'Aplikasi PPDB';

  static const String appVersion =
      '1.0.0';

  /// Pagination
  static const int pageSize = 10;

  /// Animation
  static const Duration animationDuration =
      Duration(milliseconds: 300);

  /// Debounce Search
  static const Duration debounceDuration =
      Duration(milliseconds: 500);

  /// UI Spacing
  static const double paddingXS = 4;
  static const double paddingSM = 8;
  static const double paddingMD = 16;
  static const double paddingLG = 24;
  static const double paddingXL = 32;

  /// Border Radius
  static const double radiusSM = 8;
  static const double radiusMD = 12;
  static const double radiusLG = 20;

  /// Breakpoint Responsive
  static const double mobileWidth =
      600;

  static const double tabletWidth =
      1024;

  static const double desktopWidth =
      1440;

  /// Default Loading
  static const int shimmerItemCount =
      6;

  /// Date Format
  static const String dateFormat =
      'dd MMM yyyy';

  static const String dateTimeFormat =
      'dd MMM yyyy HH:mm';

  /// Default Locale
  static const Locale locale =
      Locale('id');
}
Kenapa dipisah?

Karena angka magic number seperti:

padding: EdgeInsets.all(16)

buruk untuk maintainability.

Lebih bagus:

padding: EdgeInsets.all(
  AppConstant.paddingMD,
)

Kalau design berubah:

16 → 20

cukup edit 1 tempat.

3. storage_key.dart

Lokasi:

lib/core/constants/storage_key.dart

Isi:

abstract final class StorageKey {
  StorageKey._();

  /// Authentication
  static const String accessToken =
      'access_token';

  static const String refreshToken =
      'refresh_token';

  static const String isLogin =
      'is_login';

  /// User
  static const String user =
      'user';

  static const String userId =
      'user_id';

  static const String userRole =
      'user_role';

  /// Settings
  static const String language =
      'language';

  static const String themeMode =
      'theme_mode';

  static const String firstInstall =
      'first_install';

  /// Cache
  static const String cachedProfile =
      'cached_profile';

  static const String cachedStudent =
      'cached_student';
}
Contoh implementasi
Save token
await secureStorage.write(
  key: StorageKey.accessToken,
  value: token,
);
Get token
final token =
    await secureStorage.read(
  key: StorageKey.accessToken,
);
Shared Preferences
await prefs.setBool(
  StorageKey.isLogin,
  true,
);
Kenapa pakai abstract final class?

Daripada:

class ApiConstant {}

lebih baik:

abstract final class ApiConstant

karena:

Tidak bisa di-instansiasi

❌

ApiConstant();
Tidak bisa diwariskan (extends)
Jelas bahwa ini utility/static only
Lebih modern di Dart 3