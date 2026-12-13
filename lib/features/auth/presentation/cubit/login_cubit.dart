import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../domain/entities/login_identifier.dart';
import '../../domain/usecases/login.dart';
import '../../domain/validation/credentials_validator.dart';
import 'login_state.dart';

/// Форма входа. Создаётся заново для каждого открытия экрана.
@injectable
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._login) : super(const LoginState());

  final Login _login;

  Future<void> submit({
    required String identifier,
    required String password,
  }) async {
    if (state.isSubmitting) return;

    final IdentifierParseResult parsed = CredentialsValidator.parseIdentifier(
      identifier,
    );
    // При входе длину пароля не проверяем: решает сервер.
    final passwordError = CredentialsValidator.validateRequired(password);
    final LoginIdentifier? id = parsed.identifier;
    if (id == null || passwordError != null) {
      emit(
        LoginState(identifierError: parsed.error, passwordError: passwordError),
      );
      return;
    }

    emit(const LoginState(isSubmitting: true));
    final result = await _login(id, password);
    if (isClosed) return;
    switch (result) {
      case Success(:final value):
        emit(LoginState(user: value));
      case Err(:final failure):
        emit(LoginState(failure: failure));
    }
  }

  /// Пользователь исправляет поле — убираем ошибку под ним.
  void identifierChanged() {
    if (state.identifierError != null || state.failure != null) {
      emit(state.copyWith(identifierError: null, failure: null));
    }
  }

  void passwordChanged() {
    if (state.passwordError != null || state.failure != null) {
      emit(state.copyWith(passwordError: null, failure: null));
    }
  }
}
