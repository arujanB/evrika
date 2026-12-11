import 'package:material_ui/material_ui.dart';

/// Экран/блок загрузки: индикатор по центру.
class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
