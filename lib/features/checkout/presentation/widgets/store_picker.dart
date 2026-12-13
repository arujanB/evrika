import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../domain/entities/store.dart';

/// Список магазинов для самовывоза с выбором одного.
class StorePicker extends StatelessWidget {
  const StorePicker({
    super.key,
    required this.stores,
    required this.selectedId,
    required this.onSelected,
  });

  final List<Store> stores;
  final int? selectedId;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (stores.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Text(l10n.checkoutNoStores),
      );
    }
    // RadioGroup хранит выбранное значение для всех Radio внутри
    // (замена устаревшего groupValue у каждой кнопки).
    return RadioGroup<int>(
      groupValue: selectedId,
      onChanged: (id) {
        if (id != null) onSelected(id);
      },
      child: Column(
        children: [
          for (final Store store in stores)
            RadioListTile<int>(
              value: store.id,
              title: Text(store.address),
              subtitle: Text(
                l10n.checkoutStoreSubtitle(store.city, store.workHours),
              ),
            ),
        ],
      ),
    );
  }
}
