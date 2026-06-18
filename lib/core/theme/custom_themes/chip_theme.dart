import 'package:flutter/material.dart';
import 'package:flutter_store/core/constants/colors.dart';

class TChipTheme {

  static ChipThemeData lightChipTheme = ChipThemeData(
    disabledColor: Colors.grey.withValues(alpha: 0.4),
    labelStyle: const TextStyle(
      // fontSize: 14,
      color: Colors.black
    ),
    selectedColor: TColors.primary,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    checkmarkColor: Colors.white
    // backgroundColor: Colors.grey.withValues(alpha: 0.1),
    // secondarySelectedColor: TColors.primary,
    );

    static ChipThemeData darkChipTheme = ChipThemeData(
    disabledColor: Colors.grey,
    labelStyle: const TextStyle(
      // fontSize: 14,
      color: Colors.white
    ),
    selectedColor: TColors.primary,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    checkmarkColor: Colors.white
    // backgroundColor: Colors.grey.withValues(alpha: 0.1),
    // secondarySelectedColor: TColors.primary,
    );
    
}