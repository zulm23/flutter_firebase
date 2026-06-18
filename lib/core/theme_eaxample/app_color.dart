import 'package:flutter/material.dart';

abstract final class AppColor {
  AppColor._();

  /// Brand
  static const primary = Color(0xFF2563EB);
  static const secondary = Color(0xFF7C3AED);

  /// Semantic
  static const success = Color(0xFF16A34A);
  static const warning = Color(0xFFF59E0B);
  static const danger = Color(0xFFDC2626);
  static const info = Color(0xFF0EA5E9);

  /// Neutral
  static const black = Color(0xFF111827);
  static const white = Color(0xFFFFFFFF);
  static const grey50 = Color(0xFFF9FAFB);
  static const grey100 = Color(0xFFF3F4F6);
  static const grey200 = Color(0xFFE5E7EB);
  static const grey300 = Color(0xFFD1D5DB);
  static const grey400 = Color(0xFF9CA3AF);
  static const grey500 = Color(0xFF6B7280);
  static const grey600 = Color(0xFF4B5563);
  static const grey700 = Color(0xFF374151);
  static const grey800 = Color(0xFF1F2937);
  static const grey900 = Color(0xFF111827);

  /// Background
  static const background = Color(0xFFF8FAFC);
  static const darkBackground = Color(0xFF0F172A);

  /// Card
  static const card = Colors.white;
  static const darkCard = Color(0xFF1E293B);

  /// Border
  static const border = Color(0xFFE5E7EB);
  static const darkBorder = Color(0xFF334155);

  /// Text
  static const textPrimary = grey900;
  static const textSecondary = grey600;

  static const darkTextPrimary = white;
  static const darkTextSecondary = grey400;
}
