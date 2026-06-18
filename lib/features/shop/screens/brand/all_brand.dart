import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/appbar/appbar.dart';
import 'package:flutter_store/shared/widgets/brands/brand_card.dart';
import 'package:flutter_store/shared/widgets/layouts/grid_layout.dart';
import 'package:flutter_store/shared/widgets/texts/section_heading.dart';
import 'package:flutter_store/features/shop/screens/brand/brand_products.dart';
import 'package:flutter_store/core/constants/sizes.dart';

class AllBrandScreen extends StatelessWidget {
  const AllBrandScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppbar(
        showBackArror: true,
        title: Text("Brand", style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(TSizes.defaultSpacing),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// -- Heading
            SectionHeading(text: "Brands"),
            SizedBox(height: TSizes.spaceBetweenItems),

            /// -- Brands
            GridLayout(
              itemCount: 10,
              mainAxisExtent: 80,
              itemBuilder: (_, index) => BrandCard(
                showBorder: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => BrandProducts()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
