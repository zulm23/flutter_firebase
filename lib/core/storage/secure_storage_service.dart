import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  SecureStorageService._();

  static final SecureStorageService _instance = SecureStorageService._();

  factory SecureStorageService() {
    return _instance;
  }

  final FlutterSecureStorage _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  );

  /// Save
  Future<void> write(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  /// Read
  Future<String?> read(String key) async {
    return _storage.read(key: key);
  }

  /// Delete single
  Future<void> delete(String key) async {
    await _storage.delete(key: key);
  }

  /// Delete all
  Future<void> clear() async {
    await _storage.deleteAll();
  }

  /// Check exists
  Future<bool> contains(String key) async {
    final value = await read(key);

    return value != null;
  }
}
