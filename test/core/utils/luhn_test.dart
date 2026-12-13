import 'package:evrika_shop/core/utils/luhn.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('верные номера проходят', () {
    expect(passesLuhn('4242424242424242'), isTrue);
    expect(passesLuhn('4000000000000002'), isTrue); // тестовая карта отказа
    expect(passesLuhn('5555555555554444'), isTrue);
    expect(passesLuhn('79927398713'), isTrue); // пример из Википедии
  });

  test('одна неверная цифра — не проходит', () {
    expect(passesLuhn('4242424242424241'), isFalse);
    expect(passesLuhn('79927398710'), isFalse);
  });

  test('перестановка соседних цифр ловится', () {
    expect(passesLuhn('2424424242424242'), isFalse);
  });

  test('пусто или не цифры — false', () {
    expect(passesLuhn(''), isFalse);
    expect(passesLuhn('4242 4242 4242 4242'), isFalse);
    expect(passesLuhn('abcd'), isFalse);
  });
}
