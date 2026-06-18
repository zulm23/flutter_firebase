import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/rounded_container.dart';
import 'package:flutter_store/shared/widgets/icons/circular_Icon.dart';
import 'package:flutter_store/shared/widgets/images/rounded_image.dart';
import 'package:flutter_store/shared/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:flutter_store/shared/widgets/texts/product_price_text.dart';
import 'package:flutter_store/shared/widgets/texts/product_title_text.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';

class ProductCardHorizontal extends StatelessWidget {
  const ProductCardHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);
    return Container(
      width: 310,
      padding: EdgeInsets.all(1),
      decoration: BoxDecoration(
        // boxShadow: [ShadowsStyle.verticalProductShadow],
        borderRadius: BorderRadius.circular(TSizes.productItemRadius),
        color: isDark ? TColors.darkerGrey : TColors.lightContainer,
      ),
      child: Row(
        children: [
          /// ---Thumbnail image
          RoundedContainer(
            height: 120,
            padding: EdgeInsets.all(TSizes.sm),
            bgColor: isDark ? TColors.dark : TColors.light,
            child: Stack(
              children: [
                SizedBox(
                  height: 120,
                  width: 120,
                  child: RoundedImage(
                    imageUrl: TImages.bag_fruit,
                    applyImageRadius: true,
                  ),
                ),
                // SALE TAG
                Positioned(
                  top: 12,
                  child: RoundedContainer(
                    radius: TSizes.sm,
                    padding: EdgeInsets.symmetric(
                      horizontal: TSizes.sm,
                      vertical: TSizes.xs,
                    ),
                    bgColor: TColors.secondary.withValues(alpha: 0.8),
                    child: Text(
                      "25%",
                      style: Theme.of(
                        context,
                      ).textTheme.labelLarge!.apply(color: TColors.black),
                    ),
                  ),
                ),

                // FAVORITE ICON
                Positioned(
                  top: 0,
                  right: 0,
                  child: CircularIcon(
                    icon: Iconsax.heart5,
                    IconColor: Colors.red,
                    // bgColor: TColors.light,
                  ),
                ),
              ],
            ),
          ),

          /// --- Detail
          SizedBox(
            width: 172,
            child: Padding(
              padding: EdgeInsets.only(top: TSizes.md, left: TSizes.md),
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProductTitleText(
                        title: "Tas yang mempunyai rasa yang banyak",
                        smallSize: true,
                      ),
                      SizedBox(height: TSizes.spaceBetweenItems / 2),
                      BrandTitleWithVerifiedIcon(title: "Tas"),
                    ],
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      /// price
                      Flexible(
                        child: ProductPriceText(price: "2356 - adsfasfa"),
                      ),

                      /// add to cart button
                      Container(
                        decoration: BoxDecoration(
                          color: TColors.dark,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(TSizes.cardRadiusMd),
                            bottomRight: Radius.circular(
                              TSizes.productItemRadius,
                            ),
                          ),
                        ),
                        child: SizedBox(
                          height: TSizes.iconLg * 1.2,
                          width: TSizes.iconLg * 1.2,
                          child: Center(
                            child: Icon(Iconsax.add, color: TColors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
