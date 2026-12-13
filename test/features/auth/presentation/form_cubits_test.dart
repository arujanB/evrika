import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/auth/domain/entities/login_identifier.dart';
import 'package:evrika_shop/features/auth/domain/entities/registration_data.dart';
import 'package:evrika_shop/features/auth/domain/entities/user.dart';
import 'package:evrika_shop/features/auth/domain/usecases/login.dart';
import 'package:evrika_shop/features/auth/domain/usecases/register.dart';
import 'package:evrika_shop/features/auth/domain/validation/credentials_validator.dart';
import 'package:evrika_shop/features/auth/presentation/cubit/login_cubit.dart';
import 'package:evrika_shop/features/auth/presentation/cubit/register_cubit.dart';
import 'package:evrika_shop/features/auth/presentation/cubit/register_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockLogin extends Mock implements Login {}

class _MockRegister extends Mock implements Register {}

const _user = User(
  id: 1,
  username: 'emilys',
  firstName: 'Emily',
  lastName: 'Johnson',
  email: 'emily.johnson@x.dummyjson.com',
);

void main() {
  setUpAll(() {
    registerFallbackValue(const LoginIdentifier.email(''));
    registerFallbackValue(
      const RegistrationData(
        firstName: '',
        lastName: '',
        identifier: LoginIdentifier.email(''),
        password: '',
      ),
    );
  });

  group('LoginCubit', () {
    late _MockLogin login;
    late LoginCubit cubit;

    setUp(() {
      login = _MockLogin();
      cubit = LoginCubit(login);
    });

    tearDown(() => cubit.close());

    test('пустые поля → ошибки, без запроса', () async {
      await cubit.submit(identifier: '', password: '');

      expect(cubit.state.identifierError, FieldError.empty);
      expect(cubit.state.passwordError, FieldError.empty);
      verifyNever(() => login(any(), any()));
    });

    test('нормализованный email уходит в use case, успех → user', () async {
      when(() => login(any(), any()))
          .thenAnswer((_) async => const Success(_user));

      await cubit.submit(
        identifier: ' Emily.Johnson@X.dummyjson.com',
        password: 'emilyspass',
      );

      expect(cubit.state.user, _user);
      verify(
        () => login(
          const LoginIdentifier.email('emily.johnson@x.dummyjson.com'),
          'emilyspass',
        ),
      ).called(1);
    });

    test('ошибка входа → failure; правка поля её убирает', () async {
      when(() => login(any(), any()))
          .thenAnswer((_) async => const Err(InvalidCredentialsFailure()));

      await cubit.submit(identifier: '+7 701 123 45 67', password: 'x');
      expect(cubit.state.failure, isA<InvalidCredentialsFailure>());

      cubit.passwordChanged();
      expect(cubit.state.failure, isNull);
    });
  });

  group('RegisterCubit', () {
    late _MockRegister register;
    late RegisterCubit cubit;

    setUp(() {
      register = _MockRegister();
      cubit = RegisterCubit(register);
    });

    tearDown(() => cubit.close());

    test('ошибки по каждому полю, без запроса', () async {
      await cubit.submit(
        firstName: ' ',
        lastName: 'Сапарова',
        identifier: '8701',
        password: '123',
        passwordRepeat: '321',
      );

      expect(cubit.state.errors, {
        RegisterField.firstName: FieldError.empty,
        RegisterField.identifier: FieldError.invalidFormat,
        RegisterField.password: FieldError.tooShort,
        RegisterField.passwordRepeat: FieldError.mismatch,
      });
      verifyNever(() => register(any()));

      cubit.fieldChanged(RegisterField.password);
      expect(cubit.state.errors.containsKey(RegisterField.password), isFalse);
      expect(cubit.state.errors, hasLength(3));
    });

    test('валидные данные → use case с телефоном, успех → user', () async {
      when(() => register(any())).thenAnswer((_) async => const Success(_user));

      await cubit.submit(
        firstName: 'Айгерим',
        lastName: 'Сапарова',
        identifier: '+7 (701) 123-45-67',
        password: 'secret1',
        passwordRepeat: 'secret1',
      );

      expect(cubit.state.user, _user);
      verify(
        () => register(
          const RegistrationData(
            firstName: 'Айгерим',
            lastName: 'Сапарова',
            identifier: LoginIdentifier.phone('+7 701-123-4567'),
            password: 'secret1',
          ),
        ),
      ).called(1);
    });
  });
}
