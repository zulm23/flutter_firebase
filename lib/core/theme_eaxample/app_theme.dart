import 'package:flutter/material.dart';

import 'app_color.dart';
import 'text_style.dart';
/*
Setup di app.dart
import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';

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
*/
abstract final class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    brightness: Brightness.light,

    scaffoldBackgroundColor: AppColor.background,

    fontFamily: AppTextStyle.fontFamily,

    colorScheme: ColorScheme.light(
      primary: AppColor.primary,

      secondary: AppColor.secondary,

      error: AppColor.danger,

      surface: AppColor.white,
    ),

    textTheme: TextTheme(
      displayLarge: AppTextStyle.displayLarge,
      headlineLarge: AppTextStyle.headlineLarge,

      titleLarge: AppTextStyle.titleLarge,
      titleMedium: AppTextStyle.titleMedium,

      bodyLarge: AppTextStyle.bodyLarge,
      bodyMedium: AppTextStyle.bodyMedium,
      bodySmall: AppTextStyle.bodySmall,

      labelLarge: AppTextStyle.labelLarge,
    ),

    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.white,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColor.white,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColor.border),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColor.border),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColor.primary),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColor.darkBackground,

    fontFamily: AppTextStyle.fontFamily,

    colorScheme: ColorScheme.dark(
      primary: AppColor.primary,

      secondary: AppColor.secondary,

      surface: AppColor.darkCard,
    ),
  );
}
