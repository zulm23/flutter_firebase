import 'package:flutter_store/features/authentication/domain/repositories/auth_repository.dart';

class ForgotPassWordUsecase {
  final AuthRepository repository;

  ForgotPassWordUsecase(this.repository);

  Future<void> call(String email) async {
 return  await repository.forgotPassword(email);
  }
}
