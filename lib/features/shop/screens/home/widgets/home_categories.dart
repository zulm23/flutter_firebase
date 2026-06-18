import 'package:flutter/material.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/shared/widgets/image_text/vertical_image_text.dart';
import 'package:flutter_store/shared/widgets/texts/section_heading.dart';
import 'package:flutter_store/core/constants/image_strings.dart';
import 'package:flutter_store/core/constants/sizes.dart';
import 'package:go_router/go_router.dart';

class HomeCategory extends StatelessWidget {
  const HomeCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        //HEADING
        SectionHeading(text: "Pupular Categories", showActionButton: true),
        SizedBox(height: TSizes.spaceBetweenItems),
        SizedBox(
          height: 80,
          child: ListView.builder(
            itemCount: 8,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return VerticalImageText(
                title: "Shoes",
                image: TImages.icon_school_uniform,
                onTap: () {
                  context.push(RouteName.sub_category);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
