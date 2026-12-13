import 'package:flutter/services.dart';

import '../../../../core/utils/card_mask.dart';

/// Свои маски полей карты (без сторонних пакетов). Сама разметка —
/// чистые функции из `card_mask.dart`, здесь только связь с TextField.
/// Курсор после ввода — в конце текста: поля короткие, так проще.
class _MaskFormatter extends TextInputFormatter {
  const _MaskFormatter(this._format);

  final String Function(String text) _format;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final String text = _format(newValue.text);
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

/// «4000 0000 0000 0002».
const TextInputFormatter cardNumberFormatter = _MaskFormatter(formatCardNumber);

/// «12/28».
const TextInputFormatter expiryFormatter = _MaskFormatter(formatExpiry);

/// «123».
const TextInputFormatter cvvFormatter = _MaskFormatter(formatCvv);
