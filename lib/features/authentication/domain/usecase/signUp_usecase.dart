import 'package:flutter_store/core/errors/failure.dart';
import 'package:flutter_store/features/authentication/domain/entities/user_entity.dart';
import 'package:flutter_store/features/authentication/domain/repositories/auth_repository.dart';

class SignUpUsecase {
  SignUpUsecase(this._authRepository);

  final AuthRepository _authRepository;

  Future<void> call(UserEntity user) async {
    try {
      await _authRepository.signUp(user);
    } on Failure catch (e) {
      print("SignUpUsecase ${e.message}");
      throw e.message;
    }
  }
}
