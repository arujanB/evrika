import 'package:evrika_shop/core/utils/card_mask.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('formatCardNumber', () {
    test('группы по 4 цифры', () {
      expect(formatCardNumber('4000000000000002'), '4000 0000 0000 0002');
    });

    test('неполный номер — без пробела в конце', () {
      expect(formatCardNumber('4000'), '4000');
      expect(formatCardNumber('40000'), '4000 0');
    });

    test('мусор выбрасывается, лишние цифры обрезаются', () {
      expect(formatCardNumber('4000-0000 abc 0000'), '4000 0000 0000');
      expect(formatCardNumber('40000000000000021234'), '4000 0000 0000 0002');
    });

    test('пусто', () => expect(formatCardNumber(''), ''));
  });

  group('formatExpiry', () {
    test('слэш после месяца', () {
      expect(formatExpiry('1'), '1');
      expect(formatExpiry('12'), '12');
      expect(formatExpiry('122'), '12/2');
      expect(formatExpiry('1228'), '12/28');
    });

    test('уже со слэшем и лишнее', () {
      expect(formatExpiry('12/28'), '12/28');
      expect(formatExpiry('12/2899'), '12/28');
    });
  });

  test('formatCvv: только 3 цифры', () {
    expect(formatCvv('12a34'), '123');
  });

  test('digitsOnly', () => expect(digitsOnly('+7 (701) 12'), '770112'));
}
