// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SignUpDTO _$SignUpDTOFromJson(Map<String, dynamic> json) => _SignUpDTO(
  username: json['username'] as String,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  password: json['password'] as String,
  email: json['email'] as String,
  phoneNumber: json['phoneNumber'] as String,
  id: json['id'] as String,
  profilePicture: json['profilePicture'] as String,
);

Map<String, dynamic> _$SignUpDTOToJson(_SignUpDTO instance) =>
    <String, dynamic>{
      'username': instance.username,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'password': instance.password,
      'email': instance.email,
      'phoneNumber': instance.phoneNumber,
      'id': instance.id,
      'profilePicture': instance.profilePicture,
    };
