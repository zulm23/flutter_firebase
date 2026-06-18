import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/appbar/appbar.dart';
import 'package:flutter_store/shared/widgets/images/circular_image.dart';
import 'package:flutter_store/shared/widgets/texts/section_heading.dart';
import 'package:flutter_store/features/personalization/presentation/profile/widgets/profile_menu.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:iconsax/iconsax.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppbar(showBackArror: true, title: Text("Profile")),

      /// --- BODY
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpacing),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              children: [
                CircularImage(
                  imagePath: TImages.icon_underwear,
                  height: 80,
                  width: 80,
                ),
                TextButton(
                  child: Text("Change Profile Picture"),
                  onPressed: () {},
                ),

                /// --- DETAILS
                SizedBox(height: TSizes.spaceBetweenItems / 2),
                Divider(),
                SizedBox(height: TSizes.spaceBetweenItems),

                /// Heading Profile Information
                SectionHeading(text: "Profile Information"),
                SizedBox(height: TSizes.spaceBetweenItems),

                ProfileMenu(
                  title: "Name",
                  value: "John Doe",
                  icon: Iconsax.arrow_right_34,
                  onPressed: () {},
                ),
                ProfileMenu(
                  title: "Username",
                  value: "john_doe",
                  icon: Iconsax.arrow_right_34,
                  onPressed: () {},
                ),

                SizedBox(height: TSizes.spaceBetweenItems),
                Divider(),
                SizedBox(height: TSizes.spaceBetweenItems),

                /// Heading personal Information
                SectionHeading(text: "Personal Information"),
                SizedBox(height: TSizes.spaceBetweenItems),

                ProfileMenu(
                  title: "User ID",
                  value: "323424",
                  icon: Iconsax.copy,
                  onPressed: () {},
                ),
                ProfileMenu(
                  title: "Email",
                  value: "john_doe@example.com",
                  onPressed: () {},
                ),
                ProfileMenu(
                  title: "Phone Number",
                  value: "624242424",
                  onPressed: () {},
                ),
                ProfileMenu(
                  title: "Gender",
                  value: "Male",
                  icon: Iconsax.arrow_right_34,
                  onPressed: () {},
                ),
                ProfileMenu(
                  title: "Date of Birth",
                  value: "10 Jan 1990",
                  icon: Iconsax.arrow_right_34,
                  onPressed: () {},
                ),

                Divider(),
                SizedBox(height: TSizes.spaceBetweenItems),

                /// Close Account button
                Center(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      enabledMouseCursor: SystemMouseCursors.click,
                      side: BorderSide(color: Colors.red),
                    ),
                    onPressed: () {},
                    child: Text(
                      "Close Account",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
