/// Маски полей карты. Чистые функции без Flutter: их используют
/// `TextInputFormatter`-ы на экране оплаты, а тестируются они отдельно.
library;

/// Длина номера карты (Visa, Mastercard, Мир).
const int cardNumberLength = 16;

/// Длина CVV/CVC.
const int cvvLength = 3;

/// Только цифры из [text]: «4000 0000-00» → «4000000000».
String digitsOnly(String text) => text.replaceAll(RegExp(r'\D'), '');

/// «4000000000000002» → «4000 0000 0000 0002». Лишние символы
/// отбрасываются, цифр не больше [cardNumberLength].
String formatCardNumber(String text) {
  final String digits = _take(digitsOnly(text), cardNumberLength);
  final StringBuffer buffer = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    if (i > 0 && i % 4 == 0) buffer.write(' ');
    buffer.write(digits[i]);
  }
  return buffer.toString();
}

/// Срок действия «MM/YY»: «1228» → «12/28». Слэш ставится сам,
/// как только введены две цифры месяца.
String formatExpiry(String text) {
  final String digits = _take(digitsOnly(text), 4);
  if (digits.length <= 2) return digits;
  return '${digits.substring(0, 2)}/${digits.substring(2)}';
}

/// CVV: только цифры, не больше [cvvLength].
String formatCvv(String text) => _take(digitsOnly(text), cvvLength);

String _take(String s, int max) => s.length > max ? s.substring(0, max) : s;
