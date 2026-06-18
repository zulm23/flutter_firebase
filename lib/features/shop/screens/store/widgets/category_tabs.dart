import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/brands/brand_show_case.dart';
import 'package:flutter_store/shared/widgets/layouts/grid_layout.dart';
import 'package:flutter_store/shared/widgets/product/product_cards/product_card_vertical.dart';
import 'package:flutter_store/shared/widgets/texts/section_heading.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';

class CategoryTabs extends StatelessWidget {
  const CategoryTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      // physics: const NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: EdgeInsets.all(TSizes.defaultSpacing),
          child: Column(
            children: [
              // BRANDS
              BrandShowCase(
                images: [
                  TImages.bag_fruit,
                  TImages.bag_apple,
                  TImages.bag_full,
                ],
              ),
              BrandShowCase(
                images: [
                  TImages.bag_fruit,
                  TImages.bag_apple,
                  TImages.bag_full,
                ],
              ),
              SizedBox(height: TSizes.spaceBetweenItems),

              //PRODUCTS
              SectionHeading(
                text: "You might like",
                showActionButton: true,
                onPressed: () {},
              ),
              SizedBox(height: TSizes.spaceBetweenItems),

              GridLayout(
                itemCount: 4,
                itemBuilder: (_, index) => ProductCardVertical(),
              ),
              SizedBox(height: TSizes.spaceBetweenSections),
            ],
          ),
        ),
      ],
    );
  }
}
