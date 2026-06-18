import 'package:flutter/material.dart';

abstract final class AppConstant {
  AppConstant._();

  /// App Info
  static const String appName = 'Aplikasi PPDB';

  static const String appVersion = '1.0.0';

  /// Pagination
  static const int pageSize = 10;

  /// Animation
  static const Duration animationDuration = Duration(milliseconds: 300);

  /// Debounce Search
  static const Duration debounceDuration = Duration(milliseconds: 500);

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
  static const double mobileWidth = 600;
  static const double tabletWidth = 1024;
  static const double desktopWidth = 1440;

  /// Default Loading
  static const int shimmerItemCount = 6;

  /// Date Format
  /// sudah di set di extention datetime
  // static const String dateFormat = 'dd MMM yyyy';
  // static const String dateTimeFormat = 'dd MMM yyyy HH:mm';

  /// Default Locale
  static const Locale locale = Locale('id');
}
