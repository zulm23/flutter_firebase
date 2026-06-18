import 'package:flutter_store/core/constants/storage_key.dart';
import 'package:flutter_store/core/storage/local_storage.dart';
import 'package:flutter_store/features/authentication/data/datasource/auth_datasource.dart';

class AuthLocalDatasourceImp implements AuthLocalDatasource {
  LocalStorage _localStorage;

  AuthLocalDatasourceImp(this._localStorage);

  @override
  Future<bool> getRememberMe() async {
    return await _localStorage.shared.getBool(StorageKey.rememberMe);
  }

  @override
  Future<void> saveRememberMe(bool value) async {
    await _localStorage.shared.setBool(StorageKey.rememberMe, value);
  }

  @override
  Future<bool> getUserLogin() async {
    return await _localStorage.shared.getBool(StorageKey.isLogin);
  }

  @override
  Future<void> saveUserLogin(bool value) async {
    await _localStorage.shared.setBool(StorageKey.isLogin, value);
    ;
  }

  @override
  Future<String> getEmailLogin() async {
    return await _localStorage.secure.read(StorageKey.rememberMeEmail) ?? "";
  }

  @override
  Future<void> saveEmailLogin(String value) async {
    await _localStorage.secure.write(StorageKey.rememberMeEmail, value);
  }

  @override
  Future<String> getPasswordLogin() async {
    return await _localStorage.secure.read(StorageKey.rememberMePassword) ?? "";
  }

  @override
  Future<void> savePasswordLogin(String value) async {
    await _localStorage.secure.write(StorageKey.rememberMePassword, value);
  }

  @override
  Future<bool> getVerifyEmail() async {
    return await _localStorage.shared.getBool(StorageKey.verifyEmail);
  }

  @override
  Future<void> saveVerifyEmail(bool value) async {
  
    await _localStorage.shared.setBool(StorageKey.verifyEmail, value);
  }
}
