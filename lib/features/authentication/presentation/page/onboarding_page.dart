import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/features/authentication/presentation/providers/onboarding/onboarding_state.dart';
import 'package:flutter_store/features/authentication/presentation/widgets/onboarding_dot_navigation.dart';
import 'package:flutter_store/features/authentication/presentation/widgets/onboarding_next_button.dart';
import 'package:flutter_store/features/authentication/presentation/widgets/onboarding_skip.dart';
import 'package:flutter_store/features/authentication/presentation/widgets/onboarding_page.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/text_strings.dart';

class OnBoardingScreen extends ConsumerStatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  ConsumerState<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends ConsumerState<OnBoardingScreen> {
  late final PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(onboardingStateProvider, (prev, next) {
      pageController.jumpToPage(next);
    });

    return Scaffold(
      body: Stack(
        children: [
          // horizontal scrollable page view
          PageView(
            controller: pageController,
            onPageChanged: ref
                .read(onboardingStateProvider.notifier)
                .updatePageIndicator,
            children: [
              OnBoardingPage(
                image: TImages.onBoarding1,
                title: TTexts.onBoardingTitle1,
                subTitle: TTexts.onBoardingSubTitle1,
              ),
              OnBoardingPage(
                image: TImages.onBoarding2,
                title: TTexts.onBoardingTitle2,
                subTitle: TTexts.onBoardingSubTitle2,
              ),
              OnBoardingPage(
                image: TImages.onBoarding3,
                title: TTexts.onBoardingTitle3,
                subTitle: TTexts.onBoardingSubTitle3,
              ),
            ],
          ),

          // skip button
          OnBoardingSkip(),

          // dot navigation smoothpageindicator
          OnBoardingDotNavigation(pageController: pageController),

          // circular button
          OnBoardingNextButton(pageController: pageController),
        ],
      ),
    );
  }
}
