import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_link_navigation.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../notifications/presentation/widgets/notifications_bell.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/banner_carousel.dart';
import '../widgets/popular_products.dart';

/// Вкладка «Главная»: карусель акций и «Популярное».
/// [HomeCubit] даёт роутер.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navHome),
        actions: [
          // Гостю колокольчик не показываем: уведомления привязаны
          // к пользователю.
          BlocSelector<AuthCubit, AuthState, bool>(
            selector: (state) => state is Authenticated,
            builder: (context, signedIn) =>
                signedIn ? const NotificationsBell() : const SizedBox.shrink(),
          ),
        ],
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final cubit = context.read<HomeCubit>();
          if (state.isEmpty) {
            if (state.isLoading) return const LoadingView();
            if (state.failure case final failure?) {
              return ErrorView(
                message: failureMessage(l10n, failure),
                onRetry: cubit.load,
              );
            }
            return EmptyView(
              message: l10n.homeEmpty,
              icon: Icons.home_outlined,
            );
          }
          return Column(
            children: [
              if (state.isOffline) OfflineBanner(updatedAt: state.updatedAt),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: cubit.refresh,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    children: [
                      if (state.banners.isNotEmpty)
                        BannerCarousel(
                          banners: state.banners,
                          onTap: (banner) => openAppLink(context, banner.link),
                        ),
                      if (state.popular.isNotEmpty) ...[
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
                          child: Text(
                            l10n.homePopular,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ),
                        PopularProducts(
                          products: state.popular,
                          // push: карточка поверх вкладок, «назад» — сюда.
                          onTap: (product) => context.push(
                            AppRoutes.productDetails(product.id),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
