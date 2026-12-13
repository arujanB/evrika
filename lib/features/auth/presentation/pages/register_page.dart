import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/register_cubit.dart';
import '../cubit/register_state.dart';
import '../widgets/auth_error_text.dart';
import '../widgets/auth_failure_message.dart';
import '../widgets/password_field.dart';

/// Экран регистрации (имитация, см. README, «Авторизация»).
///
/// [RegisterCubit] даёт роутер. После успеха показываем SnackBar про демо
/// и сообщаем [AuthCubit] — роутер уведёт на `from` или на главную.
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key, this.from});

  final String? from;

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _identifier = TextEditingController();
  final _password = TextEditingController();
  final _passwordRepeat = TextEditingController();

  @override
  void dispose() {
    for (final c in [
      _firstName,
      _lastName,
      _identifier,
      _password,
      _passwordRepeat,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    context.read<RegisterCubit>().submit(
      firstName: _firstName.text,
      lastName: _lastName.text,
      identifier: _identifier.text,
      password: _password.text,
      passwordRepeat: _passwordRepeat.text,
    );
  }

  /// С экрана входа пришли через push — назад; иначе открываем вход.
  void _toLogin() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.withFrom(AppRoutes.login, widget.from));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<RegisterCubit>();

    return BlocListener<RegisterCubit, RegisterState>(
      listenWhen: (previous, current) =>
          previous.user == null && current.user != null,
      listener: (context, state) {
        final user = state.user;
        if (user == null) return;
        // ScaffoldMessenger общий для приложения: SnackBar останется
        // видимым и после перехода на другой экран.
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.authRegisterDemoNotice)),
        );
        context.read<AuthCubit>().signedIn(user);
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.authRegisterTitle)),
        body: SafeArea(
          child: BlocBuilder<RegisterCubit, RegisterState>(
            builder: (context, state) {
              String? error(RegisterField field) =>
                  fieldErrorText(l10n, state.errors[field]);

              return AutofillGroup(
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    TextField(
                      controller: _firstName,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.givenName],
                      onChanged: (_) =>
                          cubit.fieldChanged(RegisterField.firstName),
                      decoration: InputDecoration(
                        labelText: l10n.authFirstName,
                        errorText: error(RegisterField.firstName),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _lastName,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.familyName],
                      onChanged: (_) =>
                          cubit.fieldChanged(RegisterField.lastName),
                      decoration: InputDecoration(
                        labelText: l10n.authLastName,
                        errorText: error(RegisterField.lastName),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _identifier,
                      keyboardType: TextInputType.emailAddress,
                      autocorrect: false,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [
                        AutofillHints.email,
                        AutofillHints.telephoneNumber,
                      ],
                      onChanged: (_) =>
                          cubit.fieldChanged(RegisterField.identifier),
                      decoration: InputDecoration(
                        labelText: l10n.authIdentifier,
                        hintText: l10n.authIdentifierHint,
                        errorText: error(RegisterField.identifier),
                      ),
                    ),
                    const SizedBox(height: 16),
                    PasswordField(
                      controller: _password,
                      label: l10n.authPassword,
                      errorText: error(RegisterField.password),
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.newPassword],
                      onChanged: (_) =>
                          cubit.fieldChanged(RegisterField.password),
                    ),
                    const SizedBox(height: 16),
                    PasswordField(
                      controller: _passwordRepeat,
                      label: l10n.authPasswordRepeat,
                      errorText: error(RegisterField.passwordRepeat),
                      autofillHints: const [AutofillHints.newPassword],
                      onChanged: (_) =>
                          cubit.fieldChanged(RegisterField.passwordRepeat),
                      onSubmitted: (_) => _submit(),
                    ),
                    if (state.failure case final failure?) ...[
                      const SizedBox(height: 16),
                      AuthFailureMessage(failure: failure),
                    ],
                    const SizedBox(height: 24),
                    PrimaryButton(
                      label: l10n.authSignUp,
                      isLoading: state.isSubmitting,
                      onPressed: _submit,
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: state.isSubmitting ? null : _toLogin,
                      child: Text(l10n.authHaveAccount),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
