import 'package:flutter/material.dart';
import 'package:flutter_store/core/constants/colors.dart';

class RoundedContainer extends StatelessWidget {
  const RoundedContainer({
    super.key,
    this.width,
    this.height,
    this.child,
    this.padding,
    this.margin,
    this.bgColor = TColors.white,
    this.borderColor = TColors.borderPrimary,
    this.radius = 20.0,
    this.showBorder = false,
  });

  final double? width, height;
  final double radius;
  final Widget? child;
  final EdgeInsetsGeometry? padding, margin;
  final Color? bgColor;
  final Color borderColor;
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(radius),
        border: showBorder ? Border.all(color: borderColor) : null,
      ),
      child: child,
    );
  }
}
