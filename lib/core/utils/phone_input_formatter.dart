import 'package:flutter/services.dart';

import '../constants/phone_format.dart';

/// Formatter pour les numéros de téléphone
///
/// Applique automatiquement le formatage selon le pays
/// Ex: 07989038 → 07 98 90 38 (pour CI)
class PhoneInputFormatter extends TextInputFormatter {
  final String countryCode;

  PhoneInputFormatter({required this.countryCode});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final format = PhoneFormats.getFormat(countryCode);
    if (format == null) {
      return newValue;
    }

    // Extraire uniquement les chiffres
    final digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), '');

    // Ne pas dépasser la longueur maximale
    if (digitsOnly.length > format.length) {
      return oldValue;
    }

    // Appliquer le formatage selon le pattern
    final formatted = _applyFormat(digitsOnly, format.formatPattern);

    // Calculer la nouvelle position du curseur
    int selectionIndex = _calculateCursorPosition(
      oldValue.text,
      newValue.text,
      formatted,
      newValue.selection.baseOffset,
    );

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: selectionIndex),
    );
  }

  /// Appliquer le format au numéro
  String _applyFormat(String digits, String pattern) {
    final buffer = StringBuffer();
    int digitIndex = 0;

    for (int i = 0; i < pattern.length && digitIndex < digits.length; i++) {
      if (pattern[i] == 'X') {
        buffer.write(digits[digitIndex]);
        digitIndex++;
      } else {
        // Espace ou autre séparateur
        if (digitIndex > 0 && digitIndex < digits.length) {
          buffer.write(pattern[i]);
        }
      }
    }

    return buffer.toString();
  }

  /// Calculer la position du curseur après formatage
  int _calculateCursorPosition(
    String oldText,
    String newText,
    String formattedText,
    int cursorPosition,
  ) {
    // Si on supprime
    if (newText.length < oldText.length) {
      // Positionner le curseur après le dernier chiffre
      int digitCount = newText.replaceAll(RegExp(r'\D'), '').length;
      int position = 0;
      int digits = 0;

      for (int i = 0; i < formattedText.length && digits < digitCount; i++) {
        if (formattedText[i].contains(RegExp(r'\d'))) {
          digits++;
          position = i + 1;
        }
      }

      return position;
    }

    // Si on ajoute
    // Compter les chiffres avant la position du curseur
    final digitsBeforeCursor = newText
        .substring(0, cursorPosition)
        .replaceAll(RegExp(r'\D'), '')
        .length;

    // Trouver la position correspondante dans le texte formaté
    int position = 0;
    int digitCount = 0;

    for (int i = 0; i < formattedText.length; i++) {
      if (formattedText[i].contains(RegExp(r'\d'))) {
        digitCount++;
        if (digitCount >= digitsBeforeCursor) {
          position = i + 1;
          break;
        }
      }
    }

    // Si le caractère suivant est un espace, sauter
    if (position < formattedText.length && formattedText[position] == ' ') {
      position++;
    }

    return position.clamp(0, formattedText.length);
  }
}
