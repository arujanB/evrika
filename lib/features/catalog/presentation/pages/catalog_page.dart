import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../ui_kit/ui_kit.dart';

/// Вкладка «Каталог». Пока заглушка.
class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navCatalog)),
      body: EmptyView(
        message: l10n.stubMessage,
        icon: Icons.grid_view_outlined,
      ),
    );
  }
}
