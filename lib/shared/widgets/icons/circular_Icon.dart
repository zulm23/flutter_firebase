import 'package:flutter/material.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';

class CircularIcon extends StatelessWidget {
  const CircularIcon({
    super.key,
    required this.icon,
    this.width,
    this.height,
    this.size = TSizes.iconLg,
    this.IconColor,
    this.bgColor,
    this.onPressed,
  });

  final IconData icon;
  final double? width, height, size;
  final Color? IconColor, bgColor;
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: bgColor != null
            ? bgColor
            : isDark
            ? TColors.light.withValues(alpha: 0.1)
            : TColors.black.withValues(alpha: 0.1),
      ),
      child: IconButton(
        mouseCursor: SystemMouseCursors.click,
        onPressed: onPressed,
        icon: Icon(icon, color: IconColor, size: size),
      ),
    );
  }
}
