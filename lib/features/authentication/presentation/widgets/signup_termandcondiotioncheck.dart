import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:flutter_store/features/authentication/presentation/providers/auth/auth_ui_provider.dart';

class SignupTermandConditionCheck extends ConsumerWidget {
  const SignupTermandConditionCheck({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool isDark = THelperFuntions.isDarkMode(context);
    final privacyPolicyChecked = ref.watch(
      authUiProvider.select((state) => state.privacyPoliceSignUp),
    );

    return Row(
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: privacyPolicyChecked,
            onChanged: (value) {
              ref
                  .read(authUiProvider.notifier)
                  .togglePrivacyPolice(value ?? false);
            },
          ),
        ),
        SizedBox(width: TSizes.spaceBetweenItems),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: ' I agree to ',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              TextSpan(
                text: 'Privacy police',
                style: Theme.of(context).textTheme.bodyMedium!.apply(
                  color: isDark ? TColors.white : TColors.primary,
                  decoration: TextDecoration.underline,
                  decorationColor: isDark ? TColors.white : TColors.primary,
                ),
              ),
              TextSpan(
                text: ' and ',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              TextSpan(
                text: 'Term of Use',
                style: Theme.of(context).textTheme.bodyMedium!.apply(
                  color: isDark ? TColors.white : TColors.primary,
                  decoration: TextDecoration.underline,
                  decorationColor: isDark ? TColors.white : TColors.primary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
