import 'package:flutter/material.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class ResetPassaword extends StatelessWidget {
  const ResetPassaword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              context.go(RouteName.login);
            },
            icon: Icon(Iconsax.back_square),
          ),
          SizedBox(width: 5),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpacing),
          child: Column(
            children: [
              //IMAGE
              Image(
                image: AssetImage(TImages.reset_password),
                width: THelperFuntions.screenWidth(context) * 0.6,
              ),
              SizedBox(height: TSizes.spaceBetweenSections),

              // //TITLE AND SUBTITLE
              Text(
                "Password Reset Email Send",
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSizes.spaceBetweenItems),
              Text(
                "Your account security in our priority. We've send you a secure link to safety change your password and keep yuor account preotected",
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSizes.spaceBetweenSections),

              //BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // context.go(AppRoute.screen_success);
                  },
                  child: Text("Done"),
                ),
              ),
              SizedBox(height: TSizes.spaceBetweenItems),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {
                    // context.go(AppRoute.screen_success);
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
