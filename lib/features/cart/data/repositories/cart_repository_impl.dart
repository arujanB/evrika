import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/cart.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_local_data_source.dart';
import '../mappers/cart_item_mapper.dart';
import '../models/cart_item_dto.dart';

@LazySingleton(as: CartRepository)
class CartRepositoryImpl implements CartRepository {
  const CartRepositoryImpl(this._local);

  final CartLocalDataSource _local;

  @override
  Result<Cart> getCart() {
    try {
      final String? raw = _local.readItemsJson();
      if (raw == null) return const Success(Cart());
      final Object? json = jsonDecode(raw);
      if (json is! List<Object?>) {
        return Err(CacheFailure(FormatException('Cart is not a list', raw)));
      }
      return Success(
        Cart(
          items: [
            for (final Object? item in json)
              CartItemDto.fromJson(item as Map<String, dynamic>).toEntity(),
          ],
        ),
      );
    } catch (e) {
      // Ошибка hive, битый JSON или не тот формат — наружу только Failure.
      return Err(CacheFailure(e));
    }
  }

  @override
  Future<Result<void>> saveCart(Cart cart) async {
    try {
      await _local.writeItemsJson(
        jsonEncode([for (final item in cart.items) item.toDto().toJson()]),
      );
      return const Success(null);
    } catch (e) {
      return Err(CacheFailure(e));
    }
  }
}
