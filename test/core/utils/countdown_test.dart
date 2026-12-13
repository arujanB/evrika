import 'package:evrika_shop/core/utils/countdown.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('м:сс', () {
    expect(formatCountdown(const Duration(seconds: 105)), '1:45');
    expect(formatCountdown(const Duration(seconds: 120)), '2:00');
    expect(formatCountdown(const Duration(seconds: 9)), '0:09');
  });

  test('ноль и меньше → 0:00', () {
    expect(formatCountdown(Duration.zero), '0:00');
    expect(formatCountdown(const Duration(seconds: -3)), '0:00');
  });
}
