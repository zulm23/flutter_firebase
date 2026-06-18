import 'package:flutter/material.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/core/constants/storage_key.dart';
import 'package:flutter_store/core/storage/local_storage.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/primary_header_container.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/search_container.dart';
import 'package:flutter_store/shared/widgets/layouts/grid_layout.dart';
import 'package:flutter_store/shared/widgets/product/product_cards/product_card_vertical.dart';
import 'package:flutter_store/shared/widgets/texts/section_heading.dart';
import 'package:flutter_store/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:flutter_store/features/shop/screens/home/widgets/home_categories.dart';
import 'package:flutter_store/features/shop/screens/home/widgets/home_promo_slider.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // HEADER
            PrimaryHeaderContainer(
              child: Column(
                children: [
                  // APPBAR
                  HomeAppBar(),
                  SizedBox(height: TSizes.spaceBetweenSections),

                  // SEARCHBAR
                  SearchContainer(
                    icon: Iconsax.search_normal,
                    text: "Search in Store",
                  ),
                  SizedBox(height: TSizes.spaceBetweenSections),

                  // CATEGORIES
                  Padding(
                    padding: EdgeInsetsGeometry.only(
                      left: TSizes.defaultSpacing,
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: TSizes.spaceBetweenItems),
                        HomeCategory(),
                        const SizedBox(height: TSizes.spaceBetweenSections),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // BODY
            Padding(
              padding: EdgeInsets.all(TSizes.defaultSpacing),
              child: Column(
                children: [
                  PromoSlider(
                    banners: [
                      TImages.banner1,
                      TImages.banner2,
                      TImages.banner3,
                    ],
                  ),
                  //HEADING
                  SizedBox(height: TSizes.spaceBetweenSections),
                  SectionHeading(
                    text: "Pupular Products",
                    showActionButton: true,
                    onPressed: () {
                      // LocalStorage().secure.clear();
                      LocalStorage().shared.remove(StorageKey.isLogin);
                      context.push(RouteName.login);
                    },
                  ),

                  // POPULAR PRODUCTS
                  SizedBox(height: TSizes.spaceBetweenItems),
                  GridLayout(
                    itemCount: 8,
                    mainAxisExtent: 288,
                    itemBuilder: (context, index) {
                      return ProductCardVertical();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
