import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/layouts/grid_layout.dart';
import 'package:flutter_store/shared/widgets/product/product_cards/product_card_vertical.dart';
import 'package:flutter_store/core/constants/sizes.dart';

class SortableProducts extends StatelessWidget {
  const SortableProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DropdownButtonFormField(
          onChanged: (value) {},
          items: [
            'Name',
            "Heigth Price",
            "Lower Price",
            "Sale",
            "Newest",
            "Popularity",
          ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        ),

        ///product
        SizedBox(height: TSizes.spaceBetweenSections),
        GridLayout(
          itemCount: 14,
          itemBuilder: (_, index) => const ProductCardVertical(),
        ),
      ],
    );
  }
}
