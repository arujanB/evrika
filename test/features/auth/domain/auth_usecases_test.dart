import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/auth/domain/entities/login_identifier.dart';
import 'package:evrika_shop/features/auth/domain/entities/registration_data.dart';
import 'package:evrika_shop/features/auth/domain/entities/user.dart';
import 'package:evrika_shop/features/auth/domain/repositories/auth_repository.dart';
import 'package:evrika_shop/features/auth/domain/usecases/get_cached_user.dart';
import 'package:evrika_shop/features/auth/domain/usecases/login.dart';
import 'package:evrika_shop/features/auth/domain/usecases/logout.dart';
import 'package:evrika_shop/features/auth/domain/usecases/refresh_current_user.dart';
import 'package:evrika_shop/features/auth/domain/usecases/register.dart';
import 'package:evrika_shop/features/auth/domain/usecases/watch_session_expired.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements AuthRepository {}

void main() {
  late _MockRepository repository;

  const user = User(
    id: 1,
    username: 'emilys',
    firstName: 'Emily',
    lastName: 'Johnson',
    email: 'emily.johnson@x.dummyjson.com',
  );
  const email = LoginIdentifier.email('emily.johnson@x.dummyjson.com');

  setUp(() => repository = _MockRepository());

  test('Login передаёт идентификатор и пароль в репозиторий', () async {
    when(() => repository.login(email, 'emilyspass'))
        .thenAnswer((_) async => const Success(user));

    final result = await Login(repository)(email, 'emilyspass');

    expect((result as Success<User>).value, user);
  });

  test('Login возвращает Failure репозитория', () async {
    when(() => repository.login(email, 'wrong'))
        .thenAnswer((_) async => const Err(InvalidCredentialsFailure()));

    final result = await Login(repository)(email, 'wrong');

    expect((result as Err<User>).failure, isA<InvalidCredentialsFailure>());
  });

  test('Register передаёт данные формы', () async {
    const data = RegistrationData(
      firstName: 'Айгерим',
      lastName: 'Сапарова',
      identifier: LoginIdentifier.phone('+7 701-123-4567'),
      password: 'secret1',
    );
    when(() => repository.register(data))
        .thenAnswer((_) async => const Success(user));

    final result = await Register(repository)(data);

    expect((result as Success<User>).value, user);
  });

  test('GetCachedUser отдаёт кэш (или null)', () async {
    when(() => repository.getCachedUser())
        .thenAnswer((_) async => const Success(null));

    final result = await GetCachedUser(repository)();

    expect((result as Success<User?>).value, isNull);
  });

  test('RefreshCurrentUser вызывает fetchCurrentUser', () async {
    when(() => repository.fetchCurrentUser())
        .thenAnswer((_) async => const Success(user));

    final result = await RefreshCurrentUser(repository)();

    expect((result as Success<User>).value, user);
    verify(() => repository.fetchCurrentUser()).called(1);
  });

  test('Logout вызывает logout репозитория', () async {
    when(() => repository.logout())
        .thenAnswer((_) async => const Success(null));

    await Logout(repository)();

    verify(() => repository.logout()).called(1);
  });

  test('WatchSessionExpired отдаёт поток репозитория', () {
    final stream = Stream<void>.value(null);
    when(() => repository.sessionExpired).thenAnswer((_) => stream);

    expect(WatchSessionExpired(repository)(), same(stream));
  });
}
