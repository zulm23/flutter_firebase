import 'package:flutter_store/app/injection.dart';
import 'package:flutter_store/features/authentication/domain/entities/remember_me_entity.dart';
import 'package:flutter_store/features/authentication/presentation/state/auth_ui_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_ui_provider.g.dart';

@riverpod
class AuthUiNotifier extends _$AuthUiNotifier {
  @override
  AuthUiState build() {
    return AuthUiState();
  }

  /// Login
  void toggleObsecurePasswordLogin() {
    state = state.copyWith(obscurePasswordLogin: !state.obscurePasswordLogin);
  }

  void toggleRememberMe(bool value) {
    state = state.copyWith(rememberMe: value);
  }

  Future<void> saveRememberMe(
    bool rememberMe,
    String email,
    String password,
  ) async {
    final usecase = Injection().authUsecase;
    await usecase.rememberMe(
      RememberMeEntity(
        remember: rememberMe,
        email: email,
        password: password,
      ),
    );
  }

  Future<void> loadRememberMe() async {
    final usecase = Injection().authUsecase;
    final value = await usecase.rememberMe(null);

    if (!ref.mounted) return;

    state = state.copyWith(
      rememberMe: value.remember,
      emailLogin: value.email,
      passwordLogin: value.password,
    );
  }

  /// Sign UP
  void toggleObsecurePasswordSignUp() {
    state = state.copyWith(obscurePasswordSignUp: !state.obscurePasswordSignUp);
  }

  void togglePrivacyPolice(bool value) {
    state = state.copyWith(privacyPoliceSignUp: value);
  }
}
