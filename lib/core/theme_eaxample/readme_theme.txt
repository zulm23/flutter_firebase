Berikut contoh implementasi theme system enterprise-ready untuk Flutter dengan konsep:

Semantic Color
Material 3
Light & Dark Theme
reusable typography
scalable untuk aplikasi besar

Struktur:

core/theme/
├── app_color.dart
├── app_theme.dart
└── text_style.dart

Pendekatan ini lebih bagus daripada hardcode warna di widget.

❌ Buruk:

Container(
  color: Colors.blue,
)

✅ Bagus:

Container(
  color: AppColor.primary,
)
1. app_color.dart

Lokasi:

lib/core/theme/app_color.dart

Isi:

import 'package:flutter/material.dart';

abstract final class AppColor {
  AppColor._();

  /// Brand
  static const primary =
      Color(0xFF2563EB);

  static const secondary =
      Color(0xFF7C3AED);

  /// Semantic
  static const success =
      Color(0xFF16A34A);

  static const warning =
      Color(0xFFF59E0B);

  static const danger =
      Color(0xFFDC2626);

  static const info =
      Color(0xFF0EA5E9);

  /// Neutral
  static const black =
      Color(0xFF111827);

  static const white =
      Color(0xFFFFFFFF);

  static const grey50 =
      Color(0xFFF9FAFB);

  static const grey100 =
      Color(0xFFF3F4F6);

  static const grey200 =
      Color(0xFFE5E7EB);

  static const grey300 =
      Color(0xFFD1D5DB);

  static const grey400 =
      Color(0xFF9CA3AF);

  static const grey500 =
      Color(0xFF6B7280);

  static const grey600 =
      Color(0xFF4B5563);

  static const grey700 =
      Color(0xFF374151);

  static const grey800 =
      Color(0xFF1F2937);

  static const grey900 =
      Color(0xFF111827);

  /// Background
  static const background =
      Color(0xFFF8FAFC);

  static const darkBackground =
      Color(0xFF0F172A);

  /// Card
  static const card =
      Colors.white;

  static const darkCard =
      Color(0xFF1E293B);

  /// Border
  static const border =
      Color(0xFFE5E7EB);

  static const darkBorder =
      Color(0xFF334155);

  /// Text
  static const textPrimary =
      grey900;

  static const textSecondary =
      grey600;

  static const darkTextPrimary =
      white;

  static const darkTextSecondary =
      grey400;
}
2. text_style.dart

Lokasi:

lib/core/theme/text_style.dart

Isi:

import 'package:flutter/material.dart';

abstract final class AppTextStyle {
  AppTextStyle._();

  static const fontFamily =
      'Poppins';

  static TextStyle displayLarge =
      const TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    fontWeight: FontWeight.bold,
  );

  static TextStyle headlineLarge =
      const TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w700,
  );

  static TextStyle titleLarge =
      const TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );

  static TextStyle titleMedium =
      const TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static TextStyle bodyLarge =
      const TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static TextStyle bodyMedium =
      const TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );

  static TextStyle bodySmall =
      const TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  static TextStyle labelLarge =
      const TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );
}
Setup font di pubspec
flutter:
  fonts:
    - family: Poppins
      fonts:
        - asset: assets/fonts/Poppins-Regular.ttf
        - asset: assets/fonts/Poppins-Medium.ttf
          weight: 500
        - asset: assets/fonts/Poppins-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/Poppins-Bold.ttf
          weight: 700
3. app_theme.dart

Lokasi:

lib/core/theme/app_theme.dart

Isi:

import 'package:flutter/material.dart';

import 'app_color.dart';
import 'text_style.dart';

abstract final class AppTheme {
  AppTheme._();

  static ThemeData lightTheme =
      ThemeData(
    useMaterial3: true,

    brightness:
        Brightness.light,

    scaffoldBackgroundColor:
        AppColor.background,

    fontFamily:
        AppTextStyle
            .fontFamily,

    colorScheme:
        ColorScheme.light(
      primary:
          AppColor.primary,

      secondary:
          AppColor.secondary,

      error:
          AppColor.danger,

      surface:
          AppColor.white,
    ),

    textTheme: TextTheme(
      displayLarge:
          AppTextStyle
              .displayLarge,

      headlineLarge:
          AppTextStyle
              .headlineLarge,

      titleLarge:
          AppTextStyle
              .titleLarge,

      titleMedium:
          AppTextStyle
              .titleMedium,

      bodyLarge:
          AppTextStyle
              .bodyLarge,

      bodyMedium:
          AppTextStyle
              .bodyMedium,

      bodySmall:
          AppTextStyle
              .bodySmall,

      labelLarge:
          AppTextStyle
              .labelLarge,
    ),

    appBarTheme:
        const AppBarTheme(
      centerTitle: true,
      elevation: 0,
      backgroundColor:
          Colors.white,
    ),

    elevatedButtonTheme:
        ElevatedButtonThemeData(
      style:
          ElevatedButton.styleFrom(
        minimumSize:
            const Size(
          double.infinity,
          50,
        ),
        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(
            12,
          ),
        ),
      ),
    ),

    inputDecorationTheme:
        InputDecorationTheme(
      filled: true,
      fillColor:
          AppColor.white,

      border:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          12,
        ),
        borderSide:
            const BorderSide(
          color:
              AppColor.border,
        ),
      ),

      enabledBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          12,
        ),
        borderSide:
            const BorderSide(
          color:
              AppColor.border,
        ),
      ),

      focusedBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          12,
        ),
        borderSide:
            const BorderSide(
          color:
              AppColor.primary,
        ),
      ),
    ),
  );

  static ThemeData darkTheme =
      ThemeData(
    useMaterial3: true,

    brightness:
        Brightness.dark,

    scaffoldBackgroundColor:
        AppColor.darkBackground,

    fontFamily:
        AppTextStyle
            .fontFamily,

    colorScheme:
        ColorScheme.dark(
      primary:
          AppColor.primary,

      secondary:
          AppColor.secondary,

      surface:
          AppColor.darkCard,
    ),
  );
}
Setup di app.dart
import 'package:flutter/material.dart';

import '../theme/core/theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(
    BuildContext context,
  ) {

    return MaterialApp.router(
      debugShowCheckedModeBanner:
          false,

      theme:
          AppTheme.lightTheme,

      darkTheme:
          AppTheme.darkTheme,

      themeMode:
          ThemeMode.system,
    );
  }
}
Contoh penggunaan
Warna
Container(
  color: AppColor.primary,
)
Typography
Text(
  'Dashboard',
  style:
      context.textTheme
          .headlineLarge,
)
ColorScheme
Icon(
  Icons.home,
  color:
      context
          .colorScheme
          .primary,
)
Struktur final
core/
└── theme/
    ├── app_color.dart
    ├── app_theme.dart
    └── text_style.dart

Keuntungan pola ini untuk aplikasi besar:

warna konsisten
dark mode gampang
design system rapi
tidak hardcode style
mudah scaling ke 100+ screen
gampang implement semantic color UI/UX seperti yang biasa dipakai aplikasi enterprise.