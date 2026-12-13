import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/cart.dart';

part 'cart_state.freezed.dart';

@freezed
abstract class CartState with _$CartState {
  const factory CartState({
    @Default(Cart()) Cart cart,

    /// Последняя ошибка чтения/записи. Каждая ошибка — новый объект,
    /// поэтому экран покажет SnackBar на каждую.
    Failure? failure,
  }) = _CartState;
}
