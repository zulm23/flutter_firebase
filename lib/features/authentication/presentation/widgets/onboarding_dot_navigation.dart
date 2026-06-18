import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/device/device_utility.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:flutter_store/features/authentication/presentation/providers/onboarding/onboarding_state.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingDotNavigation extends ConsumerWidget {
 const OnBoardingDotNavigation({super.key, required this.pageController});

 final PageController pageController;
 
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dark = THelperFuntions.isDarkMode(context);

    return Positioned(
      bottom: TDeviceUtils.getBottomNavigationBarHeight(context) + 25,
      left: TSizes.defaultSpacing,
      child: SmoothPageIndicator(
        controller: pageController,
        onDotClicked:
          ref
              .read(onboardingStateProvider.notifier)
              .dotNavigationClicked,
        count: 3,
        effect: ExpandingDotsEffect(
          activeDotColor: dark ? TColors.light : TColors.dark,
          dotHeight: 6,
        ),
      ),
    );
  }
}
