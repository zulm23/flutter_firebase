import 'package:flutter/material.dart';
import 'package:flutter_store/core/constants/sizes.dart';

class BillingPaymentSection extends StatelessWidget {
  const BillingPaymentSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ///subtotal
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Subtotal :", style: Theme.of(context).textTheme.bodyMedium),
            Text("Rp. 259", style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),

        ///shipping fee
        SizedBox(height: TSizes.spaceBetweenItems / 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Shipping Fee :",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text("Rp. 50", style: Theme.of(context).textTheme.labelLarge),
          ],
        ),

        ///tax fee
        SizedBox(height: TSizes.spaceBetweenItems / 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Tax Fee :", style: Theme.of(context).textTheme.bodyMedium),
            Text("Rp. 0", style: Theme.of(context).textTheme.labelLarge),
          ],
        ),
        //Order Total
        SizedBox(height: TSizes.spaceBetweenItems),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Order Total :",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text("Rp. 209", style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ],
    );
  }
}
