/// Utilitaires de validation pour les numéros de téléphone
library;

import '../constants/phone_format.dart';

class PhoneValidator {
  /// Valider un numéro de téléphone selon le pays
  static ValidationResult validate(String phone, String countryCode) {
    // Nettoyer le numéro
    final cleanPhone = _cleanPhone(phone);

    // Obtenir le format du pays
    final format = PhoneFormats.getFormat(countryCode);
    if (format == null) {
      return ValidationResult(isValid: false, error: 'Pays non supporté');
    }

    // Vérifier la longueur
    if (cleanPhone.length != format.length) {
      return ValidationResult(
        isValid: false,
        error: 'Le numéro doit contenir ${format.length} chiffres',
      );
    }

    // Vérifier les préfixes valides
    final hasValidPrefix = format.validPrefixes.any(
      (prefix) => cleanPhone.startsWith(prefix),
    );

    if (!hasValidPrefix) {
      final prefixList = format.validPrefixes.join(', ');
      return ValidationResult(
        isValid: false,
        error: 'Le numéro doit commencer par: $prefixList',
      );
    }

    return ValidationResult(
      isValid: true,
      formattedPhone: _formatPhone(cleanPhone, format),
    );
  }

  /// Nettoyer un numéro de téléphone (retirer espaces, tirets, etc.)
  static String _cleanPhone(String phone) {
    return phone.replaceAll(RegExp(r'[^\d]'), '');
  }

  /// Formater un numéro de téléphone selon le pays
  static String _formatPhone(String cleanPhone, PhoneFormat format) {
    if (format.formatPattern.isEmpty) {
      return cleanPhone;
    }

    // Appliquer le pattern de formatage
    // Ex: "XX XX XX XX" → "07 98 90 38"
    final pattern = format.formatPattern;
    final buffer = StringBuffer();
    int phoneIndex = 0;

    for (int i = 0; i < pattern.length && phoneIndex < cleanPhone.length; i++) {
      if (pattern[i] == 'X') {
        buffer.write(cleanPhone[phoneIndex]);
        phoneIndex++;
      } else {
        buffer.write(pattern[i]);
      }
    }

    return buffer.toString();
  }

  /// Formater un numéro avec l'indicatif pays
  static String formatWithCountryCode(String phone, String countryCode) {
    final format = PhoneFormats.getFormat(countryCode);
    if (format == null) return phone;

    final cleanPhone = _cleanPhone(phone);
    return '${format.dialCode} ${_formatPhone(cleanPhone, format)}';
  }

  /// Obtenir un exemple de numéro pour un pays
  static String getExample(String countryCode) {
    final format = PhoneFormats.getFormat(countryCode);
    return format?.example ?? '';
  }

  /// Vérifier si un numéro est potentiellement valide (pendant la saisie)
  static bool isPartiallyValid(String phone, String countryCode) {
    final format = PhoneFormats.getFormat(countryCode);
    if (format == null) return false;

    final cleanPhone = _cleanPhone(phone);

    // Vérifier que la longueur n'excède pas
    if (cleanPhone.length > format.length) return false;

    // Vérifier le préfixe en cours
    if (cleanPhone.isNotEmpty) {
      final hasValidPrefix = format.validPrefixes.any(
        (prefix) =>
            prefix.startsWith(cleanPhone) || cleanPhone.startsWith(prefix),
      );
      if (!hasValidPrefix) return false;
    }

    return true;
  }

  /// Calculer la progression de saisie (0.0 à 1.0)
  static double getProgress(String phone, String countryCode) {
    final format = PhoneFormats.getFormat(countryCode);
    if (format == null) return 0.0;

    final cleanPhone = _cleanPhone(phone);
    return (cleanPhone.length / format.length).clamp(0.0, 1.0);
  }
}

/// Résultat de validation
class ValidationResult {
  final bool isValid;
  final String? error;
  final String? formattedPhone;

  ValidationResult({required this.isValid, this.error, this.formattedPhone});
}
