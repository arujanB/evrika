import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/user.dart';
import '../../domain/validation/credentials_validator.dart';

part 'login_state.freezed.dart';

/// Состояние формы входа. Сами тексты полей хранят контроллеры на экране.
@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    FieldError? identifierError,
    FieldError? passwordError,
    @Default(false) bool isSubmitting,

    /// Ошибка сервера или сети после отправки.
    Failure? failure,

    /// Не `null` — вход удался, экран сообщает об этом `AuthCubit`.
    User? user,
  }) = _LoginState;
}
