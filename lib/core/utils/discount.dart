/// Скидка в процентах, округлённая до целого. `null`, если скидки нет
/// (старой цены нет или она не больше текущей).
int? discountPercentFor(int price, int? oldPrice) {
  if (oldPrice == null || oldPrice <= price || oldPrice <= 0) return null;
  final int percent = ((oldPrice - price) * 100 / oldPrice).round();
  return percent > 0 ? percent : null;
}
