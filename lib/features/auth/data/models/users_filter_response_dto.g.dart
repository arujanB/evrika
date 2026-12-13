// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users_filter_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UsersFilterResponseDto _$UsersFilterResponseDtoFromJson(
  Map<String, dynamic> json,
) => _UsersFilterResponseDto(
  users:
      (json['users'] as List<dynamic>?)
          ?.map((e) => UserDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <UserDto>[],
);

Map<String, dynamic> _$UsersFilterResponseDtoToJson(
  _UsersFilterResponseDto instance,
) => <String, dynamic>{'users': instance.users};
