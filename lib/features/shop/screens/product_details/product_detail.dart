import 'package:flutter/material.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/shared/widgets/texts/section_heading.dart';
import 'package:flutter_store/features/shop/screens/product_details/widgets/bottom_add_to_cart.dart';
import 'package:flutter_store/features/shop/screens/product_details/widgets/product_attribute.dart';
import 'package:flutter_store/features/shop/screens/product_details/widgets/product_detail_image_slider.dart';
import 'package:flutter_store/features/shop/screens/product_details/widgets/product_meta_data.dart';
import 'package:flutter_store/features/shop/screens/product_details/widgets/rating_share_widget.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:go_router/go_router.dart';
import 'package:readmore/readmore.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Product Image Slider
            ProductImageSlider(),

            /// product details
            Padding(
              padding: EdgeInsets.only(
                right: TSizes.defaultSpacing,
                top: TSizes.defaultSpacing,
                left: TSizes.defaultSpacing,
              ),
              child: Column(
                children: [
                  /// rating and share
                  RatingAndShare(),
                  // SizedBox(height: TSizes.spaceBetweenSections),

                  /// price title, stock, and brand
                  ProductMetaData(),
                  SizedBox(height: TSizes.spaceBetweenSections),

                  /// Attributes
                  ProductAttribute(),

                  /// checkout button\
                  SizedBox(height: TSizes.spaceBetweenSections),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text("Check Out"),
                    ),
                  ),
                  SizedBox(height: TSizes.spaceBetweenSections),

                  /// description
                  SectionHeading(text: "Description"),
                  SizedBox(height: TSizes.spaceBetweenItems),
                  ReadMoreText(
                    "Flutter is Google's mobile UI open source framework to build high-quality native (super fast) interfaces for iOS and Android apps with the unified codebase.",
                    trimMode: TrimMode.Line,
                    trimLines: 2,
                    colorClickableText: Colors.pink,
                    trimCollapsedText: 'Show more',
                    trimExpandedText: 'Show less',
                    moreStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    lessStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  /// reviews
                  Divider(),
                  SizedBox(height: TSizes.spaceBetweenItems),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SectionHeading(text: "Review (199)"),
                      IconButton(
                        onPressed: () {
                          context.push(RouteName.product_reviews);
                        },
                        icon: Icon(
                          Icons.arrow_right,
                          size: 18,
                          // color: Colors.w,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: TSizes.spaceBetweenSections),
            BottomAddToCart(),
          ],
        ),
      ),
    );
  }
}
