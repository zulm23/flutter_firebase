import 'package:flutter/material.dart';
import 'package:flutter_store/core/constants/colors.dart';
import 'package:flutter_store/core/helpers/helper_functions.dart';
import 'package:flutter_store/shared/widgets/popup/loader.dart';

class TFullScreenLoader {
  static void openLoadingDialog(
    BuildContext context,
    String text,
    String animation,
  ) {
    showDialog(
      context: context,
      // the dioalog can't be dismissed by tapping outside it
      barrierDismissible: false,
      builder: (context) {
        return PopScope(
          //disable popping with the back button
          canPop: false,
          child: Container(
            color: THelperFuntions.isDarkMode(context)
                ? TColors.dark
                : TColors.white,
            width: double.infinity,
            height: double.infinity,
            child: Column(
              children: [
                SizedBox(height: 250),
                TAnimationLoaderWidget(text: text, animation: animation),
              ],
            ),
          ),
        );
      },
    );
  }

  /// stop the currently open loading dialog
  static stopLoading(BuildContext context) {
    Navigator.of(context).pop();
  }
}
