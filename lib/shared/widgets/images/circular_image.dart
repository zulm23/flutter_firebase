import 'package:flutter/material.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';

class CircularImage extends StatelessWidget {
  const CircularImage({
    super.key,
    required this.imagePath,
    this.fit,
    this.isNetworkImage = false,
    this.iconColor,
    this.bgColor,
    this.width = 56,
    this.height = 56,
    this.padding = TSizes.sm,
  });

  final BoxFit? fit;
  final String imagePath;
  final bool isNetworkImage;
  final Color? iconColor, bgColor;
  final double width, height, padding;

  @override
  Widget build(BuildContext context) {
    final bool isDark = THelperFuntions.isDarkMode(context);

    return Container(
      padding: EdgeInsets.all(padding),
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: bgColor ?? (isDark ? TColors.black : TColors.white),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Center(
        child: Image(
          fit: fit,
          color: iconColor ?? (isDark ? TColors.white : TColors.black),
          image: isNetworkImage
              ? NetworkImage(imagePath)
              : AssetImage(imagePath) as ImageProvider,
        ),
      ),
    );
  }
}
