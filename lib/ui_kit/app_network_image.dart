import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

/// Фото из сети с кэшем на диске (`cached_network_image`).
///
/// Пока грузится — плейсхолдер с иконкой, при ошибке или без [url] —
/// иконка «нет фото». Без сети фото показывается из дискового кэша.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
  });

  final String? url;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final String? url = this.url;
    if (url == null || url.isEmpty) {
      return const _ImagePlaceholder(icon: Icons.image_not_supported_outlined);
    }
    return CachedNetworkImage(
      imageUrl: url,
      fit: fit,
      placeholder: (context, url) =>
          const _ImagePlaceholder(icon: Icons.image_outlined),
      errorWidget: (context, url, error) =>
          const _ImagePlaceholder(icon: Icons.broken_image_outlined),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return ColoredBox(
      color: colors.surfaceContainerHighest,
      child: Center(
        child: Icon(icon, size: 40, color: colors.onSurfaceVariant),
      ),
    );
  }
}
