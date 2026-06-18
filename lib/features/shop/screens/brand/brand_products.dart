import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/appbar/appbar.dart';
import 'package:flutter_store/shared/widgets/brands/brand_card.dart';
import 'package:flutter_store/shared/widgets/product/sortable/sortable_product.dart';
import 'package:flutter_store/core/constants/sizes.dart';

class BrandProducts extends StatelessWidget {
  const BrandProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppbar(
        showBackArror: true,
        title: Text(
          "BrandProducts Tas Buah",
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(TSizes.defaultSpacing),
        child: Column(
          children: [
            BrandCard(),
            SizedBox(height: TSizes.spaceBetweenSections),

            SortableProducts(),
          ],
        ),
      ),
    );
  }
}
