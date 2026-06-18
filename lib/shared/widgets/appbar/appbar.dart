import 'package:flutter/material.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/device/device_utility.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class TAppbar extends StatelessWidget implements PreferredSizeWidget {
  const TAppbar({
    super.key,
    this.title,
    this.actions,
    this.leadingIcon,
    this.leadingPressed,
    this.showBackArror = false,
  });

  final Widget? title;
  final bool showBackArror;
  final IconData? leadingIcon;
  final List<Widget>? actions;
  final Function()? leadingPressed;

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: TSizes.md),
      child: AppBar(
        automaticallyImplyLeading: false,
        title: title,
        actions: actions,
        leading: showBackArror
            ? IconButton(
                mouseCursor: SystemMouseCursors.click,
                icon: const Icon(Iconsax.arrow_left),
                color: isDark ? TColors.white : TColors.black,
                onPressed: () {
                  context.pop();
                },
              )
            : leadingIcon != null
            ? IconButton(onPressed: leadingPressed, icon: Icon(leadingIcon))
            : null,
      ),
    );
  }

  Size get preferredSize => Size.fromHeight(TDeviceUtils.getAppBarHeight());
}
