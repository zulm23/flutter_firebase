// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthUiState {

 bool get obscurePasswordLogin; bool get obscurePasswordSignUp; bool get rememberMe; bool get privacyPoliceSignUp; String get emailLogin; String get passwordLogin;
/// Create a copy of AuthUiState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthUiStateCopyWith<AuthUiState> get copyWith => _$AuthUiStateCopyWithImpl<AuthUiState>(this as AuthUiState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthUiState&&(identical(other.obscurePasswordLogin, obscurePasswordLogin) || other.obscurePasswordLogin == obscurePasswordLogin)&&(identical(other.obscurePasswordSignUp, obscurePasswordSignUp) || other.obscurePasswordSignUp == obscurePasswordSignUp)&&(identical(other.rememberMe, rememberMe) || other.rememberMe == rememberMe)&&(identical(other.privacyPoliceSignUp, privacyPoliceSignUp) || other.privacyPoliceSignUp == privacyPoliceSignUp)&&(identical(other.emailLogin, emailLogin) || other.emailLogin == emailLogin)&&(identical(other.passwordLogin, passwordLogin) || other.passwordLogin == passwordLogin));
}


@override
int get hashCode => Object.hash(runtimeType,obscurePasswordLogin,obscurePasswordSignUp,rememberMe,privacyPoliceSignUp,emailLogin,passwordLogin);

@override
String toString() {
  return 'AuthUiState(obscurePasswordLogin: $obscurePasswordLogin, obscurePasswordSignUp: $obscurePasswordSignUp, rememberMe: $rememberMe, privacyPoliceSignUp: $privacyPoliceSignUp, emailLogin: $emailLogin, passwordLogin: $passwordLogin)';
}


}

/// @nodoc
abstract mixin class $AuthUiStateCopyWith<$Res>  {
  factory $AuthUiStateCopyWith(AuthUiState value, $Res Function(AuthUiState) _then) = _$AuthUiStateCopyWithImpl;
@useResult
$Res call({
 bool obscurePasswordLogin, bool obscurePasswordSignUp, bool rememberMe, bool privacyPoliceSignUp, String emailLogin, String passwordLogin
});




}
/// @nodoc
class _$AuthUiStateCopyWithImpl<$Res>
    implements $AuthUiStateCopyWith<$Res> {
  _$AuthUiStateCopyWithImpl(this._self, this._then);

  final AuthUiState _self;
  final $Res Function(AuthUiState) _then;

/// Create a copy of AuthUiState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? obscurePasswordLogin = null,Object? obscurePasswordSignUp = null,Object? rememberMe = null,Object? privacyPoliceSignUp = null,Object? emailLogin = null,Object? passwordLogin = null,}) {
  return _then(_self.copyWith(
obscurePasswordLogin: null == obscurePasswordLogin ? _self.obscurePasswordLogin : obscurePasswordLogin // ignore: cast_nullable_to_non_nullable
as bool,obscurePasswordSignUp: null == obscurePasswordSignUp ? _self.obscurePasswordSignUp : obscurePasswordSignUp // ignore: cast_nullable_to_non_nullable
as bool,rememberMe: null == rememberMe ? _self.rememberMe : rememberMe // ignore: cast_nullable_to_non_nullable
as bool,privacyPoliceSignUp: null == privacyPoliceSignUp ? _self.privacyPoliceSignUp : privacyPoliceSignUp // ignore: cast_nullable_to_non_nullable
as bool,emailLogin: null == emailLogin ? _self.emailLogin : emailLogin // ignore: cast_nullable_to_non_nullable
as String,passwordLogin: null == passwordLogin ? _self.passwordLogin : passwordLogin // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthUiState].
extension AuthUiStatePatterns on AuthUiState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthUiState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthUiState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthUiState value)  $default,){
final _that = this;
switch (_that) {
case _AuthUiState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthUiState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthUiState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool obscurePasswordLogin,  bool obscurePasswordSignUp,  bool rememberMe,  bool privacyPoliceSignUp,  String emailLogin,  String passwordLogin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthUiState() when $default != null:
return $default(_that.obscurePasswordLogin,_that.obscurePasswordSignUp,_that.rememberMe,_that.privacyPoliceSignUp,_that.emailLogin,_that.passwordLogin);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool obscurePasswordLogin,  bool obscurePasswordSignUp,  bool rememberMe,  bool privacyPoliceSignUp,  String emailLogin,  String passwordLogin)  $default,) {final _that = this;
switch (_that) {
case _AuthUiState():
return $default(_that.obscurePasswordLogin,_that.obscurePasswordSignUp,_that.rememberMe,_that.privacyPoliceSignUp,_that.emailLogin,_that.passwordLogin);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool obscurePasswordLogin,  bool obscurePasswordSignUp,  bool rememberMe,  bool privacyPoliceSignUp,  String emailLogin,  String passwordLogin)?  $default,) {final _that = this;
switch (_that) {
case _AuthUiState() when $default != null:
return $default(_that.obscurePasswordLogin,_that.obscurePasswordSignUp,_that.rememberMe,_that.privacyPoliceSignUp,_that.emailLogin,_that.passwordLogin);case _:
  return null;

}
}

}

