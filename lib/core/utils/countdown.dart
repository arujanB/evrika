/// Обратный отсчёт «м:сс»: 105 секунд → «1:45». Отрицательное → «0:00».
String formatCountdown(Duration duration) {
  final int total = duration.isNegative ? 0 : duration.inSeconds;
  final int minutes = total ~/ 60;
  final String seconds = (total % 60).toString().padLeft(2, '0');
  return '$minutes:$seconds';
}
