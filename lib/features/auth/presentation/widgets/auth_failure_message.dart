import 'package:material_ui/material_ui.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/l10n/generated/app_localizations.dart';
import 'auth_error_text.dart';

/// Ошибка после отправки формы (неверный пароль, нет сети).
class AuthFailureMessage extends StatelessWidget {
  const AuthFailureMessage({super.key, required this.failure});

  final Failure failure;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      authFailureText(AppLocalizations.of(context), failure),
      textAlign: TextAlign.center,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: theme.colorScheme.error,
      ),
    );
  }
}
