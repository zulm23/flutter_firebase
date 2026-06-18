import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/appbar/appbar.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/curved_edges/curved_edges_widget.dart';
import 'package:flutter_store/shared/widgets/images/rounded_image.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';

class ProductImageSlider extends StatelessWidget {
  const ProductImageSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);
    return CurveEdgeWidget(
      child: Container(
        color: isDark ? TColors.darkerGrey : TColors.lightGrey,
        child: Stack(
          children: [
            /// Main large image
            Container(
              padding: EdgeInsets.all(TSizes.productItemRadius * 2),
              height: 400,
              child: Center(child: Image(image: AssetImage(TImages.bag_fruit))),
            ),

            /// image slider
            Positioned(
              right: 0,
              bottom: 30,
              left: TSizes.defaultSpacing,
              child: SizedBox(
                height: 80,
                child: ListView.separated(
                  physics: AlwaysScrollableScrollPhysics(),
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => RoundedImage(
                    imageUrl: TImages.bag_fruit,
                    width: 80,
                    height: 80,
                    border: Border.all(color: TColors.primary),
                    padding: EdgeInsets.all(TSizes.sm),
                    backgroundColor: isDark ? TColors.dark : TColors.white,
                  ),
                  separatorBuilder: (context, index) =>
                      Container(width: TSizes.spaceBetweenItems),
                  itemCount: 8,
                ),
              ),
            ),

            /// appbar
            TAppbar(
              showBackArror: true,
              actions: [
                IconButton(
                  icon: Icon(Iconsax.heart5, color: Colors.red),
                  onPressed: () {
                    // Handle share action
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
