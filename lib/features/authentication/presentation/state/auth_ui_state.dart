import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_ui_state.freezed.dart';

@freezed
abstract class AuthUiState with _$AuthUiState {
  const factory AuthUiState({
    @Default(true) bool obscurePasswordLogin,
    @Default(true) bool obscurePasswordSignUp,
    @Default(false) bool rememberMe,
    @Default(false) bool privacyPoliceSignUp,
    @Default("") String emailLogin,
    @Default("") String passwordLogin,
  }) = _AuthUiState;
}
