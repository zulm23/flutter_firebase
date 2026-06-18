import 'package:flutter_store/features/authentication/domain/entities/user_entity.dart';

abstract interface class AuthRemoteDatasource {
  Future<void> signIn({required String email, required String password});
  Future<void> signUp(UserEntity request);
  Future<void> sendEmailVerification();
  Future<void> logOut();
  Future<bool> checkEmailVerificationStatus();
  Future<void> forgotPassword(String email);
}

abstract interface class AuthLocalDatasource {
  Future<void> saveUserLogin(bool value);
  Future<bool> getUserLogin();

  Future<void> saveRememberMe(bool value);
  Future<bool> getRememberMe();

  Future<void> saveVerifyEmail(bool value);
  Future<bool> getVerifyEmail();

  Future<void> saveEmailLogin(String value);
  Future<String> getEmailLogin();

  Future<void> savePasswordLogin(String value);
  Future<String> getPasswordLogin();
}
