import 'package:flutter/material.dart';
import 'package:flutter_store/shared/styles/spacing_style.dart';
import 'package:flutter_store/shared/widgets/login/login_footer.dart';
import 'package:flutter_store/features/authentication/presentation/widgets/login_form.dart';
import 'package:flutter_store/shared/widgets/login/login_form_divider.dart';
import 'package:flutter_store/features/authentication/presentation/widgets/login_header.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWithAppbarHeight,
          child: Column(
            children: [
              // LOGO, TITLE AND SUBTITLE
              LoginHeader(isDark: isDark),

              // FORM
              LoginForm(),

              /// DIVIDER
              LoginFormDivider(isDark: isDark, dividerText: "Or Sign in with"),
              SizedBox(height: TSizes.spaceBetweenSections),

              /// FOOTER
              LoginFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
