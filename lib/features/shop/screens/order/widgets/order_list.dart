import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/rounded_container.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';

class OrderList extends StatelessWidget {
  const OrderList({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);
    return ListView.separated(
      itemCount: 14,
      separatorBuilder: (_, __) => SizedBox(height: TSizes.spaceBetweenItems),
      itemBuilder: (_, __) => RoundedContainer(
        showBorder: true,
        padding: EdgeInsets.all(TSizes.md),
        bgColor: isDark ? TColors.dark : TColors.light,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                /// icon
                Icon(Iconsax.ship),
                SizedBox(width: TSizes.spaceBetweenItems / 2),

                ///  Status and Date
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Processing",
                        style: Theme.of(context).textTheme.bodyLarge!.apply(
                          color: TColors.primary,
                          fontWeightDelta: 1,
                        ),
                      ),
                      SizedBox(height: TSizes.spaceBetweenItems / 10),
                      Text(
                        "01 Mar 2023",
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Iconsax.arrow_right_34, size: TSizes.iconSm),
                ),
              ],
            ),
            SizedBox(height: TSizes.spaceBetweenItems),
            Row(
              children: [
                /// Status
                Icon(Iconsax.tag),
                SizedBox(width: TSizes.spaceBetweenItems / 2),

                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Order",
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      SizedBox(height: TSizes.spaceBetweenItems / 10),
                      Text(
                        "[#FG3242]",
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),

                /// Date
                Icon(Iconsax.calendar),
                SizedBox(width: TSizes.spaceBetweenItems / 2),

                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Shipping Date",
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      SizedBox(height: TSizes.spaceBetweenItems / 10),
                      Text(
                        "01 Mar 2023",
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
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
