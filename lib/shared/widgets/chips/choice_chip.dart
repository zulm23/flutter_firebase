import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/container/circular_container.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';

class AppChoiceChip extends StatelessWidget {
  const AppChoiceChip({
    super.key,
    required this.text,
    required this.selected,
    this.onSelected,
  });

  final String text;
  final bool selected;
  final Function(bool)? onSelected;

  @override
  Widget build(BuildContext context) {
    final isColor = THelperFuntions.getColor(text) != null;

    return Theme(
      data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
      child: ChoiceChip(
        label: isColor ? SizedBox() : Text(text),
        labelStyle: TextStyle(color: selected ? TColors.white : null),
        selected: selected,
        onSelected: onSelected,
        avatar: isColor
            ? CircularContainer(
                heigth: 50,
                width: 50,
                backgroundColor: THelperFuntions.getColor(text)!,
              )
            : null,
        shape: isColor ? CircleBorder() : null,
        labelPadding: isColor ? EdgeInsets.all(0) : null,
        padding: isColor ? EdgeInsets.all(0) : null,
        backgroundColor: isColor ? THelperFuntions.getColor(text) : null,
        selectedColor: isColor ? THelperFuntions.getColor(text) : null,
      ),
    );
  }
}
