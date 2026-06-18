import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/features/authentication/presentation/providers/auth/auth_provider.dart';
import 'package:flutter_store/shared/widgets/snackbar/alert_info.dart';
import 'package:flutter_store/shared/widgets/success_screen/success_screen.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class VerifyEmailScreen extends ConsumerWidget {
  const VerifyEmailScreen({super.key, this.email});

  final String? email;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authController = ref.read(authProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              context.push(RouteName.singup);
            },
            icon: Icon(Iconsax.signpost),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpacing),
          child: Column(
            children: [
              //IMAGE
              Image(
                image: AssetImage(TImages.verify_email),
                width: THelperFuntions.screenWidth(context) * 0.6,
              ),
              SizedBox(height: TSizes.spaceBetweenSections),

              //TITLE AND SUBTITLE
              Text(
                "Verify your email address",
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSizes.spaceBetweenItems),
              Text(
                "your email : ${email ?? "error@zulmdev.com"}",
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSizes.spaceBetweenItems),
              Text(
                "Congratulation your account awaits verify your email to start shopping and experience a world of unrivaled deals and personalized offers",
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSizes.spaceBetweenSections),

              //BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    final result = await authController
                        .checkEmailVerificationStatus();
                    print(result);

                    if (result) {
                      print("masuk ; ${result}");

                      context.go(
                        RouteName.screen_success,
                        extra: SuccessScreenData(
                          image: TImages.succes_winner,
                          title: "Your account successfully created!",
                          subtitle:
                              "Welcome to your ultimate shopping destination your account is created. Unleas the joy of seamleas online shopping",
                          screenPath: RouteName.login,
                        ),
                      );
                    } else {
                      TAlertInfo.show(
                        context,
                        "Your email is not verified yet,\nplease verify your email first",
                        StatusAlertInfo.error,
                      );
                    }
                  },
                  child: Text("Continue"),
                ),
              ),
              SizedBox(height: TSizes.spaceBetweenItems),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {
                    authController.sendEmailVerification();
                    TAlertInfo.show(
                      context,
                      "email be send",
                      StatusAlertInfo.success,
                    );
                  },
                  child: Text("Resend Email"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
