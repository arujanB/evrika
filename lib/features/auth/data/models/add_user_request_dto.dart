// freezed передаёт аннотацию над factory в сгенерированный класс,
// но анализатор об этом не знает (рецепт из документации freezed).
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_user_request_dto.freezed.dart';
part 'add_user_request_dto.g.dart';

/// Тело `POST /users/add`. Передаём либо [email], либо [phone]:
/// `includeIfNull: false` убирает пустое поле из JSON.
@freezed
abstract class AddUserRequestDto with _$AddUserRequestDto {
  @JsonSerializable(includeIfNull: false)
  const factory AddUserRequestDto({
    required String firstName,
    required String lastName,
    required String password,
    String? email,
    String? phone,
  }) = _AddUserRequestDto;

  factory AddUserRequestDto.fromJson(Map<String, dynamic> json) =>
      _$AddUserRequestDtoFromJson(json);
}
