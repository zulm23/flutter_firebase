import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/images/rounded_image.dart';
import 'package:flutter_store/shared/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:flutter_store/shared/widgets/texts/product_title_text.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';

class CartItem extends StatelessWidget {
  const CartItem({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);
    return Row(
      children: [
        ///Image
        RoundedImage(
          imageUrl: TImages.icon_bag,
          padding: EdgeInsets.all(TSizes.sm),
          height: 60,
          width: 60,
          backgroundColor: isDark ? TColors.darkGrey : TColors.light,
        ),

        /// Title, Price and Size
        SizedBox(width: TSizes.spaceBetweenItems),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BrandTitleWithVerifiedIcon(title: "Bag Fruit"),
              ProductTitleText(
                title: "Rasa buah yang enak adfasfadsfasdfasd",
                maxLines: 1,
              ),

              /// Attribute
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: "Color : ",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: "Green",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    TextSpan(
                      text: "Size : ",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: "UK 32",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
