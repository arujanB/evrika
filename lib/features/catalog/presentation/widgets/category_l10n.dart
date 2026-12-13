import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';

/// Название категории из ARB по id. Неизвестный id показываем как есть:
/// новая категория на сервере не сломает экран.
String categoryTitle(AppLocalizations l10n, String id) => switch (id) {
  'smartphones' => l10n.categorySmartphones,
  'laptops' => l10n.categoryLaptops,
  'tv' => l10n.categoryTv,
  'appliances' => l10n.categoryAppliances,
  'audio' => l10n.categoryAudio,
  'accessories' => l10n.categoryAccessories,
  _ => id,
};

IconData categoryIcon(String id) => switch (id) {
  'smartphones' => Icons.smartphone,
  'laptops' => Icons.laptop,
  'tv' => Icons.tv,
  'appliances' => Icons.kitchen,
  'audio' => Icons.headphones,
  'accessories' => Icons.cable,
  _ => Icons.category_outlined,
};
