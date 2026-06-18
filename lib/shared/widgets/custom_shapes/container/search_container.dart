import 'package:flutter/material.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/device/device_utility.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';

class SearchContainer extends StatelessWidget {
  const SearchContainer({
    super.key,
    required this.text,
    this.icon = Iconsax.search_normal,
    this.showBackground = true,
    this.showBorder = true,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(
      horizontal: TSizes.defaultSpacing,
    ),
  });

  final String text;
  final IconData? icon;
  final bool showBackground, showBorder;
  final EdgeInsetsGeometry padding;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);

    return InkWell(
      mouseCursor: SystemMouseCursors.click,
      onTap: onTap,
      child: Padding(
        padding: padding,
        child: Container(
          width: TDeviceUtils.getScreenWidth(context),
          padding: EdgeInsets.all(TSizes.md),
          decoration: BoxDecoration(
            color: showBackground
                ? isDark
                      ? TColors.dark
                      : TColors.light
                : Colors.transparent,
            borderRadius: BorderRadius.circular(TSizes.cardRadiusLG),
            border: showBorder ? Border.all(color: TColors.grey) : null,
          ),
          child: Row(
            children: [
              Icon(icon, color: TColors.darkerGrey),
              SizedBox(width: TSizes.md),
              Text(
                text,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall!.apply(color: TColors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
