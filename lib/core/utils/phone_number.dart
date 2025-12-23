import 'package:flutter/services.dart';

/// Phone number formatter for different countries
class PhoneNumberFormatter extends TextInputFormatter {
  final String countryCode;
  final String mask;

  PhoneNumberFormatter({required this.countryCode, required this.mask});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    if (text.isEmpty) {
      return newValue;
    }

    // Remove all non-digit characters
    final digitsOnly = text.replaceAll(RegExp(r'\D'), '');

    // Apply mask
    final formatted = _applyMask(digitsOnly);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  String _applyMask(String digits) {
    if (digits.isEmpty) return '';

    final buffer = StringBuffer();
    int digitIndex = 0;

    for (int i = 0; i < mask.length && digitIndex < digits.length; i++) {
      if (mask[i] == '#') {
        buffer.write(digits[digitIndex]);
        digitIndex++;
      } else {
        buffer.write(mask[i]);
      }
    }

    return buffer.toString();
  }
}

/// Phone number formatters for different African countries
class PhoneFormatters {
  // Côte d'Ivoire: +225 07 12 34 56 78 (10 digits after code)
  static PhoneNumberFormatter coteDivoire() {
    return PhoneNumberFormatter(
      countryCode: '+225',
      mask: '+225 ## ## ## ## ##',
    );
  }

  // Sénégal: +221 77 123 45 67 (9 digits)
  static PhoneNumberFormatter senegal() {
    return PhoneNumberFormatter(countryCode: '+221', mask: '+221 ## ### ## ##');
  }

  // Cameroun: +237 6 12 34 56 78 (9 digits)
  static PhoneNumberFormatter cameroon() {
    return PhoneNumberFormatter(
      countryCode: '+237',
      mask: '+237 # ## ## ## ##',
    );
  }

  // Mali: +223 76 12 34 56 (8 digits)
  static PhoneNumberFormatter mali() {
    return PhoneNumberFormatter(countryCode: '+223', mask: '+223 ## ## ## ##');
  }

  // Burkina Faso: +226 70 12 34 56 (8 digits)
  static PhoneNumberFormatter burkinaFaso() {
    return PhoneNumberFormatter(countryCode: '+226', mask: '+226 ## ## ## ##');
  }

  // Guinée: +224 620 12 34 56 (9 digits)
  static PhoneNumberFormatter guinea() {
    return PhoneNumberFormatter(countryCode: '+224', mask: '+224 ### ## ## ##');
  }

  // Bénin: +229 97 12 34 56 (8 digits)
  static PhoneNumberFormatter benin() {
    return PhoneNumberFormatter(countryCode: '+229', mask: '+229 ## ## ## ##');
  }

  // Togo: +228 90 12 34 56 (8 digits)
  static PhoneNumberFormatter togo() {
    return PhoneNumberFormatter(countryCode: '+228', mask: '+228 ## ## ## ##');
  }

  // Niger: +227 96 12 34 56 (8 digits)
  static PhoneNumberFormatter niger() {
    return PhoneNumberFormatter(countryCode: '+227', mask: '+227 ## ## ## ##');
  }

  // RDC: +243 812 345 678 (9 digits)
  static PhoneNumberFormatter drcongo() {
    return PhoneNumberFormatter(countryCode: '+243', mask: '+243 ### ### ###');
  }

  // Gabon: +241 06 12 34 56 (8 digits - mobile starts with 0)
  static PhoneNumberFormatter gabon() {
    return PhoneNumberFormatter(countryCode: '+241', mask: '+241 ## ## ## ##');
  }

  static PhoneNumberFormatter russia() {
    return PhoneNumberFormatter(countryCode: '+7', mask: '+7 (###) ###-##-##');
  }

  /// Get formatter for country code
  static PhoneNumberFormatter? getFormatterForCountry(String countryCode) {
    switch (countryCode) {
      case 'CI':
        return coteDivoire();
      case 'SN':
        return senegal();
      case 'CM':
        return cameroon();
      case 'ML':
        return mali();
      case 'BF':
        return burkinaFaso();
      case 'GN':
        return guinea();
      case 'BJ':
        return benin();
      case 'TG':
        return togo();
      case 'NE':
        return niger();
      case 'CD':
        return drcongo();
      case 'GA':
        return gabon();
      case 'RU':
        return russia();
      default:
        return null;
    }
  }

  /// Get phone mask for country code
  static String getMaskForCountry(String countryCode) {
    switch (countryCode) {
      case 'CI':
        return '+225 ## ## ## ## ##';
      case 'SN':
        return '+221 ## ### ## ##';
      case 'CM':
        return '+237 # ## ## ## ##';
      case 'ML':
        return '+223 ## ## ## ##';
      case 'BF':
        return '+226 ## ## ## ##';
      case 'GN':
        return '+224 ### ## ## ##';
      case 'BJ':
        return '+229 ## ## ## ##';
      case 'TG':
        return '+228 ## ## ## ##';
      case 'NE':
        return '+227 ## ## ## ##';
      case 'CD':
        return '+243 ### ### ###';
      case 'GA':
        return '+241 ## ## ## ##';
      case 'RU':
        return '+7 (###) ###-##-##';
      default:
        return '+### # ## ## ## ##';
    }
  }

  /// Get example phone number for country
  static String getExampleForCountry(String countryCode) {
    switch (countryCode) {
      case 'CI':
        return '+225 07 12 34 56 78';
      case 'SN':
        return '+221 77 123 45 67';
      case 'CM':
        return '+237 6 12 34 56 78';
      case 'ML':
        return '+223 76 12 34 56';
      case 'BF':
        return '+226 70 12 34 56';
      case 'GN':
        return '+224 620 12 34 56';
      case 'BJ':
        return '+229 97 12 34 56';
      case 'TG':
        return '+228 90 12 34 56';
      case 'NE':
        return '+227 96 12 34 56';
      case 'CD':
        return '+243 812 345 678';
      case 'GA':
        return '+241 06 12 34 56';
      case 'RU':
        return '+7 (912) 450-10-10';
      default:
        return '+### # ## ## ## ##';
    }
  }

  /// Validate phone number for country
  static bool isValidPhoneNumber(String phone, String countryCode) {
    // Remove all non-digit characters except +
    final cleaned = phone.replaceAll(RegExp(r'[^\d+]'), '');

    switch (countryCode) {
      case 'CI':
        // +225 + 10 digits
        return cleaned.startsWith('+225') && cleaned.length == 14;
      case 'SN':
        // +221 + 9 digits
        return cleaned.startsWith('+221') && cleaned.length == 13;
      case 'CM':
        // +237 + 9 digits
        return cleaned.startsWith('+237') && cleaned.length == 13;
      case 'ML':
      case 'BF':
      case 'BJ':
      case 'TG':
      case 'NE':
      case 'GA':
        // +22X + 8 digits
        return cleaned.length == 12;
      case 'GN':
      case 'CD':
        // +224/+243 + 9 digits
        return cleaned.length == 13;
      default:
        return cleaned.length >= 10;
    }
  }
}
