import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/device/device_utility.dart';
import 'package:flutter_store/features/authentication/presentation/providers/onboarding/onboarding_state.dart';

class OnBoardingSkip extends ConsumerWidget {
  const OnBoardingSkip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Positioned(
      top: TDeviceUtils.getScreenHeight(context) * 0.03,
      right: TSizes.sm,
      child: TextButton(
        onPressed: ref.read(onboardingStateProvider.notifier).skipPage,
        child: const Text('Skip'),
      ),
    );
  }
}
