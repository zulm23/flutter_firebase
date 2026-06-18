import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/features/authentication/presentation/providers/auth/auth_provider.dart';
import 'package:flutter_store/shared/widgets/appbar/appbar.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/primary_header_container.dart';
import 'package:flutter_store/shared/widgets/list_tiles/setting_menu_tile.dart';
import 'package:flutter_store/shared/widgets/list_tiles/user_profile_tile.dart';
import 'package:flutter_store/shared/widgets/texts/section_heading.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class SettingScreen extends ConsumerWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// --- HEADER
            PrimaryHeaderContainer(
              child: Column(
                children: [
                  /// --- APPBAR
                  TAppbar(
                    title: Text(
                      'Account',
                      style: Theme.of(
                        context,
                      ).textTheme.headlineMedium!.apply(color: TColors.white),
                    ),
                  ),

                  /// --- USER PROFILE CARD
                  UserProfileTile(
                    onTap: () {
                      print("UserProfileTile");
                      context.push(RouteName.profile);
                    },
                  ),
                  const SizedBox(height: TSizes.spaceBetweenSections * 2),
                ],
              ),
            ),

            /// --- BODY,
            Padding(
              padding: EdgeInsetsGeometry.all(TSizes.spaceBetweenSections),
              child: Column(
                children: [
                  /// ACCOUNT SETTINGS
                  SectionHeading(text: "Account Settings"),
                  const SizedBox(height: TSizes.spaceBetweenSections),
                  // --- SETTING MENU
                  SettingMenuTile(
                    title: "My Address",
                    subtitle: "Set shopping delivery address",
                    icon: Iconsax.safe_home,
                    onTap: () {
                      context.push(RouteName.user_address);
                    },
                  ),
                  SettingMenuTile(
                    title: "My Cart",
                    subtitle: "Add, remove products and more to checkout",
                    icon: Iconsax.shopping_cart,
                    onTap: () {},
                  ),
                  SettingMenuTile(
                    title: "My Orders",
                    subtitle: "View your order history",
                    icon: Iconsax.bag_tick,
                    onTap: () {
                      context.push(RouteName.order);
                    },
                  ),
                  SettingMenuTile(
                    title: "Bank Accounts",
                    subtitle: "Manage your linked bank accounts",
                    icon: Iconsax.bank,
                    onTap: () {},
                  ),
                  SettingMenuTile(
                    title: "My Coupons",
                    subtitle: "List of Available and Used Coupons",
                    icon: Iconsax.discount_shape,
                    onTap: () {},
                  ),
                  SettingMenuTile(
                    title: "Notifications",
                    subtitle: "Manage your notification preferences",
                    icon: Iconsax.notification,
                    onTap: () {},
                  ),
                  SettingMenuTile(
                    title: "Account Privacy",
                    subtitle: "Manage your account privacy settings",
                    icon: Iconsax.security_card,
                    onTap: () {},
                  ),

                  /// APP SETTINGS
                  const SizedBox(height: TSizes.spaceBetweenSections),
                  SectionHeading(text: "APP Settings"),
                  const SizedBox(height: TSizes.spaceBetweenItems),
                  SettingMenuTile(
                    title: "Load Data",
                    subtitle: "Upload data to your cloud storage",
                    icon: Iconsax.document_upload,
                    onTap: () {},
                  ),
                  SettingMenuTile(
                    title: "Geolocation",
                    subtitle: "Manage your geolocation settings",
                    icon: Iconsax.location,
                    trailing: Switch(value: false, onChanged: (value) {}),
                  ),
                  SettingMenuTile(
                    title: "Safe Mode",
                    subtitle: "Enable safe mode for enhanced security",
                    icon: Iconsax.security_user,
                    trailing: Switch(value: false, onChanged: (value) {}),
                  ),
                  SettingMenuTile(
                    title: "HD Image Quality",
                    subtitle: "Adjust the quality of images displayed",
                    icon: Iconsax.image,
                    trailing: Switch(value: true, onChanged: (value) {}),
                  ),

                  /// --LOG OUT BUTTON
                  const SizedBox(height: TSizes.spaceBetweenSections),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () async {
                        await ref.read(authProvider.notifier).logOut();
                        context.go(RouteName.login);
                      },
                      child: Text("Log Out"),
                    ),
                  ),
                  const SizedBox(height: TSizes.spaceBetweenSections * 2.3),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
