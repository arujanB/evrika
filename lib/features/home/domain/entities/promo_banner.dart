import 'package:freezed_annotation/freezed_annotation.dart';

part 'promo_banner.freezed.dart';

/// Баннер акции на главной. Название `PromoBanner`, а не `Banner`:
/// `Banner` уже есть среди виджетов Material.
@freezed
abstract class PromoBanner with _$PromoBanner {
  const factory PromoBanner({
    required String id,
    required String imageUrl,

    /// Куда ведёт тап: `/catalog/tv`, `/product/10001`. `null` — никуда.
    String? link,

    /// Порядок в карусели.
    @Default(0) int order,
  }) = _PromoBanner;
}
