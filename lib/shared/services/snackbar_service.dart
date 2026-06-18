import 'package:flutter/material.dart';

abstract final class SnackbarService {
  SnackbarService._();

  static void show({required BuildContext context, required String message}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
