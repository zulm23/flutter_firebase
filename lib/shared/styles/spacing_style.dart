import 'package:flutter/material.dart';
import 'package:flutter_store/core/constants/sizes.dart';

class TSpacingStyle {
  static const EdgeInsetsGeometry paddingWithAppbarHeight = EdgeInsets.only(
    top: TSizes.appBarHeight,
    left: TSizes.defaultSpacing,
    bottom: TSizes.defaultSpacing,
    right: TSizes.defaultSpacing,
  );
}
