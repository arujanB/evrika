import '../../../../core/error/failure.dart';
import '../../../../core/l10n/generated/app_localizations.dart';
import '../../domain/validation/order_draft_validator.dart';

/// Тексты ошибок оформления.
String orderDraftErrorText(AppLocalizations l10n, OrderDraftError error) =>
    switch (error) {
      OrderDraftError.emptyCart => l10n.checkoutEmptyCart,
      OrderDraftError.addressRequired => l10n.checkoutAddressError,
      OrderDraftError.storeRequired => l10n.checkoutStoreError,
      OrderDraftError.cashUnavailable => l10n.checkoutCashUnavailable,
    };

String submitFailureText(AppLocalizations l10n, Failure failure) =>
    switch (failure) {
      NetworkFailure() => l10n.checkoutSubmitOffline,
      _ => l10n.checkoutSubmitError,
    };
