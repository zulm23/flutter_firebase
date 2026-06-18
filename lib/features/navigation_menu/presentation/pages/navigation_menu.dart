import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/features/navigation_menu/presentation/state/navigation_menu_state.dart';
import 'package:flutter_store/features/personalization/presentation/settings/setting.dart';
import 'package:flutter_store/features/shop/screens/home/home.dart';
import 'package:flutter_store/features/shop/screens/store/store.dart';
import 'package:flutter_store/features/shop/screens/whislist/whislist.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';


class NavigationMenu extends ConsumerWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(navigationMenuStateProvider);
    final isDark = THelperFuntions.isDarkMode(context);
    final List<Widget> screens = [
      HomeScreen(),
      StoreScreen(),
      WhislistScreen(),
      SettingScreen(),
    ];

    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: NavigationBar(
        height: 80,
        elevation: 0,
        backgroundColor: isDark ? TColors.black : TColors.white,
        indicatorColor: isDark
            ? TColors.white.withAlpha(50)
            : TColors.black.withAlpha(50),
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) {
          ref
              .read(navigationMenuStateProvider.notifier)
              .changeNavigation(value);
        },
        destinations: [
          NavigationDestination(icon: Icon(Iconsax.home), label: "Home"),
          NavigationDestination(icon: Icon(Iconsax.shop), label: "Store"),
          NavigationDestination(icon: Icon(Iconsax.heart), label: "Whislist"),
          NavigationDestination(icon: Icon(Iconsax.user), label: "Profile"),
        ],
      ),
    );
  }
}
