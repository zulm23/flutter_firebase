import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/rounded_container.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';

class SingleAddress extends StatelessWidget {
  const SingleAddress({super.key, required this.selectedAddress});

  final bool selectedAddress;
  @override
  Widget build(BuildContext context) {
    final isDark = THelperFuntions.isDarkMode(context);
    return Column(
      children: [
        RoundedContainer(
          padding: EdgeInsets.all(TSizes.md),
          margin: EdgeInsets.only(bottom: TSizes.spaceBetweenItems),
          width: double.infinity,
          showBorder: true,
          bgColor: selectedAddress
              ? TColors.primary.withValues(alpha: .5)
              : Colors.transparent,
          borderColor: selectedAddress
              ? Colors.transparent
              : isDark
              ? TColors.darkerGrey
              : TColors.grey,
          child: Stack(
            children: [
              Positioned(
                top: 0,
                right: 5,
                child: Icon(
                  selectedAddress ? Iconsax.tick_circle5 : null,
                  color: selectedAddress
                      ? isDark
                            ? TColors.light
                            : TColors.dark
                      : null,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "John Dow",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: TSizes.sm / 2),
                  Text(
                    "0899234234",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: TSizes.sm / 2),
                  Text(
                    "Jln. panjang dan sangat panjang rt/rw 01/03 no. 24 kab. bekasi jakarta barat kode posr 3422142",
                    softWrap: true,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
