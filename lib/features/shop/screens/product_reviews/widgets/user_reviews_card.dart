import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/rounded_container.dart';
import 'package:flutter_store/shared/widgets/product/ratings/rating_indicator.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';

class UserReviewsCard extends StatelessWidget {
  const UserReviewsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(backgroundImage: AssetImage(TImages.bag_fruit)),
                SizedBox(width: TSizes.spaceBetweenItems),
                Text("John Deo", style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            IconButton(onPressed: () {}, icon: Icon(Iconsax.more_circle)),
          ],
        ),

        /// USER REVIEW
        SizedBox(height: TSizes.spaceBetweenItems),
        Row(
          children: [
            AppRatingBarIndicator(rating: 3.5),
            SizedBox(width: TSizes.spaceBetweenItems),
            Text("01 nov 2021", style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        SizedBox(width: TSizes.spaceBetweenItems),
        ReadMoreText(
          "the user interface of the app is quite intuitive. O was able to navigate and make purchases seamleass, great job. the user interface of the app is quite intuitive. O was able to navigate and make purchases seamleass, great job.",
          trimMode: TrimMode.Line,
          // trimLength: 20,
          trimExpandedText: " show less",
          trimCollapsedText: ' show more',
          trimLines: 2,
          moreStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: TColors.primary,
          ),
          lessStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: TColors.primary,
          ),
        ),

        /// COMPANY REVIEW
        SizedBox(height: TSizes.spaceBetweenItems),
        RoundedContainer(
          padding: EdgeInsets.all(TSizes.md),
          bgColor: isDark ? TColors.darkerGrey : TColors.grey,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Bang Zulm Store",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    "02 Feb 2102",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              ReadMoreText(
                "the user interface of the app is quite intuitive. O was able to navigate and make purchases seamleass, great job. the user interface of the app is quite intuitive. O was able to navigate and make purchases seamleass, great job.",
                trimMode: TrimMode.Line,
                // trimLength: 20,
                trimExpandedText: " show less",
                trimCollapsedText: ' show more',
                trimLines: 2,
                moreStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: TColors.primary,
                ),
                lessStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: TColors.primary,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: TSizes.spaceBetweenSections),
      ],
    );
  }
}
