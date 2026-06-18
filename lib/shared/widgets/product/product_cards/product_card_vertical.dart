import 'package:flutter/material.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/shared/styles/shadows.dart';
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
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class ProductCardVertical extends StatelessWidget {
  const ProductCardVertical({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);

    return InkWell(
      onTap: () => context.push(RouteName.product_detail),
      mouseCursor: SystemMouseCursors.click,
      child: Container(
        width: 180,
        // height: 120,
        padding: EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [ShadowsStyle.verticalProductShadow],
          color: isDark ? TColors.dark : TColors.light,
          borderRadius: BorderRadius.circular(TSizes.productItemRadius),
        ),
        child: Column(
          children: [
            // THUMBNAIL, WIHSLIST, DISCOUNT, TAG
            RoundedContainer(
              height: 180,
              padding: EdgeInsets.all(TSizes.sm),
              bgColor: isDark ? TColors.dark : TColors.light,
              child: Stack(
                children: [
                  //thumbnail image
                  RoundedImage(
                    applyImageRadius: true,
                    // isNetworkImage: true,
                    imageUrl: TImages.bag_fruit,
                    // "https://thumbs.dreamstime.com/b/vector-logos-collection-most-famous-fashion-brands-world-format-available-illustrator-ai-nike-logo-119869268.jpg?w=768",
                    onTap: () {
                      print("RoundedImage tapped!");
                    },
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
                      icon: Iconsax.heart,
                      IconColor: Colors.red,
                      // bgColor: TColors.light,
                    ),
                  ),
                ],
              ),
            ),

            // PRODUCT DETAILS
            SizedBox(height: TSizes.spaceBetweenItems / 2),
            Padding(
              padding: EdgeInsets.only(left: TSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductTitleText(title: "Tas rasa buah", smallSize: true),
                  SizedBox(height: TSizes.spaceBetweenItems / 2),
                  BrandTitleWithVerifiedIcon(title: "Mang Eddy Store"),
                ],
              ),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // PRICE ROW
                Padding(
                  padding: const EdgeInsets.all(TSizes.sm),
                  child: ProductPriceText(price: "100,000"),
                ),
                // ADD TO CART BUTTON
                Container(
                  decoration: BoxDecoration(
                    color: isDark ? TColors.light : TColors.dark,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(TSizes.cardRadiusMd),
                      bottomRight: Radius.circular(TSizes.productItemRadius),
                    ),
                  ),
                  child: SizedBox(
                    width: TSizes.iconLg * 1.2,
                    height: TSizes.iconLg * 1.2,
                    child: Center(
                      child: Icon(
                        Iconsax.add,
                        color: isDark ? TColors.dark : TColors.light,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
