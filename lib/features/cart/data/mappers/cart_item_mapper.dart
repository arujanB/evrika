import '../../domain/entities/cart_item.dart';
import '../models/cart_item_dto.dart';

/// DTO → entity: при чтении корзины из hive.
extension CartItemDtoMapper on CartItemDto {
  CartItem toEntity() => CartItem(
    productId: productId,
    title: title,
    price: price,
    oldPrice: oldPrice,
    stock: stock,
    imageUrl: imageUrl,
    dcId: dcId,
    quantity: quantity,
  );
}

/// Entity → DTO: при сохранении корзины в hive.
extension CartItemEntityMapper on CartItem {
  CartItemDto toDto() => CartItemDto(
    productId: productId,
    title: title,
    price: price,
    oldPrice: oldPrice,
    stock: stock,
    imageUrl: imageUrl,
    dcId: dcId,
    quantity: quantity,
  );
}
