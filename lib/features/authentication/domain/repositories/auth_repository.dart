import 'package:flutter_store/features/authentication/domain/entities/remember_me_entity.dart';
import 'package:flutter_store/features/authentication/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<void> signIn({
    required String email,
    required String password,
  });
  Future<void> signUp(UserEntity request);
  Future<void> forgotPassword(String email);
  Future<void> sendEmailVerification();
  Future<void> logOut();
  Future<bool> checkEmailVerificationStatus();
  // /// Menyimpan atau mengambil data dari local Storage.
  // ///
  // /// [null] adalah Mengambil data.
  // ///
  // /// [value] adalah Menyimpan data.
  Future<RememberMeEntity> rememberMe(RememberMeEntity? data);

  // Future<bool?> localUserLogin([bool? value = null]);
}
