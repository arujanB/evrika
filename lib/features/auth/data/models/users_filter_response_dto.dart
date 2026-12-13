import 'package:freezed_annotation/freezed_annotation.dart';

import 'user_dto.dart';

part 'users_filter_response_dto.freezed.dart';
part 'users_filter_response_dto.g.dart';

/// Ответ `GET /users/filter`: `{"users": [...], "total": 1, ...}`.
@freezed
abstract class UsersFilterResponseDto with _$UsersFilterResponseDto {
  const factory UsersFilterResponseDto({
    @Default(<UserDto>[]) List<UserDto> users,
  }) = _UsersFilterResponseDto;

  factory UsersFilterResponseDto.fromJson(Map<String, dynamic> json) =>
      _$UsersFilterResponseDtoFromJson(json);
}
