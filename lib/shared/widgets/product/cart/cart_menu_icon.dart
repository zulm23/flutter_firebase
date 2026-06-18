import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class CartCounterIcon extends ConsumerWidget {
  const CartCounterIcon({
    super.key,
    // required this.onPressed,
    this.iconColor = TColors.white,
    this.textNumber = "6",
    this.counterBgColor,
    this.counterTextColor,
  });

  // final void Function() onPressed;
  final Color? iconColor, counterBgColor, counterTextColor;
  final String textNumber;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = THelperFuntions.isDarkMode(context);

    return Stack(
      children: [
        IconButton(
          onPressed: () async {
            context.push(RouteName.cart);
          },
          icon: Icon(Iconsax.shopping_bag, color: iconColor),
        ),
        Positioned(
          right: 0,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: counterBgColor ?? (isDark ? TColors.white : TColors.black),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Center(
              child: Text(
                textNumber,

                style: Theme.of(context).textTheme.labelLarge!.apply(
                  color:
                      counterTextColor ??
                      (isDark ? TColors.black : TColors.white),
                  fontSizeFactor: .7,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
