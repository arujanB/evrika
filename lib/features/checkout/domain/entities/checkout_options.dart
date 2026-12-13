import 'package:freezed_annotation/freezed_annotation.dart';

import 'checkout_config.dart';
import 'store.dart';

part 'checkout_options.freezed.dart';

/// Всё, что экрану оформления нужно с сервера.
@freezed
abstract class CheckoutOptions with _$CheckoutOptions {
  const factory CheckoutOptions({
    required CheckoutConfig config,
    required List<Store> stores,
  }) = _CheckoutOptions;
}
