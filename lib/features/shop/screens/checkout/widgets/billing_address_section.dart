import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/texts/section_heading.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';

class BillingAddressSection extends StatelessWidget {
  const BillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          text: "Shipping Address",
          showActionButton: true,
          buttonTitle: "change",
        ),
        Text("Bang Zulm Store", style: Theme.of(context).textTheme.bodyLarge),
        SizedBox(height: TSizes.spaceBetweenItems / 2),
        Row(
          children: [
            Icon(Icons.phone, color: TColors.grey, size: 16),
            SizedBox(width: TSizes.spaceBetweenItems),
            Text("0893243254", style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        SizedBox(height: TSizes.spaceBetweenItems / 2),
        Row(
          children: [
            Icon(Icons.location_history, color: TColors.grey, size: 16),
            SizedBox(width: TSizes.spaceBetweenItems),
            Expanded(
              child: Text(
                "Jalan sangat panjang dari indonesia ke mekah rt/rw 09/21 no. 23 kab. bekasi jawa barat",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
