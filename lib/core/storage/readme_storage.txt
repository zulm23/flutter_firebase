Berikut contoh implementasi production-ready untuk:

core/storage/
├── shared_pref_service.dart
└── secure_storage_service.dart

Dengan tujuan:

SharedPreferences → data biasa/non sensitif
FlutterSecureStorage → token, credential, data sensitif

Rekomendasi:

Gunakan SharedPreferences untuk:

✅ theme mode
✅ onboarding status
✅ language
✅ cache ringan

Gunakan SecureStorage untuk:

✅ access token
✅ refresh token
✅ session login
✅ credential sensitif

Tambahkan package
dependencies:
  shared_preferences:
  flutter_secure_storage:

Install:

flutter pub get
1. secure_storage_service.dart

Lokasi:

lib/core/storage/secure_storage_service.dart

Isi:

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  SecureStorageService._();

  static final SecureStorageService
      _instance =
      SecureStorageService._();

  factory SecureStorageService() {
    return _instance;
  }

  final FlutterSecureStorage
      _storage =
      const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences:
          true,
    ),
    iOptions: IOSOptions(
      accessibility:
          KeychainAccessibility
              .first_unlock,
    ),
  );

  /// Save
  Future<void> write(
    String key,
    String value,
  ) async {
    await _storage.write(
      key: key,
      value: value,
    );
  }

  /// Read
  Future<String?> read(
    String key,
  ) async {
    return _storage.read(
      key: key,
    );
  }

  /// Delete single
  Future<void> delete(
    String key,
  ) async {
    await _storage.delete(
      key: key,
    );
  }

  /// Delete all
  Future<void> clear() async {
    await _storage.deleteAll();
  }

  /// Check exists
  Future<bool> contains(
    String key,
  ) async {

    final value =
        await read(key);

    return value != null;
  }
}
Contoh penggunaan
Save token
await secureStorage.write(
  StorageKey.accessToken,
  token,
);
Get token
final token =
    await secureStorage.read(
  StorageKey.accessToken,
);
Logout
await secureStorage.clear();
2. shared_pref_service.dart

Lokasi:

lib/core/storage/shared_pref_service.dart

Isi:

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefService {
  SharedPrefService._();

  static final SharedPrefService
      _instance =
      SharedPrefService._();

  factory SharedPrefService() {
    return _instance;
  }

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??=
        await SharedPreferences
            .getInstance();
  }

  /// String
  Future<void> setString(
    String key,
    String value,
  ) async {
    await _prefs?.setString(
      key,
      value,
    );
  }

  String? getString(
    String key,
  ) {
    return _prefs?.getString(key);
  }

  /// Bool
  Future<void> setBool(
    String key,
    bool value,
  ) async {
    await _prefs?.setBool(
      key,
      value,
    );
  }

  bool getBool(
    String key,
  ) {
    return _prefs?.getBool(key) ??
        false;
  }

  /// Int
  Future<void> setInt(
    String key,
    int value,
  ) async {
    await _prefs?.setInt(
      key,
      value,
    );
  }

  int getInt(
    String key,
  ) {
    return _prefs?.getInt(key) ?? 0;
  }

  /// Double
  Future<void> setDouble(
    String key,
    double value,
  ) async {
    await _prefs?.setDouble(
      key,
      value,
    );
  }

  double getDouble(
    String key,
  ) {
    return _prefs?.getDouble(key) ??
        0;
  }

  /// List String
  Future<void> setStringList(
    String key,
    List<String> value,
  ) async {
    await _prefs?.setStringList(
      key,
      value,
    );
  }

  List<String> getStringList(
    String key,
  ) {
    return _prefs
            ?.getStringList(key) ??
        [];
  }

  /// JSON object
  Future<void> setJson(
    String key,
    Map<String, dynamic> value,
  ) async {
    await _prefs?.setString(
      key,
      jsonEncode(value),
    );
  }

  Map<String, dynamic>?
      getJson(
    String key,
  ) {

    final json =
        _prefs?.getString(key);

    if (json == null) {
      return null;
    }

    return jsonDecode(json);
  }

  /// Remove
  Future<void> remove(
    String key,
  ) async {
    await _prefs?.remove(key);
  }

  /// Clear
  Future<void> clear() async {
    await _prefs?.clear();
  }

  /// Contains
  bool contains(
    String key,
  ) {
    return _prefs?.containsKey(key) ??
        false;
  }
}
Setup di main.dart

Agar SharedPref langsung siap.

Future<void> main() async {
  WidgetsFlutterBinding
      .ensureInitialized();

  await SharedPrefService()
      .init();

  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}
Contoh penggunaan
Save login status
await sharedPref.setBool(
  StorageKey.isLogin,
  true,
);
Get login status
final isLogin =
    sharedPref.getBool(
  StorageKey.isLogin,
);
Save theme
await sharedPref.setString(
  StorageKey.themeMode,
  'dark',
);
Save object JSON
await sharedPref.setJson(
  StorageKey.user,
  user.toJson(),
);
Get object JSON
final userJson =
    sharedPref.getJson(
  StorageKey.user,
);
Struktur final
core/
├── constants/
│   └── storage_key.dart
│
└── storage/
    ├── shared_pref_service.dart
    └── secure_storage_service.dart
Best practice enterprise

Gunakan seperti ini:

Secure Storage
access_token
refresh_token
Shared Preferences
theme_mode
language
onboarding
cached_profile

Jangan simpan token di SharedPreferences karena lebih mudah diakses dibanding secure storage.

Untuk project besar, saya juga biasanya menambahkan:

storage/
├── local_storage_service.dart
├── secure_storage_service.dart
└── cache_storage_service.dart

agar bisa support offline-first dan cache API otomatis.