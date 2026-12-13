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
    required this.onDiscount,
    required this.rating,
    required this.offlineBanner,
    required this.onOfflineBanner,
    required this.qrForeground,
    required this.qrBackground,
  });

  final Color success;
  final Color warning;
  final Color discount;

  /// Текст на фоне [discount] (бейдж «−20%»).
  final Color onDiscount;
  final Color rating;
  final Color offlineBanner;
  final Color onOfflineBanner;

  /// Модули и фон QR-кода оплаты.
  final Color qrForeground;
  final Color qrBackground;

  static const AppColorsExtension light = AppColorsExtension(
    success: AppPalette.successLight,
    warning: AppPalette.warningLight,
    discount: AppPalette.discountLight,
    onDiscount: AppPalette.onDiscountLight,
    rating: AppPalette.ratingLight,
    offlineBanner: AppPalette.offlineBannerLight,
    onOfflineBanner: AppPalette.onOfflineBannerLight,
    qrForeground: AppPalette.qrForeground,
    qrBackground: AppPalette.qrBackground,
  );

  static const AppColorsExtension dark = AppColorsExtension(
    success: AppPalette.successDark,
    warning: AppPalette.warningDark,
    discount: AppPalette.discountDark,
    onDiscount: AppPalette.onDiscountDark,
    rating: AppPalette.ratingDark,
    offlineBanner: AppPalette.offlineBannerDark,
    onOfflineBanner: AppPalette.onOfflineBannerDark,
    qrForeground: AppPalette.qrForeground,
    qrBackground: AppPalette.qrBackground,
  );

  @override
  AppColorsExtension copyWith({
    Color? success,
    Color? warning,
    Color? discount,
    Color? onDiscount,
    Color? rating,
    Color? offlineBanner,
    Color? onOfflineBanner,
    Color? qrForeground,
    Color? qrBackground,
  }) {
    return AppColorsExtension(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      discount: discount ?? this.discount,
      onDiscount: onDiscount ?? this.onDiscount,
      rating: rating ?? this.rating,
      offlineBanner: offlineBanner ?? this.offlineBanner,
      onOfflineBanner: onOfflineBanner ?? this.onOfflineBanner,
      qrForeground: qrForeground ?? this.qrForeground,
      qrBackground: qrBackground ?? this.qrBackground,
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
      onDiscount: Color.lerp(onDiscount, other.onDiscount, t) ?? onDiscount,
      rating: Color.lerp(rating, other.rating, t) ?? rating,
      offlineBanner:
          Color.lerp(offlineBanner, other.offlineBanner, t) ?? offlineBanner,
      onOfflineBanner:
          Color.lerp(onOfflineBanner, other.onOfflineBanner, t) ??
          onOfflineBanner,
      qrForeground:
          Color.lerp(qrForeground, other.qrForeground, t) ?? qrForeground,
      qrBackground:
          Color.lerp(qrBackground, other.qrBackground, t) ?? qrBackground,
    );
  }
}
