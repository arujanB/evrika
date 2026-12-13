import 'package:material_ui/material_ui.dart';

/// Сырые цвета бренда. Это единственное место в проекте, где можно писать
/// `Color(0x...)`. Виджеты берут цвета только через `Theme.of(context)`
/// или `context.appColors`.
abstract final class AppPalette {
  /// Основной цвет бренда, из него строится ColorScheme.
  static const Color brandSeed = Color(0xFF0057B8);

  /// QR-код в обеих темах — тёмный на светлом: так его считывает
  /// любой сканер банка (инвертированный код понимают не все).
  static const Color qrForeground = Color(0xFF000000);
  static const Color qrBackground = Color(0xFFFFFFFF);

  // Светлая тема
  static const Color successLight = Color(0xFF2E7D32);
  static const Color warningLight = Color(0xFFED6C02);
  static const Color discountLight = Color(0xFFD32F2F);
  static const Color onDiscountLight = Color(0xFFFFFFFF);
  static const Color ratingLight = Color(0xFFFFB300);
  static const Color offlineBannerLight = Color(0xFF616161);
  static const Color onOfflineBannerLight = Color(0xFFFFFFFF);

  // Тёмная тема
  static const Color successDark = Color(0xFF81C784);
  static const Color warningDark = Color(0xFFFFB74D);
  static const Color discountDark = Color(0xFFEF9A9A);
  static const Color onDiscountDark = Color(0xFF410002);
  static const Color ratingDark = Color(0xFFFFD54F);
  static const Color offlineBannerDark = Color(0xFF424242);
  static const Color onOfflineBannerDark = Color(0xFFEEEEEE);
}
