import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';

/// Вошедший пользователь.
@freezed
abstract class User with _$User {
  const factory User({
    required int id,
    required String username,
    required String firstName,
    required String lastName,
    required String email,
    String? imageUrl,
  }) = _User;

  /// Приватный конструктор нужен freezed, чтобы у класса были свои геттеры.
  const User._();

  /// «Имя Фамилия». Если обе части пустые — username.
  String get fullName {
    final String name = '$firstName $lastName'.trim();
    return name.isEmpty ? username : name;
  }
}
