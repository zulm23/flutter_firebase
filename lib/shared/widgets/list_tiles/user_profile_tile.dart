import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/images/circular_image.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:iconsax/iconsax.dart';

class UserProfileTile extends StatelessWidget {
  const UserProfileTile({super.key, required this.onTap});

  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      // onTap: onTap,
      leading: CircularImage(
        width: 50,
        height: 50,
        padding: 0,
        fit: BoxFit.fill,
        imagePath: TImages.icon_underwear,
      ),
      title: Text(
        "John Doe",
        style: Theme.of(
          context,
        ).textTheme.headlineSmall!.apply(color: TColors.white),
      ),
      subtitle: Text(
        "john.doe@example.com",
        style: Theme.of(
          context,
        ).textTheme.bodyMedium!.apply(color: TColors.white),
      ),
      trailing: IconButton(
        mouseCursor: SystemMouseCursors.click,
        onPressed: onTap,
        icon: Icon(Iconsax.edit, color: TColors.white),
      ),
    );
  }
}
