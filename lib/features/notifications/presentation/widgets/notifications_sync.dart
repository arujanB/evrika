import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../cubit/notifications_cubit.dart';

/// Связывает вход и уведомления: вошёл → загрузить уведомления этого
/// пользователя, вышел → очистить. Ничего не рисует, только [child].
///
/// Отдельный виджет, а не подписка внутри cubit-а: cubit-ы не знают
/// друг о друге. `BlocListener` не видит начальное состояние, поэтому
/// его применяем сами в [State.initState].
class NotificationsSync extends StatefulWidget {
  const NotificationsSync({super.key, required this.child});

  final Widget child;

  @override
  State<NotificationsSync> createState() => _NotificationsSyncState();
}

class _NotificationsSyncState extends State<NotificationsSync> {
  @override
  void initState() {
    super.initState();
    _apply(context.read<AuthCubit>().state);
  }

  static int? _userId(AuthState state) => switch (state) {
    Authenticated(:final user) => user.id,
    _ => null,
  };

  void _apply(AuthState auth) {
    final cubit = context.read<NotificationsCubit>();
    switch (auth) {
      case Authenticated(:final user):
        cubit.load(user.id);
      case Unauthenticated():
        cubit.reset();
      case AuthUnknown():
        // Ещё читаем токены — ждём.
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listenWhen: (previous, current) =>
          _userId(previous) != _userId(current) ||
          previous.runtimeType != current.runtimeType,
      listener: (context, state) => _apply(state),
      child: widget.child,
    );
  }
}
