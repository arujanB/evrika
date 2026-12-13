import 'package:freezed_annotation/freezed_annotation.dart';

part 'store.freezed.dart';

/// Магазин для самовывоза.
@freezed
abstract class Store with _$Store {
  const factory Store({
    required int id,
    required String city,
    required String address,
    @Default('') String workHours,
    @Default('') String phone,
  }) = _Store;
}
