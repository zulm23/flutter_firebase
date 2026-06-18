import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/chips/choice_chip.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/rounded_container.dart';
import 'package:flutter_store/shared/widgets/texts/product_price_text.dart';
import 'package:flutter_store/shared/widgets/texts/product_title_text.dart';
import 'package:flutter_store/shared/widgets/texts/section_heading.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';

class ProductAttribute extends StatelessWidget {
  const ProductAttribute({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);

    return Column(
      children: [
        /// selected attribute pricing and description
        RoundedContainer(
          padding: EdgeInsets.all(TSizes.md),
          bgColor: isDark ? TColors.darkerGrey : TColors.grey,
          child: Column(
            children: [
              /// Title, price, and Stock status
              Row(
                children: [
                  SectionHeading(text: "Variation"),
                  SizedBox(width: TSizes.spaceBetweenItems),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          /// actual price
                          ProductTitleText(title: "Price : ", smallSize: true),
                          SizedBox(width: TSizes.spaceBetweenItems),
                          Text(
                            "Rp. 2.000",
                            style: Theme.of(context).textTheme.titleSmall!
                                .apply(decoration: TextDecoration.lineThrough),
                          ),

                          /// sale price
                          SizedBox(width: TSizes.spaceBetweenItems),
                          ProductPriceText(price: "2.500"),
                        ],
                      ),

                      /// Stock
                      Row(
                        children: [
                          ProductTitleText(title: "Stock : ", smallSize: true),
                          SizedBox(width: TSizes.spaceBetweenItems),
                          Text(
                            "In Stock",
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              /// Variation Description
              ProductTitleText(
                title:
                    "This is description of the product and it can go upto max 4 lines",
                smallSize: true,
                maxLines: 4,
              ),
            ],
          ),
        ),

        /// attribute
        const SizedBox(height: TSizes.spaceBetweenItems),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeading(text: "Colors"),
            SizedBox(height: TSizes.spaceBetweenItems / 2),
            Wrap(
              spacing: TSizes.spaceBetweenItems / 2,
              children: [
                AppChoiceChip(
                  text: "green",
                  selected: true,
                  onSelected: (p0) {},
                ),
                AppChoiceChip(
                  text: "red",
                  selected: false,
                  onSelected: (p0) {},
                ),
                AppChoiceChip(
                  text: "yellow",
                  selected: false,
                  onSelected: (p0) {},
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: TSizes.spaceBetweenSections),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeading(text: "Size"),
            SizedBox(height: TSizes.spaceBetweenItems / 2),
            Wrap(
              spacing: TSizes.spaceBetweenItems,
              children: [
                AppChoiceChip(
                  text: "EU 34",
                  selected: false,
                  onSelected: (p0) {},
                ),
                AppChoiceChip(
                  text: "EU 36",
                  selected: false,
                  onSelected: (p0) {},
                ),
                AppChoiceChip(
                  text: "EU 38",
                  selected: true,
                  onSelected: (p0) {},
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
