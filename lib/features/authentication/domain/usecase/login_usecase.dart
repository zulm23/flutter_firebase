import 'package:flutter_store/core/errors/failure.dart';
import 'package:flutter_store/features/authentication/domain/repositories/auth_repository.dart';

class SignInUsecase {
  SignInUsecase(this._authRepository);

  final AuthRepository _authRepository;

  Future<void> call({required String email, required String password}) async {
    // throw Exception("grandwis");
    try {
      await _authRepository.signIn(email: email, password: password);
    } on Failure catch (e) {
      throw e.message;
    }
  }
}
