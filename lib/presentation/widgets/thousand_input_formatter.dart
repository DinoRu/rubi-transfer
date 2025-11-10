// Custom input formatter for thousands separator
import 'package:flutter/services.dart';

class ThousandsSeparatorInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    final value = newValue.text.replaceAll(' ', '');
    final formattedValue = _formatWithSpaces(value);

    return TextEditingValue(
      text: formattedValue,
      selection: TextSelection.collapsed(offset: formattedValue.length),
    );
  }

  String _formatWithSpaces(String value) {
    final reversed = value.split('').reversed.toList();
    final List<String> result = [];

    for (var i = 0; i < reversed.length; i++) {
      if (i > 0 && i % 3 == 0) {
        result.add(' ');
      }
      result.add(reversed[i]);
    }

    return result.reversed.join('');
  }
}
