import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_item_dto.freezed.dart';
part 'cart_item_dto.g.dart';

/// Позиция корзины в hive. Повторяет entity `CartItem`, но умеет в JSON:
/// так формат хранения отделён от domain.
@freezed
abstract class CartItemDto with _$CartItemDto {
  const factory CartItemDto({
    required int productId,
    required String title,
    required int price,
    int? oldPrice,
    required int stock,
    String? imageUrl,
    required String dcId,
    required int quantity,
  }) = _CartItemDto;

  factory CartItemDto.fromJson(Map<String, dynamic> json) =>
      _$CartItemDtoFromJson(json);
}
