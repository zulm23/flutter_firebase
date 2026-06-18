import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/appbar/appbar.dart';
import 'package:flutter_store/shared/widgets/product/cart/cart_menu_icon.dart';
import 'package:flutter_store/core/constants/colors.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return TAppbar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Good day for shopping',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall!.apply(color: TColors.grey),
          ),
          Text(
            'Bang Zulm Dev',
            style: Theme.of(
              context,
            ).textTheme.labelSmall!.apply(color: TColors.white),
          ),
        ],
      ),
      actions: [CartCounterIcon()],
    );
  }
}
