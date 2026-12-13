import 'package:freezed_annotation/freezed_annotation.dart';

part 'store_dto.freezed.dart';
part 'store_dto.g.dart';

/// Поле `data` записи `/content?type=store`. `lat`/`lng` пока не нужны.
@freezed
abstract class StoreDto with _$StoreDto {
  const factory StoreDto({
    required int storeId,
    @Default('') String city,
    @Default('') String address,
    @Default('') String workHours,
    @Default('') String phone,
  }) = _StoreDto;

  factory StoreDto.fromJson(Map<String, dynamic> json) =>
      _$StoreDtoFromJson(json);
}
