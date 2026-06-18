import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/appbar/appbar.dart';
import 'package:flutter_store/shared/widgets/images/rounded_image.dart';
import 'package:flutter_store/shared/widgets/product/product_cards/product_card_horizontal.dart';
import 'package:flutter_store/shared/widgets/texts/section_heading.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';

class SubCategoryScreen extends StatelessWidget {
  const SubCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppbar(
        showBackArror: true,
        title: Text("Sport", style: Theme.of(context).textTheme.headlineMedium),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(TSizes.defaultSpacing),
        child: Column(
          children: [
            ///banner
            RoundedImage(
              width: double.infinity,
              height: 200,
              imageUrl: TImages.banner3,
              applyImageRadius: true,
            ),
            SizedBox(height: TSizes.spaceBetweenItems),

            ///sub category
            Column(
              children: [
                SectionHeading(text: "Sport shirt", showActionButton: true),
                SizedBox(height: TSizes.spaceBetweenItems / 2),
                SizedBox(
                  height: 120,
                  child: ListView.separated(
                    itemCount: 5,
                    separatorBuilder: (context, index) =>
                        SizedBox(width: TSizes.spaceBetweenItems),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => ProductCardHorizontal(),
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
