import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/rounded_container.dart';
import 'package:flutter_store/shared/widgets/images/circular_image.dart';
import 'package:flutter_store/shared/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:flutter_store/core/constants/enum.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';

class BrandCard extends StatelessWidget {
  const BrandCard({super.key, this.showBorder = true, this.onTap});

  final bool showBorder;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      mouseCursor: SystemMouseCursors.click,
      onTap: onTap,
      child: RoundedContainer(
        padding: EdgeInsets.all(TSizes.sm),
        showBorder: showBorder,
        bgColor: Colors.transparent,
        child: Row(
          children: [
            Flexible(
              child: CircularImage(imagePath: TImages.icon_school_uniform),
            ),
            SizedBox(width: TSizes.spaceBetweenItems / 2),
            //TEXT
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BrandTitleWithVerifiedIcon(
                    title: "NIKE",
                    brandTextSize: TextSizes.large,
                  ),
                  Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    "256 products yang tersedia",
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
