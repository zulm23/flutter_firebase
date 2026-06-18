import 'package:flutter/material.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/shared/widgets/appbar/appbar.dart';
import 'package:flutter_store/features/personalization/presentation/address/widgets/single_address.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class UserAddressScreen extends StatelessWidget {
  const UserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppbar(
        showBackArror: true,
        title: Text(
          'Addresses',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push(RouteName.add_new_user_address);
        },
        child: Icon(Iconsax.add, color: TColors.white),
        backgroundColor: TColors.primary,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(TSizes.defaultSpacing),
        child: Column(
          children: [
            SingleAddress(selectedAddress: true),
            SingleAddress(selectedAddress: false),
          ],
        ),
      ),
    );
  }
}
