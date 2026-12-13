import '../../../../core/error/failure.dart';
import '../../../../core/l10n/generated/app_localizations.dart';
import '../../domain/validation/card_validator.dart';

/// Текст ошибки поля карты или `null`.
String? cardFieldErrorText(AppLocalizations l10n, CardFieldError? error) =>
    switch (error) {
      null => null,
      CardFieldError.required => l10n.cardErrorRequired,
      CardFieldError.invalidNumber => l10n.cardErrorNumber,
      CardFieldError.invalidExpiry => l10n.cardErrorExpiryFormat,
      CardFieldError.expired => l10n.cardErrorExpired,
      CardFieldError.invalidCvv => l10n.cardErrorCvv,
    };

/// Сеть/сервер при оплате.
String paymentFailureText(AppLocalizations l10n, Failure failure) =>
    switch (failure) {
      NetworkFailure() => l10n.paymentOffline,
      _ => l10n.paymentError,
    };
