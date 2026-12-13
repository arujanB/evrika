import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

/// Пользователь DummyJSON (`/auth/me`, `/users/filter`).
///
/// Берём только нужные поля. У строк есть значения по умолчанию:
/// `/users/filter` с `select=id,username` возвращает только id и username.
/// Этот же DTO хранится в кэше hive как JSON.
@freezed
abstract class UserDto with _$UserDto {
  const factory UserDto({
    required int id,
    @Default('') String username,
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String email,
    String? image,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);
}
