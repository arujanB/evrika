import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_identifier.freezed.dart';

/// То, что пользователь ввёл в поле «Email или телефон»: либо email,
/// либо телефон. Значение уже нормализовано (см. `CredentialsValidator`)
/// и совпадает с тем, как его хранит сервер.
@freezed
sealed class LoginIdentifier with _$LoginIdentifier {
  /// Email в нижнем регистре.
  const factory LoginIdentifier.email(String value) = EmailIdentifier;

  /// Телефон в виде `+КОД XXX-XXX-XXXX`, например `+7 701-123-4567`.
  const factory LoginIdentifier.phone(String value) = PhoneIdentifier;
}
