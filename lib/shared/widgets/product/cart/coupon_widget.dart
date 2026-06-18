import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/rounded_container.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';

class CouponCode extends StatelessWidget {
  const CouponCode({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);
    return RoundedContainer(
      showBorder: true,
      bgColor: isDark ? TColors.dark : TColors.white,
      padding: EdgeInsets.only(
        top: TSizes.sm,
        bottom: TSizes.sm,
        right: TSizes.sm,
        left: TSizes.md,
      ),
      child: Row(
        children: [
          Flexible(
            child: TextFormField(
              decoration: InputDecoration(
                labelText: "Have a promo code ?",
                hintText: "Enter here",
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
              ),
            ),
          ),
          SizedBox(
            width: 80,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                foregroundColor: isDark
                    ? TColors.white.withValues(alpha: .8)
                    : TColors.black.withValues(alpha: .5),
                backgroundColor: TColors.grey.withValues(alpha: .2),
                side: BorderSide(color: TColors.grey.withValues(alpha: .1)),
              ),
              onPressed: () {},
              child: Text("Apply"),
            ),
          ),
        ],
      ),
    );
  }
}
