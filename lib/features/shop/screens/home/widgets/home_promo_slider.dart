import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/circular_container.dart';
import 'package:flutter_store/shared/widgets/images/rounded_image.dart';
import 'package:flutter_store/features/shop/domain/home/home_controller.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/constants/sizes.dart';

class PromoSlider extends ConsumerWidget {
  const PromoSlider({super.key, required this.banners});

  final List<String> banners;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 200,
            aspectRatio: 16 / 9,
            viewportFraction: 0.8,
            initialPage: 0,
            enableInfiniteScroll: true,
            reverse: false,
            autoPlay: true,
            autoPlayInterval: Duration(seconds: 3),
            autoPlayAnimationDuration: Duration(milliseconds: 800),
            autoPlayCurve: Curves.fastOutSlowIn,
            enlargeCenterPage: true,
            enlargeFactor: 0.3,
            onPageChanged: (index, reason) {
              ref
                  .read(homeControllerProvider.notifier)
                  .updatePageIndicator(index);
            },
            scrollDirection: Axis.horizontal,
          ),
          items: banners.map(
            (e) => RoundedImage(
              imageUrl: e,
              height: 250,
              applyImageRadius: true,
            ),
          ).toList(),
        ),
        SizedBox(height: TSizes.spaceBetweenItems),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            for (int i = 0; i < banners.length; i++)
              CircularContainer(
                heigth: 4,
                width: 20,
                backgroundColor: ref.watch(homeControllerProvider) == i
                    ? TColors.success
                    : TColors.white,
              ),
          ],
        ),
      ],
    );
  }
}
