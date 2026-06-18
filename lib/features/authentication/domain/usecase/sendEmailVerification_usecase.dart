import 'package:flutter_store/core/errors/failure.dart';
import 'package:flutter_store/features/authentication/domain/repositories/auth_repository.dart';

class SendEmailVerificationUsecase {
  SendEmailVerificationUsecase(this._authRepository);

  final AuthRepository _authRepository;

  Future<void> call() async {
    try {
      await _authRepository.sendEmailVerification();
    } on Failure catch (e) {
      throw e.message;
    }
  }
}
