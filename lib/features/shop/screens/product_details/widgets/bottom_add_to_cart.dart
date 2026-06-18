import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/icons/circular_Icon.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';

class BottomAddToCart extends StatelessWidget {
  const BottomAddToCart({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: TSizes.defaultSpacing,
        vertical: TSizes.defaultSpacing / 2,
      ),
      decoration: BoxDecoration(
        color: isDark ? TColors.darkerGrey : TColors.light,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(TSizes.cardRadiusLG),
          topRight: Radius.circular(TSizes.cardRadiusLG),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircularIcon(
                icon: Iconsax.minus,
                height: 50,
                width: 50,
                bgColor: TColors.darkGrey,
                IconColor: TColors.white,
              ),
              SizedBox(width: TSizes.spaceBetweenItems),
              Text("2", style: Theme.of(context).textTheme.titleSmall),
              SizedBox(width: TSizes.spaceBetweenItems),
              CircularIcon(
                icon: Iconsax.add,
                height: 50,
                width: 50,
                bgColor: TColors.darkGrey,
                IconColor: TColors.white,
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {},
            child: Text("add to chart"),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.all(TSizes.md),
              backgroundColor: TColors.black,
              side: BorderSide(color: TColors.black),
            ),
          ),
        ],
      ),
    );
  }
}
