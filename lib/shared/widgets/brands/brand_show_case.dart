import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/brands/brand_card.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/rounded_container.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';

class BrandShowCase extends StatelessWidget {
  const BrandShowCase({super.key, required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return RoundedContainer(
      showBorder: true,
      borderColor: TColors.darkGrey,
      bgColor: Colors.transparent,
      padding: EdgeInsets.all(TSizes.sm),
      margin: EdgeInsets.only(bottom: TSizes.spaceBetweenItems),
      child: Column(
        children: [
          // BRAND WITH PRODUCT COUNT
          BrandCard(showBorder: false),
          SizedBox(height: TSizes.spaceBetweenItems),

          // BRAND TOP 3 PRODUCTS IMAGE
          Row(
            children: images
                .map((img) => brandTopProductsImageWidget(img, context))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget brandTopProductsImageWidget(String image, BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);

    return Expanded(
      child: RoundedContainer(
        height: 100,
        bgColor: isDark ? TColors.darkGrey : TColors.light,
        padding: EdgeInsets.all(TSizes.sm),
        margin: EdgeInsets.only(right: TSizes.sm),
        child: Image(
          fit: BoxFit.contain,
          // color: Colors.transparent,
          image: AssetImage(image),
        ),
      ),
    );
  }
}
