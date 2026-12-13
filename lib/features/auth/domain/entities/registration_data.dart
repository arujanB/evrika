import 'package:freezed_annotation/freezed_annotation.dart';

import 'login_identifier.dart';

part 'registration_data.freezed.dart';

/// Данные формы регистрации (уже проверенные).
@freezed
abstract class RegistrationData with _$RegistrationData {
  const factory RegistrationData({
    required String firstName,
    required String lastName,
    required LoginIdentifier identifier,
    required String password,
  }) = _RegistrationData;
}
