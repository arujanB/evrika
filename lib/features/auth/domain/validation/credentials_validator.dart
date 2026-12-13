import '../entities/login_identifier.dart';

/// Код ошибки поля формы. Текст по коду подбирает UI через ARB,
/// поэтому domain не знает ни про язык, ни про Flutter.
enum FieldError { empty, invalidFormat, tooShort, mismatch }

/// Результат разбора поля «Email или телефон»: либо [identifier], либо [error].
typedef IdentifierParseResult = ({
  LoginIdentifier? identifier,
  FieldError? error,
});

/// Проверка полей входа и регистрации. Чистые функции без состояния.
abstract final class CredentialsValidator {
  static const int minPasswordLength = 6;

  /// Цифр в телефоне: код страны (1–3) + 10 цифр номера.
  static const int _minPhoneDigits = 11;
  static const int _maxPhoneDigits = 13;
  static const int _nationalDigits = 10;

  static final RegExp _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  /// `+`, затем цифры, пробелы, дефисы и скобки.
  static final RegExp _phoneChars = RegExp(r'^\+[\d\s\-()]+$');
  static final RegExp _nonDigit = RegExp(r'\D');

  /// Разбирает ввод и приводит его к виду, в каком его хранит DummyJSON:
  /// - email: без пробелов по краям и в нижнем регистре;
  /// - телефон: `+КОД XXX-XXX-XXXX`, например
  ///   `+7 (701) 123 45 67` → `+7 701-123-4567`.
  ///
  /// Нормализация обязательна: `/users/filter` ищет точное совпадение.
  static IdentifierParseResult parseIdentifier(String raw) {
    final String input = raw.trim();
    if (input.isEmpty) {
      return (identifier: null, error: FieldError.empty);
    }
    if (input.contains('@')) {
      if (!_email.hasMatch(input)) {
        return (identifier: null, error: FieldError.invalidFormat);
      }
      return (
        identifier: LoginIdentifier.email(input.toLowerCase()),
        error: null,
      );
    }
    final String? phone = _normalizePhone(input);
    if (phone == null) {
      return (identifier: null, error: FieldError.invalidFormat);
    }
    return (identifier: LoginIdentifier.phone(phone), error: null);
  }

  /// `null`, если это не телефон в международном формате.
  static String? _normalizePhone(String input) {
    if (!_phoneChars.hasMatch(input)) {
      return null;
    }
    final String digits = input.replaceAll(_nonDigit, '');
    if (digits.length < _minPhoneDigits || digits.length > _maxPhoneDigits) {
      return null;
    }
    final int split = digits.length - _nationalDigits;
    final String code = digits.substring(0, split);
    final String n = digits.substring(split);
    return '+$code ${n.substring(0, 3)}-${n.substring(3, 6)}-${n.substring(6)}';
  }

  static FieldError? validatePassword(String password) {
    if (password.isEmpty) {
      return FieldError.empty;
    }
    if (password.length < minPasswordLength) {
      return FieldError.tooShort;
    }
    return null;
  }

  static FieldError? validatePasswordRepeat(String password, String repeat) {
    if (repeat.isEmpty) {
      return FieldError.empty;
    }
    return repeat == password ? null : FieldError.mismatch;
  }

  /// Для имени и фамилии: достаточно, чтобы поле не было пустым.
  static FieldError? validateRequired(String value) =>
      value.trim().isEmpty ? FieldError.empty : null;
}
