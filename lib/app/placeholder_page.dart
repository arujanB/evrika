import 'package:material_ui/material_ui.dart';

import '../core/l10n/generated/app_localizations.dart';

/// Временная стартовая страница. Уберём, когда подключим go_router.
class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: Center(
        child: Text(
          l10n.placeholderMessage,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}
