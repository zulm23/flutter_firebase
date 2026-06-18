import 'package:flutter/material.dart';
import 'package:flutter_store/core/constants/storage_key.dart';
import 'package:flutter_store/core/storage/shared_pref_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_provider.g.dart';

/*
Pemakaian di app.dart
class App
    extends ConsumerWidget {

  const App({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {

    final themeMode =
        ref.watch(
      themeNotifierProvider,
    );

    return MaterialApp.router(
      theme:
          AppTheme.lightTheme,

      darkTheme:
          AppTheme.darkTheme,

      themeMode:
          themeMode,
    );
  }
}
Ganti theme
ref
    .read(
  themeNotifierProvider
      .notifier,
)
    .changeTheme(
  ThemeMode.dark,
);
*/

@riverpod
class ThemeNotifier extends _$ThemeNotifier {
  late final StorageService _prefs;

  @override
  ThemeMode build() {
    _prefs = StorageService();

    final theme = _prefs.getString(StorageKey.themeMode);

    return switch (theme) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.system,
    };
  }

  Future<void> changeTheme(ThemeMode mode) async {
    state = mode;

    await _prefs.setString(StorageKey.themeMode, mode.name);
  }

  // bool get isDark => state == ThemeMode.dark;
}
