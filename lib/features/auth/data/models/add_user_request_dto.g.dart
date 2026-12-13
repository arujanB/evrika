// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_user_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AddUserRequestDto _$AddUserRequestDtoFromJson(Map<String, dynamic> json) =>
    _AddUserRequestDto(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      password: json['password'] as String,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$AddUserRequestDtoToJson(_AddUserRequestDto instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'password': instance.password,
      'email': ?instance.email,
      'phone': ?instance.phone,
    };
