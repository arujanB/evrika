import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'app_link.dart';
import 'app_routes.dart';

/// Открыть ссылку из данных сервера (баннер, уведомление).
///
/// - категория → `go`: откроется вкладка «Каталог» с товарами категории;
/// - товар → `push`: карточка поверх текущего экрана, «назад» вернёт сюда.
///
/// `false` — ссылки нет или она незнакомая: ничего не открываем.
bool openAppLink(BuildContext context, String? link) {
  switch (AppLink.parse(link)) {
    case CategoryLink(:final categoryId):
      context.go(AppRoutes.categoryProducts(categoryId));
      return true;
    case ProductLink(:final productId):
      context.push(AppRoutes.productDetails(productId));
      return true;
    case null:
      return false;
  }
}
