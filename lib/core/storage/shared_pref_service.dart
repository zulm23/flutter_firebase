import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  StorageService._();

  static final StorageService _instance = StorageService._();

  factory StorageService() {
    return _instance;
  }

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  /// String
  Future<void> setString(String key, String value) async {
    await _prefs?.setString(key, value);
  }

  String? getString(String key) {
    return _prefs?.getString(key);
  }

  /// Bool
  Future<void> setBool(String key, bool value) async {
    await _prefs?.setBool(key, value);
  }

  bool getBool(String key) {
    return _prefs?.getBool(key) ?? false;
  }

  /// Int
  Future<void> setInt(String key, int value) async {
    await _prefs?.setInt(key, value);
  }

  int getInt(String key) {
    return _prefs?.getInt(key) ?? 0;
  }

  /// Double
  Future<void> setDouble(String key, double value) async {
    await _prefs?.setDouble(key, value);
  }

  double getDouble(String key) {
    return _prefs?.getDouble(key) ?? 0;
  }

  /// List String
  Future<void> setStringList(String key, List<String> value) async {
    await _prefs?.setStringList(key, value);
  }

  List<String> getStringList(String key) {
    return _prefs?.getStringList(key) ?? [];
  }

  /// JSON object
  Future<void> setJson(String key, Map<String, dynamic> value) async {
    await _prefs?.setString(key, jsonEncode(value));
  }

  Map<String, dynamic>? getJson(String key) {
    final json = _prefs?.getString(key);

    if (json == null) {
      return null;
    }

    return jsonDecode(json);
  }

  /// Remove
  Future<void> remove(String key) async {
    await _prefs?.remove(key);
  }

  /// Clear
  Future<void> clear() async {
    await _prefs?.clear();
  }

  /// Contains
  bool contains(String key) {
    return _prefs?.containsKey(key) ?? false;
  }
}
