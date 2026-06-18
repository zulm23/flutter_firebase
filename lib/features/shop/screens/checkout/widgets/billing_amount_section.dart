import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/rounded_container.dart';
import 'package:flutter_store/shared/widgets/texts/section_heading.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';

class BillingAmountSection extends StatelessWidget {
  const BillingAmountSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);
    return Column(
      children: [
        SectionHeading(
          text: "Payment Method",
          showActionButton: true,
          buttonTitle: "change",
        ),
        SizedBox(height: TSizes.spaceBetweenItems / 2),
        Row(
          children: [
            RoundedContainer(
              padding: EdgeInsets.all(TSizes.sm),
              width: 56,
              height: 35,
              bgColor: isDark ? TColors.light : TColors.dark,
              child: Image(image: AssetImage(TImages.icon_bag)),
            ),
            SizedBox(width: TSizes.spaceBetweenItems / 2),
            Text("Paypal", style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ],
    );
  }

}