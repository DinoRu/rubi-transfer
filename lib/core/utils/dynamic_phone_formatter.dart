import 'package:flutter/services.dart';
import '../constants/phone_format.dart';

/// Formatteur de téléphone dynamique basé sur le pays
class DynamicPhoneInputFormatter extends TextInputFormatter {
  final PhoneFormat format;

  DynamicPhoneInputFormatter(this.format);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text.replaceAll(RegExp(r'[^\d]'), '');

    if (text.isEmpty) {
      return newValue.copyWith(text: '');
    }

    // Limiter à la longueur max du pays
    if (text.length > format.length) {
      return oldValue;
    }

    // Appliquer le pattern de formatage
    String formatted = _applyPattern(text, format.formatPattern);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  /// Applique le pattern de formatage (ex: "XX XX XX XX")
  String _applyPattern(String digits, String pattern) {
    String formatted = '';
    int digitIndex = 0;

    for (int i = 0; i < pattern.length && digitIndex < digits.length; i++) {
      if (pattern[i] == 'X') {
        formatted += digits[digitIndex];
        digitIndex++;
      } else {
        formatted += pattern[i];
      }
    }

    return formatted;
  }
}

/// Validateur de téléphone basé sur le pays
class PhoneValidator {
  /// Vérifie si le numéro est valide pour le pays donné
  static bool isValid(String phone, PhoneFormat format) {
    final cleaned = phone.replaceAll(RegExp(r'[^\d]'), '');

    // Vérifier la longueur
    if (cleaned.length != format.length) {
      return false;
    }

    // Vérifier les préfixes valides
    if (format.validPrefixes.isEmpty) {
      return true; // Pas de préfixe requis
    }

    // Vérifier si le numéro commence par un préfixe valide
    for (final prefix in format.validPrefixes) {
      if (cleaned.startsWith(prefix)) {
        return true;
      }
    }

    return false;
  }

  /// Retourne le message d'erreur si invalide, null sinon
  static String? getErrorMessage(String phone, PhoneFormat format) {
    final cleaned = phone.replaceAll(RegExp(r'[^\d]'), '');

    if (cleaned.isEmpty) {
      return null;
    }

    if (cleaned.length < format.length) {
      return 'Le numéro doit contenir ${format.length} chiffres';
    }

    if (cleaned.length > format.length) {
      return 'Le numéro est trop long';
    }

    // Vérifier les préfixes
    if (format.validPrefixes.isNotEmpty) {
      bool hasValidPrefix = false;
      for (final prefix in format.validPrefixes) {
        if (cleaned.startsWith(prefix)) {
          hasValidPrefix = true;
          break;
        }
      }

      if (!hasValidPrefix) {
        final prefixList = format.validPrefixes.join(', ');
        return 'Le numéro doit commencer par: $prefixList';
      }
    }

    return null;
  }

  /// Formate un numéro pour l'affichage
  static String format(String phone, PhoneFormat format) {
    final cleaned = phone.replaceAll(RegExp(r'[^\d]'), '');
    if (cleaned.isEmpty) return '';

    String formatted = '';
    int digitIndex = 0;

    for (
      int i = 0;
      i < format.formatPattern.length && digitIndex < cleaned.length;
      i++
    ) {
      if (format.formatPattern[i] == 'X') {
        formatted += cleaned[digitIndex];
        digitIndex++;
      } else {
        formatted += format.formatPattern[i];
      }
    }

    return formatted;
  }
}
