import 'package:flutter/services.dart';

class PhoneInputFormatter extends TextInputFormatter {
  final String countryCode;

  PhoneInputFormatter({required this.countryCode});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final formatted = _formatPhoneNumber(digits, countryCode);

    // Nombre de chiffres avant la position du curseur
    final numDigitsBeforeCursor = newValue.text
        .substring(0, newValue.selection.end)
        .replaceAll(RegExp(r'\D'), '')
        .length;

    // Trouver la position du curseur dans le texte formaté
    int selectionIndex = 0;
    int digitCount = 0;

    while (selectionIndex < formatted.length &&
        digitCount < numDigitsBeforeCursor) {
      if (RegExp(r'\d').hasMatch(formatted[selectionIndex])) {
        digitCount++;
      }
      selectionIndex++;
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: selectionIndex),
    );
  }

  String _formatPhoneNumber(String digits, String countryCode) {
    if (digits.isEmpty) return '';

    switch (countryCode) {
      case 'CI': // Côte d'Ivoire: 07 12 34 56 78
        return _formatPattern(digits, [2, 2, 2, 2, 2]);
      case 'SN': // Sénégal
        return _formatPattern(digits, [2, 3, 2, 2]);
      case 'CM': // Cameroun
        return _formatPattern(digits, [1, 2, 2, 2, 2]);
      case 'GN': // Guinée
        return _formatPattern(digits, [3, 2, 2, 2]);
      case 'CG': // Congo: 06 12 34 56 7
        return _formatPattern(digits, [2, 3, 4]);
      case 'CD': // RD Congo
        return _formatPattern(digits, [3, 3, 3]);
      case 'ML': // Mali: 76 12 34 56
      case 'BF': // Burkina Faso: 70 12 34 56
      case 'BJ': // Bénin: 97 12 34 56
      case 'TG': // Togo: 90 12 34 56
      case 'NE': // Niger: 96 12 34 56
      case 'GA': // Gabon: 06 12 34 56
        return _formatPattern(digits, [2, 2, 2, 2]);
      case 'TD': // Tchad: 65 12 34 56
        return _formatPattern(digits, [2, 2, 2, 2]);
      case 'RU': // Russie: 9 123 456 78 90
        return _formatPattern(digits, [3, 3, 2, 2]);
      default: // Format par défaut
        return _formatPattern(digits, [2, 2, 2, 2, 2]);
    }
  }

  String _formatPattern(String digits, List<int> pattern) {
    final buffer = StringBuffer();
    int index = 0;

    for (var size in pattern) {
      if (index >= digits.length) break;
      final end = (index + size).clamp(0, digits.length);
      buffer.write(digits.substring(index, end));
      index = end;
      if (index < digits.length) buffer.write(' ');
    }

    return buffer.toString();
  }
}
