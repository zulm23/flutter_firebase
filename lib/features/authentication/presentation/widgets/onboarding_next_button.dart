import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/device/device_utility.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:flutter_store/features/authentication/presentation/providers/onboarding/onboarding_state.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class OnBoardingNextButton extends ConsumerWidget {
  const OnBoardingNextButton({super.key, required this.pageController});

  final PageController pageController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dark = THelperFuntions.isDarkMode(context);
    final currentIndex = ref.watch(onboardingStateProvider);

    return Positioned(
      right: TSizes.defaultSpacing,
      bottom: TDeviceUtils.getBottomNavigationBarHeight(context) + 15,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: const CircleBorder(),
          backgroundColor: dark ? TColors.primary : TColors.dark,
          // padding: const EdgeInsets.all(TSizes.spaceBetweenItems),
        ),
        onPressed: () async {
          if (currentIndex == 2) {
            context.go(RouteName.login);
          } else {
            pageController.nextPage(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          }
        },
        child: Icon(
          Iconsax.arrow_right_3,
          color: dark ? TColors.white : TColors.primary,
        ),
      ),
    );
  }
}
