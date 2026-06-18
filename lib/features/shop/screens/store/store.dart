import 'package:flutter/material.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/shared/widgets/appbar/appbar.dart';
import 'package:flutter_store/shared/widgets/appbar/tabBar.dart';
import 'package:flutter_store/shared/widgets/brands/brand_card.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/search_container.dart';
import 'package:flutter_store/shared/widgets/layouts/grid_layout.dart';
import 'package:flutter_store/shared/widgets/product/cart/cart_menu_icon.dart';
import 'package:flutter_store/shared/widgets/texts/section_heading.dart';
import 'package:flutter_store/features/shop/screens/store/widgets/category_tabs.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:go_router/go_router.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: TAppbar(
          title: Text(
            "Store",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          actions: [CartCounterIcon()],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverAppBar(
              pinned: true,
              floating: true,
              // automaticallyImplyLeading: false,
              backgroundColor: isDark ? TColors.black : TColors.white,
              expandedHeight: 440,

              flexibleSpace: Padding(
                padding: EdgeInsetsGeometry.all(TSizes.defaultSpacing),
                child: ListView(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    // SEARCH BAR
                    SizedBox(height: TSizes.spaceBetweenItems),
                    SearchContainer(
                      text: 'Search products...',
                      showBorder: true,
                      showBackground: false,
                      padding: EdgeInsets.zero,
                    ),
                    SizedBox(height: TSizes.spaceBetweenSections),

                    // FEATURED BRANDS
                    SectionHeading(
                      text: "Featured Brands",
                      onPressed: () {},
                      showActionButton: true,
                    ),
                    SizedBox(height: TSizes.spaceBetweenItems),

                    GridLayout(
                      itemCount: 4,
                      mainAxisExtent: 80,
                      itemBuilder: (_, index) => BrandCard(
                        onTap: () {
                          context.push(RouteName.all_brand);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              bottom: TTabbar(
                tabs: [
                  Tab(text: "Sports"),
                  Tab(text: "Funiture"),
                  Tab(text: "Electronics"),
                  Tab(text: "Clothes"),
                  Tab(text: "Coasmotaics"),
                ],
              ),
            ),
          ],
          body: TabBarView(
            children: [
              CategoryTabs(),
              CategoryTabs(),
              CategoryTabs(),
              CategoryTabs(),
              CategoryTabs(),
            ],
          ),
        ),
      ),
    );
  }
}
