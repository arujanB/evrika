import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/user.dart';
import '../models/login_response_dto.dart';
import '../models/user_dto.dart';

extension UserDtoMapper on UserDto {
  User toEntity() => User(
    id: id,
    username: username,
    firstName: firstName,
    lastName: lastName,
    email: email,
    // Пустая строка вместо URL бывает в данных — считаем, что фото нет.
    imageUrl: (image?.isEmpty ?? true) ? null : image,
  );
}

extension LoginResponseDtoMapper on LoginResponseDto {
  AuthTokens toTokens() =>
      (accessToken: accessToken, refreshToken: refreshToken);

  /// Профиль без токенов — его и кладём в кэш.
  UserDto toUserDto() => UserDto(
    id: id,
    username: username,
    firstName: firstName,
    lastName: lastName,
    email: email,
    image: image,
  );
}
