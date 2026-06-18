import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/shared/widgets/appbar/appbar.dart';
import 'package:flutter_store/shared/widgets/icons/circular_Icon.dart';
import 'package:flutter_store/shared/widgets/layouts/grid_layout.dart';
import 'package:flutter_store/shared/widgets/product/product_cards/product_card_vertical.dart';
import 'package:flutter_store/features/navigation_menu/presentation/state/navigation_menu_state.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class WhislistScreen extends ConsumerWidget {
  const WhislistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: TAppbar(
        title: Text(
          "Whislist",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          CircularIcon(
            icon: Iconsax.add,
            onPressed: () {
              context.go(RouteName.navigation_menu);
              ref
                  .read(navigationMenuStateProvider.notifier)
                  .changeNavigation(0);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpacing),
          child: Column(
            children: [
              GridLayout(
                itemCount: 6,
                itemBuilder: (_, index) => ProductCardVertical(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
