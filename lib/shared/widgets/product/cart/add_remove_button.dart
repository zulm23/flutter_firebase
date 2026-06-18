import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/icons/circular_Icon.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';

class ProductQuantityWithAddRemoveButton extends StatelessWidget {
  const ProductQuantityWithAddRemoveButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);
    return Row(
      children: [
        SizedBox(width: 70),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularIcon(
              icon: Iconsax.minus,
              width: 32,
              height: 32,
              size: TSizes.md,
              IconColor: isDark ? TColors.white : TColors.black,
            ),
            SizedBox(width: TSizes.spaceBetweenItems),
            Text("3", style: Theme.of(context).textTheme.titleSmall),
            SizedBox(width: TSizes.spaceBetweenItems),
            CircularIcon(
              icon: Iconsax.add,
              width: 32,
              height: 32,
              size: TSizes.md,
              IconColor: isDark ? TColors.white : TColors.black,
            ),
          ],
        ),
      ],
    );
  }
}
