import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/texts/brand_title_text.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/enum.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:iconsax/iconsax.dart';

class BrandTitleWithVerifiedIcon extends StatelessWidget {
  const BrandTitleWithVerifiedIcon({
    super.key,
    required this.title,
    this.textColor,
    this.itemColor,
    this.textAlign,
    this.brandTextSize,
    this.maxlines = 1,
  });

  final String title;
  final int maxlines; // Adjust as needed
  final Color? textColor, itemColor;
  final TextAlign? textAlign;
  final TextSizes? brandTextSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        BrandTitleText(
          title: title,
          color: textColor,
          textAlign: textAlign,
          brandTextSize: brandTextSize ?? TextSizes.small,
          maxlines: maxlines,
        ),
        SizedBox(width: TSizes.spaceBetweenItems / 4),
        Icon(Iconsax.verify5, color: TColors.primary, size: TSizes.iconXs),
      ],
    );
  }
}
