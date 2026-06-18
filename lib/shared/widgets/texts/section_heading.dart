import 'package:flutter/material.dart';

class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.text,
    this.buttonTitle = "view all",
    this.onPressed,
    this.showActionButton = false,
    this.textColor,
  });

  final String text, buttonTitle;
  final Function()? onPressed;
  final Color? textColor;
  final bool showActionButton;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: Theme.of(
            context,
          ).textTheme.headlineSmall!.apply(color: textColor),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (showActionButton)
          TextButton(
            style: ButtonStyle(
              mouseCursor: WidgetStatePropertyAll(SystemMouseCursors.click),
              // overlayColor: WidgetStatePropertyAll(Colors.transparent),
            ),
            onPressed: onPressed,
            child: Text(buttonTitle),
          ),
      ],
    );
  }
}
