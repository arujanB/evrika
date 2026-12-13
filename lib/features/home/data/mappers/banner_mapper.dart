import '../../domain/entities/promo_banner.dart';
import '../models/banner_data_dto.dart';

extension BannerDataDtoMapper on BannerDataDto {
  /// `null` — без картинки показать нечего, такой баннер пропускаем.
  PromoBanner? toEntity() {
    if (imageUrl.trim().isEmpty) return null;
    final String? link = this.link?.trim();
    return PromoBanner(
      id: id,
      imageUrl: imageUrl,
      link: link == null || link.isEmpty ? null : link,
      order: order,
    );
  }
}
