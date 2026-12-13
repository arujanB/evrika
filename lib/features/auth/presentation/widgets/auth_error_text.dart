import '../../../../core/error/failure.dart';
import '../../../../core/l10n/generated/app_localizations.dart';
import '../../domain/validation/credentials_validator.dart';

/// Текст под полем формы по коду ошибки из domain. `null` — ошибки нет.
String? fieldErrorText(AppLocalizations l10n, FieldError? error) {
  return switch (error) {
    null => null,
    FieldError.empty => l10n.authErrorRequired,
    FieldError.invalidFormat => l10n.authErrorIdentifierFormat,
    FieldError.tooShort => l10n.authErrorPasswordShort(
      CredentialsValidator.minPasswordLength,
    ),
    FieldError.mismatch => l10n.authErrorPasswordMismatch,
  };
}

/// Текст ошибки входа/регистрации. `switch` по sealed [Failure]
/// заставит дописать сюда новый вариант, если он появится.
String authFailureText(AppLocalizations l10n, Failure failure) {
  return switch (failure) {
    InvalidCredentialsFailure() => l10n.authErrorInvalidCredentials,
    NetworkFailure() => l10n.authErrorNoNetwork,
    UnauthorizedFailure() ||
    ServerFailure() ||
    CacheFailure() => l10n.errorGeneric,
  };
}
