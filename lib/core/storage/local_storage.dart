import 'package:flutter_store/core/storage/secure_storage_service.dart';
import 'package:flutter_store/core/storage/shared_pref_service.dart';

class LocalStorage {
  final secure = SecureStorageService();
  final shared = StorageService();
}


