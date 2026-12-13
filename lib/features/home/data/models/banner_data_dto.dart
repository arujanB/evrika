import 'package:freezed_annotation/freezed_annotation.dart';

part 'banner_data_dto.freezed.dart';
part 'banner_data_dto.g.dart';

/// Поле `data` записи `/content?type=banner`:
/// `{ "imageUrl": "https://…", "link": "/catalog/tv", "order": 1 }`.
///
/// [id] в `data` нет: его берём из самой записи. В кэше hive этот DTO
/// лежит уже с [id].
@freezed
abstract class BannerDataDto with _$BannerDataDto {
  const factory BannerDataDto({
    @Default('') String id,
    @Default('') String imageUrl,
    String? link,
    @Default(0) int order,
  }) = _BannerDataDto;

  factory BannerDataDto.fromJson(Map<String, dynamic> json) =>
      _$BannerDataDtoFromJson(json);
}
