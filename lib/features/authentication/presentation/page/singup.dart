import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/shared/widgets/login/login_footer.dart';
import 'package:flutter_store/shared/widgets/login/login_form_divider.dart';
import 'package:flutter_store/features/authentication/presentation/widgets/signup_form.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';

class SingupScreen extends ConsumerWidget {
  const SingupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = THelperFuntions.isDarkMode(context);

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpacing),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TITLE
              Text(
                "Sign Up",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: TSizes.spaceBetweenSections),

              //FORM
              SignupForm(),
              // DIVIDER
              SizedBox(height: TSizes.spaceBetweenSections),
              LoginFormDivider(isDark: isDark,dividerText: "Or Sign Up with",),
              SizedBox(height: TSizes.spaceBetweenSections),
              LoginFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
