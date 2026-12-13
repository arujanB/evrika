import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/router/auth_guard.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../../domain/demo_account.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../cubit/login_cubit.dart';
import '../cubit/login_state.dart';
import '../widgets/auth_error_text.dart';
import '../widgets/auth_failure_message.dart';
import '../widgets/auth_info_banner.dart';
import '../widgets/password_field.dart';

/// Экран входа по email или телефону.
///
/// [LoginCubit] даёт роутер (`BlocProvider` в `AppRouter`), [AuthCubit] —
/// приложение. После входа возвращает на [from] уже redirect роутера.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key, this.from});

  /// Путь, с которого отправили на вход (`/login?from=...`).
  final String? from;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _identifier = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _identifier.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    context.read<LoginCubit>().submit(
      identifier: _identifier.text,
      password: _password.text,
    );
  }

  /// Вход всегда открыт через `go`, возвращаться некуда: идём на [from].
  /// Защищённый [from] (например, `/orders`) снова привёл бы на вход,
  /// поэтому тогда — на главную.
  void _close() {
    final String? from = widget.from;
    final bool canReturn =
        from != null && !isProtectedPath(Uri.parse(from).path);
    context.go(canReturn ? from : AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cubit = context.read<LoginCubit>();
    final bool sessionExpired = context.select(
      (AuthCubit c) => switch (c.state) {
        Unauthenticated(:final sessionExpired) => sessionExpired,
        _ => false,
      },
    );

    return BlocListener<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
          previous.user == null && current.user != null,
      // AuthCubit сменит состояние → роутер сам уведёт с экрана входа.
      listener: (context, state) {
        final user = state.user;
        if (user != null) context.read<AuthCubit>().signedIn(user);
      },
      child: Scaffold(
        appBar: AppBar(
          leading: CloseButton(onPressed: _close),
          title: Text(l10n.authLoginTitle),
        ),
        body: SafeArea(
          child: BlocBuilder<LoginCubit, LoginState>(
            builder: (context, state) => AutofillGroup(
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  if (sessionExpired) ...[
                    AuthInfoBanner(text: l10n.authSessionExpired),
                    const SizedBox(height: 24),
                  ],
                  TextField(
                    controller: _identifier,
                    keyboardType: TextInputType.emailAddress,
                    autocorrect: false,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [
                      AutofillHints.email,
                      AutofillHints.telephoneNumber,
                    ],
                    onChanged: (_) => cubit.identifierChanged(),
                    decoration: InputDecoration(
                      labelText: l10n.authIdentifier,
                      hintText: l10n.authIdentifierHint,
                      errorText: fieldErrorText(l10n, state.identifierError),
                    ),
                  ),
                  const SizedBox(height: 16),
                  PasswordField(
                    controller: _password,
                    label: l10n.authPassword,
                    errorText: fieldErrorText(l10n, state.passwordError),
                    onChanged: (_) => cubit.passwordChanged(),
                    onSubmitted: (_) => _submit(),
                  ),
                  if (state.failure case final failure?) ...[
                    const SizedBox(height: 16),
                    AuthFailureMessage(failure: failure),
                  ],
                  const SizedBox(height: 24),
                  PrimaryButton(
                    label: l10n.authSignIn,
                    isLoading: state.isSubmitting,
                    onPressed: _submit,
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: state.isSubmitting
                        ? null
                        : () => context.push(
                            AppRoutes.withFrom(AppRoutes.register, widget.from),
                          ),
                    child: Text(l10n.authNoAccount),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.authDemoHint(DemoAccount.email, DemoAccount.password),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
