import 'package:evrika_shop/features/auth/domain/entities/login_identifier.dart';
import 'package:evrika_shop/features/auth/domain/validation/credentials_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('parseIdentifier', () {
    void expectParsed(String input, LoginIdentifier expected) {
      final result = CredentialsValidator.parseIdentifier(input);
      expect(result.error, isNull, reason: input);
      expect(result.identifier, expected, reason: input);
    }

    void expectError(String input, FieldError error) {
      final result = CredentialsValidator.parseIdentifier(input);
      expect(result.identifier, isNull, reason: input);
      expect(result.error, error, reason: input);
    }

    test('email: без пробелов по краям и в нижнем регистре', () {
      expectParsed(
        '  Emily.Johnson@X.dummyjson.com ',
        const LoginIdentifier.email('emily.johnson@x.dummyjson.com'),
      );
    });

    test('телефон приводится к виду +КОД XXX-XXX-XXXX', () {
      expectParsed(
        '+7 (701) 123 45 67',
        const LoginIdentifier.phone('+7 701-123-4567'),
      );
      expectParsed(
        '+77011234567',
        const LoginIdentifier.phone('+7 701-123-4567'),
      );
      expectParsed(
        '+81 965 431 3024',
        const LoginIdentifier.phone('+81 965-431-3024'),
      );
    });

    test('номер в формате DummyJSON не меняется', () {
      expectParsed(
        '+81 965-431-3024',
        const LoginIdentifier.phone('+81 965-431-3024'),
      );
    });

    test('пусто → empty', () {
      expectError('', FieldError.empty);
      expectError('   ', FieldError.empty);
    });

    test('неверный формат → invalidFormat', () {
      for (final input in [
        'abc@', // нет домена
        'a b@mail.kz', // пробел
        'emilys', // не email и не телефон
        '87011234567', // без «+»
        '+7 701 123', // мало цифр
        '+12345 701 123 45 67', // много цифр
        '+7 701 abc 45 67', // буквы
      ]) {
        expectError(input, FieldError.invalidFormat);
      }
    });
  });

  group('password', () {
    test('пусто, коротко, нормально', () {
      expect(CredentialsValidator.validatePassword(''), FieldError.empty);
      expect(
        CredentialsValidator.validatePassword('12345'),
        FieldError.tooShort,
      );
      expect(CredentialsValidator.validatePassword('123456'), isNull);
    });

    test('повтор пароля', () {
      expect(
        CredentialsValidator.validatePasswordRepeat('secret1', ''),
        FieldError.empty,
      );
      expect(
        CredentialsValidator.validatePasswordRepeat('secret1', 'secret2'),
        FieldError.mismatch,
      );
      expect(
        CredentialsValidator.validatePasswordRepeat('secret1', 'secret1'),
        isNull,
      );
    });
  });

  test('validateRequired: пробелы считаются пустым полем', () {
    expect(CredentialsValidator.validateRequired('  '), FieldError.empty);
    expect(CredentialsValidator.validateRequired('Айгерим'), isNull);
  });
}
