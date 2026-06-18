import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @Default(true) bool obscurePassword,
    @Default(false) bool isLoading,
    String? errorMessage,
    @Default(false) bool rememberMe,
    @Default("") String emailLogin,
    @Default("") String passwordLogin,
  }) = _AuthState;
}
