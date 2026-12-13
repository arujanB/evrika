import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/user.dart';
import '../../domain/validation/credentials_validator.dart';

part 'register_state.freezed.dart';

/// Поля формы регистрации — чтобы убирать ошибку под исправленным полем.
enum RegisterField { firstName, lastName, identifier, password, passwordRepeat }

@freezed
abstract class RegisterState with _$RegisterState {
  const factory RegisterState({
    @Default(<RegisterField, FieldError>{})
    Map<RegisterField, FieldError> errors,
    @Default(false) bool isSubmitting,
    Failure? failure,

    /// Не `null` — регистрация и вход удались.
    User? user,
  }) = _RegisterState;
}
