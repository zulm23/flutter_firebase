import 'package:flutter/material.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';

class LoginFooter extends StatelessWidget {
  const LoginFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        LoginSocialMediaLogo(imagePath: TImages.googleLogo),
        SizedBox(width: TSizes.spaceBetweenItems),
        LoginSocialMediaLogo(imagePath: TImages.facebookLogo),
        SizedBox(width: TSizes.spaceBetweenItems),
        LoginSocialMediaLogo(imagePath: TImages.twitterLogo),
      ],
    );
  }
}

class LoginSocialMediaLogo extends StatelessWidget {
  const LoginSocialMediaLogo({super.key, required this.imagePath});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: TColors.grey),
        borderRadius: BorderRadius.circular(100),
      ),
      child: IconButton(
        onPressed: () {},
        icon: Image.asset(
          height: TSizes.iconMd,
          width: TSizes.iconMd,
          imagePath,
        ),
      ),
    );
  }
}
