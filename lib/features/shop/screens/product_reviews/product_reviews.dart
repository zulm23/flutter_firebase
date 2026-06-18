import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/appbar/appbar.dart';
import 'package:flutter_store/shared/widgets/product/ratings/rating_indicator.dart';
import 'package:flutter_store/features/shop/screens/product_reviews/widgets/rating_progress_indicator.dart';
import 'package:flutter_store/features/shop/screens/product_reviews/widgets/user_reviews_card.dart';
import 'package:flutter_store/core/constants/sizes.dart';

class ProductReviewsScreen extends StatelessWidget {
  const ProductReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // APPBAR
      appBar: TAppbar(
        showBackArror: true,
        title: Text(
          ' Reviews and Ratings',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      // BODY
      body: SingleChildScrollView(
        padding: EdgeInsets.all(TSizes.defaultSpacing),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Rating and Reviews are verified and are from people who use athe same type of product. They are not from people who have used the product for a long time, but they are from people who have used the product for a short time.",
            ),
            SizedBox(height: TSizes.spaceBetweenItems),

            ///OVERALL PRODUCT RATING
            OverallProductRating(),
            AppRatingBarIndicator(rating: 3.5),
            Text("12.662", style: Theme.of(context).textTheme.bodySmall),
            SizedBox(height: TSizes.spaceBetweenSections),

            /// USER REVIEWS LIST
            UserReviewsCard(),
            UserReviewsCard(),
            UserReviewsCard(),
            UserReviewsCard(),

            ///
          ],
        ),
      ),
    );
  }
}
