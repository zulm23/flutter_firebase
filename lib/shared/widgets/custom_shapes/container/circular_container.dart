import 'package:flutter/material.dart';
import 'package:flutter_store/core/constants/colors.dart';

class CircularContainer extends StatelessWidget {
  const CircularContainer({
    super.key,
    this.width = 400,
    this.heigth = 400,
    this.radius = 400,
    this.padding = 0,
    this.child,
    this.margin = EdgeInsets.zero,
    this.backgroundColor = TColors.white,
  });

  final double width, heigth;
  final double radius, padding;
  final Widget? child;
  final EdgeInsets margin;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: heigth,
      width: width,
      padding: EdgeInsets.all(padding),
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(400),
        color: backgroundColor,
      ),
      child: child,
    );
  }
}
