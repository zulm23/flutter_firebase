import 'package:flutter/material.dart';
import 'package:flutter_store/shared/styles/spacing_style.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:go_router/go_router.dart';

class SuccessScreenData {
  SuccessScreenData({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.screenPath,
    // this.onPressed,
  });
  final String image, title, subtitle, screenPath;
  // final void Function()? onPressed;
}

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key, required this.data});

  final SuccessScreenData data;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWithAppbarHeight * 2,
          child: Column(
            children: [
              //IMAGE
              Image(
                image: AssetImage(data.image),
                width: THelperFuntions.screenWidth(context) * 0.6,
              ),
              SizedBox(height: TSizes.spaceBetweenSections),

              //TITLE AND SUBTITLE
              Text(
                // ,
                data.title,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSizes.spaceBetweenItems),

              Text(
                // ,
                data.subtitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSizes.spaceBetweenSections),

              //BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    context.go(data.screenPath);
                  },
                  child: Text("Continue"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
