import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/rounded_container.dart';
import 'package:flutter_store/shared/widgets/images/circular_image.dart';
import 'package:flutter_store/shared/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:flutter_store/shared/widgets/texts/product_price_text.dart';
import 'package:flutter_store/shared/widgets/texts/product_title_text.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/enum.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';

class ProductMetaData extends StatelessWidget {
  const ProductMetaData({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ///Price and sale price
        /// sale tag
        Row(
          children: [
            /// sale tag
            RoundedContainer(
              radius: TSizes.sm,
              bgColor: TColors.secondary.withValues(alpha: .8),
              padding: EdgeInsets.symmetric(
                horizontal: TSizes.sm,
                vertical: TSizes.xs,
              ),
              child: Text(
                '25%',
                style: Theme.of(
                  context,
                ).textTheme.labelLarge!.apply(color: TColors.black),
              ),
            ),

            /// Price
            SizedBox(width: TSizes.spaceBetweenItems),
            Text(
              'Rp. 1.000',
              style: Theme.of(context).textTheme.titleSmall!.apply(
                decoration: TextDecoration.lineThrough,
              ),
            ),
            SizedBox(width: TSizes.spaceBetweenItems),
            ProductPriceText(price: "2.000", isLarge: true),
          ],
        ),

        ///title
        SizedBox(width: TSizes.spaceBetweenItems * 1.5),
        const ProductTitleText(title: "Green Nike Sport Shirt"),

        ///stock status
        SizedBox(width: TSizes.spaceBetweenItems * 1.5),
        Row(
          children: [
            const ProductTitleText(title: "status : "),
            SizedBox(width: TSizes.spaceBetweenItems),
            Text('in stock', style: Theme.of(context).textTheme.titleMedium),
          ],
        ),

        ///brand
        SizedBox(height: TSizes.spaceBetweenItems),
        Row(
          children: [
            CircularImage(
              iconColor: THelperFuntions.isDarkMode(context)
                  ? TColors.white
                  : TColors.black,
              height: 32,
              width: 32,
              imagePath: TImages.icon_shoes,
            ),
            // SizedBox(width: TSizes.spaceBetweenItems),
            BrandTitleWithVerifiedIcon(
              title: "Nike",
              brandTextSize: TextSizes.medium,
            ),
          ],
        ),
      ],
    );
  }
}
