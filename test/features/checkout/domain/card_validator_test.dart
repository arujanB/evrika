import 'package:evrika_shop/features/checkout/domain/validation/card_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('number', () {
    test('верный номер с пробелами', () {
      expect(CardValidator.number('4242 4242 4242 4242'), isNull);
    });

    test('пусто → required', () {
      expect(CardValidator.number(''), CardFieldError.required);
    });

    test('короткий или не по Луну → invalidNumber', () {
      expect(CardValidator.number('4242 4242'), CardFieldError.invalidNumber);
      expect(
        CardValidator.number('4242 4242 4242 4241'),
        CardFieldError.invalidNumber,
      );
    });
  });

  group('expiry', () {
    final now = DateTime(2026, 12, 13);

    test('текущий месяц ещё действует', () {
      expect(CardValidator.expiry('12/26', now), isNull);
    });

    test('будущее', () {
      expect(CardValidator.expiry('01/27', now), isNull);
      expect(CardValidator.expiry('06/30', now), isNull);
    });

    test('прошлый месяц → expired', () {
      expect(CardValidator.expiry('11/26', now), CardFieldError.expired);
      expect(CardValidator.expiry('12/25', now), CardFieldError.expired);
    });

    test('месяц 00 или 13 → invalidExpiry', () {
      expect(CardValidator.expiry('00/27', now), CardFieldError.invalidExpiry);
      expect(CardValidator.expiry('13/27', now), CardFieldError.invalidExpiry);
    });

    test('неполный → invalidExpiry, пусто → required', () {
      expect(CardValidator.expiry('12/2', now), CardFieldError.invalidExpiry);
      expect(CardValidator.expiry('', now), CardFieldError.required);
    });
  });

  group('cvv', () {
    test('3 цифры', () => expect(CardValidator.cvv('123'), isNull));
    test('2 цифры', () {
      expect(CardValidator.cvv('12'), CardFieldError.invalidCvv);
    });
    test('пусто', () {
      expect(CardValidator.cvv(''), CardFieldError.required);
    });
  });
}
