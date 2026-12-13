import 'package:evrika_shop/features/checkout/presentation/widgets/card_input_formatters.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

TextEditingValue _type(TextInputFormatter f, String text) =>
    f.formatEditUpdate(TextEditingValue.empty, TextEditingValue(text: text));

void main() {
  test('номер: группы по 4, курсор в конце', () {
    final value = _type(cardNumberFormatter, '40000000000000021');
    expect(value.text, '4000 0000 0000 0002');
    expect(value.selection.baseOffset, value.text.length);
  });

  test('срок: слэш сам', () {
    expect(_type(expiryFormatter, '1228').text, '12/28');
  });

  test('CVV: 3 цифры', () {
    expect(_type(cvvFormatter, '12a45').text, '124');
  });
}