/// @nodoc


class _AuthUiState implements AuthUiState {
  const _AuthUiState({this.obscurePasswordLogin = true, this.obscurePasswordSignUp = true, this.rememberMe = false, this.privacyPoliceSignUp = false, this.emailLogin = "", this.passwordLogin = ""});
  

@override@JsonKey() final  bool obscurePasswordLogin;
@override@JsonKey() final  bool obscurePasswordSignUp;
@override@JsonKey() final  bool rememberMe;
@override@JsonKey() final  bool privacyPoliceSignUp;
@override@JsonKey() final  String emailLogin;
@override@JsonKey() final  String passwordLogin;

/// Create a copy of AuthUiState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthUiStateCopyWith<_AuthUiState> get copyWith => __$AuthUiStateCopyWithImpl<_AuthUiState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthUiState&&(identical(other.obscurePasswordLogin, obscurePasswordLogin) || other.obscurePasswordLogin == obscurePasswordLogin)&&(identical(other.obscurePasswordSignUp, obscurePasswordSignUp) || other.obscurePasswordSignUp == obscurePasswordSignUp)&&(identical(other.rememberMe, rememberMe) || other.rememberMe == rememberMe)&&(identical(other.privacyPoliceSignUp, privacyPoliceSignUp) || other.privacyPoliceSignUp == privacyPoliceSignUp)&&(identical(other.emailLogin, emailLogin) || other.emailLogin == emailLogin)&&(identical(other.passwordLogin, passwordLogin) || other.passwordLogin == passwordLogin));
}


@override
int get hashCode => Object.hash(runtimeType,obscurePasswordLogin,obscurePasswordSignUp,rememberMe,privacyPoliceSignUp,emailLogin,passwordLogin);

@override
String toString() {
  return 'AuthUiState(obscurePasswordLogin: $obscurePasswordLogin, obscurePasswordSignUp: $obscurePasswordSignUp, rememberMe: $rememberMe, privacyPoliceSignUp: $privacyPoliceSignUp, emailLogin: $emailLogin, passwordLogin: $passwordLogin)';
}


}

/// @nodoc
abstract mixin class _$AuthUiStateCopyWith<$Res> implements $AuthUiStateCopyWith<$Res> {
  factory _$AuthUiStateCopyWith(_AuthUiState value, $Res Function(_AuthUiState) _then) = __$AuthUiStateCopyWithImpl;
@override @useResult
$Res call({
 bool obscurePasswordLogin, bool obscurePasswordSignUp, bool rememberMe, bool privacyPoliceSignUp, String emailLogin, String passwordLogin
});




}
/// @nodoc
class __$AuthUiStateCopyWithImpl<$Res>
    implements _$AuthUiStateCopyWith<$Res> {
  __$AuthUiStateCopyWithImpl(this._self, this._then);

  final _AuthUiState _self;
  final $Res Function(_AuthUiState) _then;

/// Create a copy of AuthUiState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? obscurePasswordLogin = null,Object? obscurePasswordSignUp = null,Object? rememberMe = null,Object? privacyPoliceSignUp = null,Object? emailLogin = null,Object? passwordLogin = null,}) {
  return _then(_AuthUiState(
obscurePasswordLogin: null == obscurePasswordLogin ? _self.obscurePasswordLogin : obscurePasswordLogin // ignore: cast_nullable_to_non_nullable
as bool,obscurePasswordSignUp: null == obscurePasswordSignUp ? _self.obscurePasswordSignUp : obscurePasswordSignUp // ignore: cast_nullable_to_non_nullable
as bool,rememberMe: null == rememberMe ? _self.rememberMe : rememberMe // ignore: cast_nullable_to_non_nullable
as bool,privacyPoliceSignUp: null == privacyPoliceSignUp ? _self.privacyPoliceSignUp : privacyPoliceSignUp // ignore: cast_nullable_to_non_nullable
as bool,emailLogin: null == emailLogin ? _self.emailLogin : emailLogin // ignore: cast_nullable_to_non_nullable
as String,passwordLogin: null == passwordLogin ? _self.passwordLogin : passwordLogin // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
