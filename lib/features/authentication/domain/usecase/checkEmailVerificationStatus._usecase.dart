import 'package:flutter_store/core/errors/failure.dart';
import 'package:flutter_store/features/authentication/domain/repositories/auth_repository.dart';

class CheckEmailVerificationStatusUsecase {
  CheckEmailVerificationStatusUsecase(this._authRepository);
  final AuthRepository _authRepository;

  Future<bool> call() async {
    try {
      return await _authRepository.checkEmailVerificationStatus();
    } on Failure catch (e) {
      throw e.message;
    }
  }
}
