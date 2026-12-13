import '../../../../core/utils/card_mask.dart';
import '../../../../core/utils/luhn.dart';

/// Что не так с полем карты. Текст подбирает UI по значению.
enum CardFieldError {
  required,

  /// Не 16 цифр или не проходит проверку Луна.
  invalidNumber,

  /// Не «MM/YY» или месяц не 01–12.
  invalidExpiry,

  /// Срок действия уже прошёл.
  expired,
  invalidCvv,
}

/// Проверка полей карты. Принимает текст как есть, с пробелами и слэшем.
/// `null` — поле в порядке.
abstract final class CardValidator {
  static CardFieldError? number(String text) {
    final String digits = digitsOnly(text);
    if (digits.isEmpty) return CardFieldError.required;
    if (digits.length != cardNumberLength || !passesLuhn(digits)) {
      return CardFieldError.invalidNumber;
    }
    return null;
  }

  /// Карта действует до конца указанного месяца включительно:
  /// «12/26» годится весь декабрь 2026 года.
  static CardFieldError? expiry(String text, DateTime now) {
    final String digits = digitsOnly(text);
    if (digits.isEmpty) return CardFieldError.required;
    if (digits.length != 4) return CardFieldError.invalidExpiry;
    final int month = int.parse(digits.substring(0, 2));
    final int year = 2000 + int.parse(digits.substring(2));
    if (month < 1 || month > 12) return CardFieldError.invalidExpiry;
    // Сравниваем «год*12 + месяц»: так не мешают дни и часовые пояса.
    if (year * 12 + month < now.year * 12 + now.month) {
      return CardFieldError.expired;
    }
    return null;
  }

  static CardFieldError? cvv(String text) {
    final String digits = digitsOnly(text);
    if (digits.isEmpty) return CardFieldError.required;
    if (digits.length != cvvLength) return CardFieldError.invalidCvv;
    return null;
  }
}
