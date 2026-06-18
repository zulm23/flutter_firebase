import 'package:flutter/material.dart';
/*
Contoh penggunaan
Sebelum
Theme.of(context)
    .colorScheme
    .primary
Sesudah
context.colorScheme.primary
*/
extension ContextExtension on BuildContext {
  /// Theme
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;

  /// Screen Size
  Size get screenSize => MediaQuery.sizeOf(this);
  double get width => screenSize.width;
  double get height => screenSize.height;

  /// Responsive
  bool get isMobile => width < 600;
  bool get isTablet => width >= 600 && width < 1024;
  bool get isDesktop => width >= 1024;

  /// Padding SafeArea
  EdgeInsets get viewPadding => MediaQuery.paddingOf(this);

  /// Keyboard
  bool get keyboardVisible => MediaQuery.viewInsetsOf(this).bottom > 0;

  /// Navigation
  void pop<T extends Object?>([T? result]) {
    Navigator.of(this).pop(result);
  }

  // Future<T?> push<T>(Widget page) {
  //   return Navigator.push<T>(this, MaterialPageRoute(builder: (_) => page));
  // }

  /// Snackbar
  void showSnackBar(String message) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  /// Unfocus keyboard
  void unfocus() {
    FocusScope.of(this).unfocus();
  }
}
