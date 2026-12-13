import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../domain/entities/login_identifier.dart';
import '../../domain/entities/registration_data.dart';
import '../../domain/usecases/register.dart';
import '../../domain/validation/credentials_validator.dart';
import 'register_state.dart';

/// Форма регистрации. Создаётся заново для каждого открытия экрана.
@injectable
class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._register) : super(const RegisterState());

  final Register _register;

  Future<void> submit({
    required String firstName,
    required String lastName,
    required String identifier,
    required String password,
    required String passwordRepeat,
  }) async {
    if (state.isSubmitting) return;

    final IdentifierParseResult parsed = CredentialsValidator.parseIdentifier(
      identifier,
    );
    final errors = <RegisterField, FieldError>{
      RegisterField.firstName: ?CredentialsValidator.validateRequired(
        firstName,
      ),
      RegisterField.lastName: ?CredentialsValidator.validateRequired(lastName),
      RegisterField.identifier: ?parsed.error,
      RegisterField.password: ?CredentialsValidator.validatePassword(password),
      RegisterField.passwordRepeat:
          ?CredentialsValidator.validatePasswordRepeat(
            password,
            passwordRepeat,
          ),
    };
    final LoginIdentifier? id = parsed.identifier;
    if (id == null || errors.isNotEmpty) {
      emit(RegisterState(errors: errors));
      return;
    }

    emit(const RegisterState(isSubmitting: true));
    final result = await _register(
      RegistrationData(
        firstName: firstName,
        lastName: lastName,
        identifier: id,
        password: password,
      ),
    );
    if (isClosed) return;
    switch (result) {
      case Success(:final value):
        emit(RegisterState(user: value));
      case Err(:final failure):
        emit(RegisterState(failure: failure));
    }
  }

  void fieldChanged(RegisterField field) {
    if (state.errors.containsKey(field) || state.failure != null) {
      emit(
        state.copyWith(
          errors: Map.of(state.errors)..remove(field),
          failure: null,
        ),
      );
    }
  }
}
