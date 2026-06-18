// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signup_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SignUpDTO {

 String get username; String get firstName; String get lastName; String get password; String get email; String get phoneNumber; String get id; String get profilePicture;
/// Create a copy of SignUpDTO
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpDTOCopyWith<SignUpDTO> get copyWith => _$SignUpDTOCopyWithImpl<SignUpDTO>(this as SignUpDTO, _$identity);

  /// Serializes this SignUpDTO to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpDTO&&(identical(other.username, username) || other.username == username)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.password, password) || other.password == password)&&(identical(other.email, email) || other.email == email)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.id, id) || other.id == id)&&(identical(other.profilePicture, profilePicture) || other.profilePicture == profilePicture));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,username,firstName,lastName,password,email,phoneNumber,id,profilePicture);

@override
String toString() {
  return 'SignUpDTO(username: $username, firstName: $firstName, lastName: $lastName, password: $password, email: $email, phoneNumber: $phoneNumber, id: $id, profilePicture: $profilePicture)';
}


}

/// @nodoc
abstract mixin class $SignUpDTOCopyWith<$Res>  {
  factory $SignUpDTOCopyWith(SignUpDTO value, $Res Function(SignUpDTO) _then) = _$SignUpDTOCopyWithImpl;
@useResult
$Res call({
 String username, String firstName, String lastName, String password, String email, String phoneNumber, String id, String profilePicture
});




}
/// @nodoc
class _$SignUpDTOCopyWithImpl<$Res>
    implements $SignUpDTOCopyWith<$Res> {
  _$SignUpDTOCopyWithImpl(this._self, this._then);

  final SignUpDTO _self;
  final $Res Function(SignUpDTO) _then;

/// Create a copy of SignUpDTO
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? username = null,Object? firstName = null,Object? lastName = null,Object? password = null,Object? email = null,Object? phoneNumber = null,Object? id = null,Object? profilePicture = null,}) {
  return _then(_self.copyWith(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,profilePicture: null == profilePicture ? _self.profilePicture : profilePicture // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SignUpDTO].
extension SignUpDTOPatterns on SignUpDTO {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignUpDTO value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignUpDTO() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignUpDTO value)  $default,){
final _that = this;
switch (_that) {
case _SignUpDTO():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignUpDTO value)?  $default,){
final _that = this;
switch (_that) {
case _SignUpDTO() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String username,  String firstName,  String lastName,  String password,  String email,  String phoneNumber,  String id,  String profilePicture)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignUpDTO() when $default != null:
return $default(_that.username,_that.firstName,_that.lastName,_that.password,_that.email,_that.phoneNumber,_that.id,_that.profilePicture);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String username,  String firstName,  String lastName,  String password,  String email,  String phoneNumber,  String id,  String profilePicture)  $default,) {final _that = this;
switch (_that) {
case _SignUpDTO():
return $default(_that.username,_that.firstName,_that.lastName,_that.password,_that.email,_that.phoneNumber,_that.id,_that.profilePicture);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String username,  String firstName,  String lastName,  String password,  String email,  String phoneNumber,  String id,  String profilePicture)?  $default,) {final _that = this;
switch (_that) {
case _SignUpDTO() when $default != null:
return $default(_that.username,_that.firstName,_that.lastName,_that.password,_that.email,_that.phoneNumber,_that.id,_that.profilePicture);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SignUpDTO implements SignUpDTO {
  const _SignUpDTO({required this.username, required this.firstName, required this.lastName, required this.password, required this.email, required this.phoneNumber, required this.id, required this.profilePicture});
  factory _SignUpDTO.fromJson(Map<String, dynamic> json) => _$SignUpDTOFromJson(json);

@override final  String username;
@override final  String firstName;
@override final  String lastName;
@override final  String password;
@override final  String email;
@override final  String phoneNumber;
@override final  String id;
@override final  String profilePicture;

/// Create a copy of SignUpDTO
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignUpDTOCopyWith<_SignUpDTO> get copyWith => __$SignUpDTOCopyWithImpl<_SignUpDTO>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignUpDTOToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignUpDTO&&(identical(other.username, username) || other.username == username)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.password, password) || other.password == password)&&(identical(other.email, email) || other.email == email)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.id, id) || other.id == id)&&(identical(other.profilePicture, profilePicture) || other.profilePicture == profilePicture));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,username,firstName,lastName,password,email,phoneNumber,id,profilePicture);

@override
String toString() {
  return 'SignUpDTO(username: $username, firstName: $firstName, lastName: $lastName, password: $password, email: $email, phoneNumber: $phoneNumber, id: $id, profilePicture: $profilePicture)';
}


}

/// @nodoc
abstract mixin class _$SignUpDTOCopyWith<$Res> implements $SignUpDTOCopyWith<$Res> {
  factory _$SignUpDTOCopyWith(_SignUpDTO value, $Res Function(_SignUpDTO) _then) = __$SignUpDTOCopyWithImpl;
@override @useResult
$Res call({
 String username, String firstName, String lastName, String password, String email, String phoneNumber, String id, String profilePicture
});




}
/// @nodoc
class __$SignUpDTOCopyWithImpl<$Res>
    implements _$SignUpDTOCopyWith<$Res> {
  __$SignUpDTOCopyWithImpl(this._self, this._then);

  final _SignUpDTO _self;
  final $Res Function(_SignUpDTO) _then;

/// Create a copy of SignUpDTO
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? username = null,Object? firstName = null,Object? lastName = null,Object? password = null,Object? email = null,Object? phoneNumber = null,Object? id = null,Object? profilePicture = null,}) {
  return _then(_SignUpDTO(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,profilePicture: null == profilePicture ? _self.profilePicture : profilePicture // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
