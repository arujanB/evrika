import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../../domain/entities/promo_banner.dart';

/// Карусель баннеров акций. Своя, без пакетов:
///
/// - **по кругу**: у `PageView` нет конца (`itemCount: null`), баннер
///   страницы берём как `index % n`. Стартуем с середины ([_startLoop]),
///   чтобы листать можно было и назад;
/// - **автопрокрутка**: `Timer.periodic` раз в [interval] листает вперёд;
///   пока пользователь держит палец, таймер стоит, после — запускается
///   заново (полный интервал);
/// - один баннер — без автопрокрутки и без точек.
class BannerCarousel extends StatefulWidget {
  const BannerCarousel({
    super.key,
    required this.banners,
    required this.onTap,
    this.interval = defaultInterval,
  });

  static const Duration defaultInterval = Duration(seconds: 5);
  static const Duration slideDuration = Duration(milliseconds: 400);

  final List<PromoBanner> banners;
  final ValueChanged<PromoBanner> onTap;
  final Duration interval;

  @override
  State<BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<BannerCarousel> {
  /// Сколько «кругов» назад можно пролистать от старта. Любое большое число.
  static const int _startLoop = 1000;

  late final PageController _controller;
  Timer? _timer;
  int _page = 0;

  int get _count => widget.banners.length;

  @override
  void initState() {
    super.initState();
    _page = _count > 1 ? _count * _startLoop : 0;
    _controller = PageController(initialPage: _page);
    _startTimer();
  }

  @override
  void didUpdateWidget(BannerCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.banners.length != _count ||
        oldWidget.interval != widget.interval) {
      _startTimer();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = _count > 1
        ? Timer.periodic(widget.interval, (_) => _next())
        : null;
  }

  void _next() {
    if (!_controller.hasClients) return;
    _controller.animateToPage(
      _page + 1,
      duration: BannerCarousel.slideDuration,
      curve: Curves.easeInOut,
    );
  }

  /// Палец на карусели — стоп, отпустил — снова полный интервал.
  bool _onScroll(ScrollNotification notification) {
    if (notification is ScrollStartNotification &&
        notification.dragDetails != null) {
      _timer?.cancel();
    } else if (notification is ScrollEndNotification) {
      if (_timer?.isActive != true) _startTimer();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    if (_count == 0) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 2, // картинки баннеров 800×400
          child: NotificationListener<ScrollNotification>(
            onNotification: _onScroll,
            child: PageView.builder(
              controller: _controller,
              itemCount: _count > 1 ? null : 1,
              onPageChanged: (page) => setState(() => _page = page),
              itemBuilder: (context, page) {
                final int index = page % _count;
                final PromoBanner banner = widget.banners[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _BannerSlide(
                    banner: banner,
                    label: l10n.homeBannerLabel(index + 1, _count),
                    onTap: () => widget.onTap(banner),
                  ),
                );
              },
            ),
          ),
        ),
        if (_count > 1)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: PageIndicator(count: _count, current: _page % _count),
          ),
      ],
    );
  }
}

/// Один баннер: фото со скруглёнными углами и ripple поверх
/// (как в `ProductCard`: иначе непрозрачное фото закрыло бы волну).
class _BannerSlide extends StatelessWidget {
  const _BannerSlide({
    required this.banner,
    required this.label,
    required this.onTap,
  });

  final PromoBanner banner;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppNetworkImage(url: banner.imageUrl),
            Material(
              type: MaterialType.transparency,
              child: InkWell(onTap: onTap),
            ),
          ],
        ),
      ),
    );
  }
}
