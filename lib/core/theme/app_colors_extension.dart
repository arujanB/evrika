import 'package:material_ui/material_ui.dart';

import 'app_palette.dart';

/// Цвета, которых нет в стандартном [ColorScheme]: статусы, скидки, офлайн.
///
/// ThemeExtension позволяет положить свои значения внутрь [ThemeData],
/// чтобы они менялись вместе со светлой/тёмной темой.
@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  const AppColorsExtension({
    required this.success,
    required this.warning,
    required this.discount,
    required this.rating,
    required this.offlineBanner,
    required this.onOfflineBanner,
  });

  final Color success;
  final Color warning;
  final Color discount;
  final Color rating;
  final Color offlineBanner;
  final Color onOfflineBanner;

  static const AppColorsExtension light = AppColorsExtension(
    success: AppPalette.successLight,
    warning: AppPalette.warningLight,
    discount: AppPalette.discountLight,
    rating: AppPalette.ratingLight,
    offlineBanner: AppPalette.offlineBannerLight,
    onOfflineBanner: AppPalette.onOfflineBannerLight,
  );

  static const AppColorsExtension dark = AppColorsExtension(
    success: AppPalette.successDark,
    warning: AppPalette.warningDark,
    discount: AppPalette.discountDark,
    rating: AppPalette.ratingDark,
    offlineBanner: AppPalette.offlineBannerDark,
    onOfflineBanner: AppPalette.onOfflineBannerDark,
  );

  @override
  AppColorsExtension copyWith({
    Color? success,
    Color? warning,
    Color? discount,
    Color? rating,
    Color? offlineBanner,
    Color? onOfflineBanner,
  }) {
    return AppColorsExtension(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      discount: discount ?? this.discount,
      rating: rating ?? this.rating,
      offlineBanner: offlineBanner ?? this.offlineBanner,
      onOfflineBanner: onOfflineBanner ?? this.onOfflineBanner,
    );
  }

  /// Плавный переход между темами (анимация при смене светлой/тёмной).
  @override
  AppColorsExtension lerp(AppColorsExtension? other, double t) {
    if (other == null) return this;
    return AppColorsExtension(
      success: Color.lerp(success, other.success, t) ?? success,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      discount: Color.lerp(discount, other.discount, t) ?? discount,
      rating: Color.lerp(rating, other.rating, t) ?? rating,
      offlineBanner:
          Color.lerp(offlineBanner, other.offlineBanner, t) ?? offlineBanner,
      onOfflineBanner:
          Color.lerp(onOfflineBanner, other.onOfflineBanner, t) ??
          onOfflineBanner,
    );
  }
}
