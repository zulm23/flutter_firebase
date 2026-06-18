import 'package:flutter/material.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/shared/widgets/appbar/appbar.dart';
import 'package:flutter_store/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:go_router/go_router.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppbar(
        showBackArror: true,
        title: Text("Cart", style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: Padding(
        padding: EdgeInsets.all(TSizes.defaultSpacing),

        /// --- Item in cart
        child: CartItems(showAddRemoveButton: true),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(TSizes.defaultSpacing),

        /// Checkout button
        child: ElevatedButton(
          onPressed: () {
            context.push(RouteName.checkout);
          },
          child: Text("CheckOut Total : Rp. 256"),
        ),
      ),
    );
  }
}
