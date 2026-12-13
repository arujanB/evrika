import '../core/error/failure.dart';
import '../core/l10n/generated/app_localizations.dart';

/// Текст ошибки загрузки данных для `ErrorView` и подписи «Повторить».
String failureMessage(AppLocalizations l10n, Failure failure) =>
    switch (failure) {
      NetworkFailure() => l10n.errorNoNetwork,
      ServerFailure(statusCode: 404) => l10n.errorNotFound,
      _ => l10n.errorGeneric,
    };
