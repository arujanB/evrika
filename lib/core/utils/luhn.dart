/// Проверка номера карты по алгоритму Луна.
///
/// Идём по цифрам справа налево и удваиваем каждую вторую; если после
/// удвоения вышло больше 9, вычитаем 9. Номер верный, если сумма всех
/// цифр делится на 10. Так ловится любая одна опечатка в цифре
/// и почти любая перестановка соседних цифр.
///
/// [digits] — только цифры. Пустая строка или другие символы → `false`.
bool passesLuhn(String digits) {
  if (digits.isEmpty) return false;
  int sum = 0;
  bool doubleIt = false;
  for (int i = digits.length - 1; i >= 0; i--) {
    final int digit = digits.codeUnitAt(i) - _zero;
    if (digit < 0 || digit > 9) return false;
    int value = doubleIt ? digit * 2 : digit;
    if (value > 9) value -= 9;
    sum += value;
    doubleIt = !doubleIt;
  }
  return sum % 10 == 0;
}

final int _zero = '0'.codeUnitAt(0);
