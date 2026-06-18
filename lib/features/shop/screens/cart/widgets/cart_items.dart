import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/product/cart/add_remove_button.dart';
import 'package:flutter_store/shared/widgets/product/cart/cart_item.dart';
import 'package:flutter_store/shared/widgets/texts/product_price_text.dart';
import 'package:flutter_store/core/constants/sizes.dart';

class CartItems extends StatelessWidget {
  const CartItems({super.key, this.showAddRemoveButton = false});

  final bool showAddRemoveButton;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 2,
      shrinkWrap: true,
      separatorBuilder: (_, __) =>
          SizedBox(height: TSizes.spaceBetweenSections),
      itemBuilder: (_, index) {
        return Column(
          children: [
            /// --- Cart Item
            CartItem(),
            if (showAddRemoveButton) SizedBox(height: TSizes.spaceBetweenItems),

            /// --- Add remove button row wit total price
            if (showAddRemoveButton)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      /// extra space
                      SizedBox(width: 70),

                      /// Add remove button
                      ProductQuantityWithAddRemoveButton(),
                    ],
                  ),

                  /// Product total price
                  ProductPriceText(price: "256"),
                ],
              ),
          ],
        );
      },
    );
  }
}
