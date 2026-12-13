import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../ui_kit/ui_kit.dart';

/// Галерея фото: свой `PageView` (листается пальцем) и точки под ним.
class ProductGallery extends StatefulWidget {
  const ProductGallery({super.key, required this.images});

  final List<String> images;

  @override
  State<ProductGallery> createState() => _ProductGalleryState();
}

class _ProductGalleryState extends State<ProductGallery> {
  final PageController _controller = PageController();
  int _current = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<String> images = widget.images;
    if (images.isEmpty) {
      return const AspectRatio(
        aspectRatio: 1,
        child: AppNetworkImage(url: null),
      );
    }
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: PageView.builder(
            controller: _controller,
            itemCount: images.length,
            onPageChanged: (index) => setState(() => _current = index),
            itemBuilder: (context, index) => Semantics(
              image: true,
              label: l10n.productPhoto(index + 1, images.length),
              child: AppNetworkImage(url: images[index], fit: BoxFit.contain),
            ),
          ),
        ),
        if (images.length > 1)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: PageIndicator(count: images.length, current: _current),
          ),
      ],
    );
  }
}
