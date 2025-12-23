/// Formats de téléphone par pays africain
library;

class PhoneFormat {
  final String countryCode;
  final String dialCode;
  final int length;
  final List<String> validPrefixes;
  final String formatPattern;
  final String example;

  const PhoneFormat({
    required this.countryCode,
    required this.dialCode,
    required this.length,
    required this.validPrefixes,
    required this.formatPattern,
    required this.example,
  });
}

class PhoneFormats {
  static const Map<String, PhoneFormat> _formats = {
    // Côte d'Ivoire
    'CI': PhoneFormat(
      countryCode: 'CI',
      dialCode: '+225',
      length: 10,
      validPrefixes: ['07', '05', '01'],
      formatPattern: 'XX XX XX XX XX',
      example: '07 98 90 38 09',
    ),

    // Cameroun
    'CM': PhoneFormat(
      countryCode: 'CM',
      dialCode: '+237',
      length: 9,
      validPrefixes: ['6'],
      formatPattern: 'X XX XX XX XX',
      example: '6 77 88 99 00',
    ),

    // Sénégal
    'SN': PhoneFormat(
      countryCode: 'SN',
      dialCode: '+221',
      length: 9,
      validPrefixes: ['77', '78', '76', '70'],
      formatPattern: 'XX XXX XX XX',
      example: '77 123 45 67',
    ),

    // Mali
    'ML': PhoneFormat(
      countryCode: 'ML',
      dialCode: '+223',
      length: 8,
      validPrefixes: ['7', '9'],
      formatPattern: 'XX XX XX XX',
      example: '76 12 34 56',
    ),

    // Burkina Faso
    'BF': PhoneFormat(
      countryCode: 'BF',
      dialCode: '+226',
      length: 8,
      validPrefixes: ['7', '5'],
      formatPattern: 'XX XX XX XX',
      example: '70 12 34 56',
    ),

    // Guinée
    'GN': PhoneFormat(
      countryCode: 'GN',
      dialCode: '+224',
      length: 9,
      validPrefixes: ['6'],
      formatPattern: 'XXX XX XX XX',
      example: '623 45 67 89',
    ),

    // Togo
    'TG': PhoneFormat(
      countryCode: 'TG',
      dialCode: '+228',
      length: 8,
      validPrefixes: ['9', '7'],
      formatPattern: 'XX XX XX XX',
      example: '90 12 34 56',
    ),

    // Bénin
    'BJ': PhoneFormat(
      countryCode: 'BJ',
      dialCode: '+229',
      length: 8,
      validPrefixes: ['9', '6'],
      formatPattern: 'XX XX XX XX',
      example: '97 12 34 56',
    ),

    // Niger
    'NE': PhoneFormat(
      countryCode: 'NE',
      dialCode: '+227',
      length: 8,
      validPrefixes: ['9', '8'],
      formatPattern: 'XX XX XX XX',
      example: '96 12 34 56',
    ),

    // Congo-Brazzaville
    'CG': PhoneFormat(
      countryCode: 'CG',
      dialCode: '+242',
      length: 9,
      validPrefixes: ['0'],
      formatPattern: 'XX XXX XX XX',
      example: '06 123 45 67',
    ),

    // Gabon
    'GA': PhoneFormat(
      countryCode: 'GA',
      dialCode: '+241',
      length: 8,
      validPrefixes: ['0'],
      formatPattern: 'XX XX XX XX',
      example: '06 12 34 56',
    ),

    // Tchad
    'TD': PhoneFormat(
      countryCode: 'TD',
      dialCode: '+235',
      length: 8,
      validPrefixes: ['6', '9'],
      formatPattern: 'XX XX XX XX',
      example: '66 12 34 56',
    ),

    'RU': PhoneFormat(
      countryCode: 'RU',
      dialCode: '+7',
      length: 10,
      validPrefixes: ['9', '4', '3'],
      formatPattern: '(XXX) XXX-XX-XX',
      example: '(999) 123-45-67',
    ),
  };

  /// Obtenir le format pour un pays
  static PhoneFormat? getFormat(String countryCode) {
    return _formats[countryCode.toUpperCase()];
  }

  /// Obtenir tous les pays supportés
  static List<String> getSupportedCountries() {
    return _formats.keys.toList();
  }

  /// Vérifier si un pays est supporté
  static bool isSupported(String countryCode) {
    return _formats.containsKey(countryCode.toUpperCase());
  }

  /// Obtenir l'indicatif pour un pays
  static String? getDialCode(String countryCode) {
    return _formats[countryCode.toUpperCase()]?.dialCode;
  }

  /// Obtenir la longueur attendue pour un pays
  static int? getLength(String countryCode) {
    return _formats[countryCode.toUpperCase()]?.length;
  }

  /// Obtenir les préfixes valides pour un pays
  static List<String>? getValidPrefixes(String countryCode) {
    return _formats[countryCode.toUpperCase()]?.validPrefixes;
  }

  /// Obtenir un exemple de numéro pour un pays
  static String? getExample(String countryCode) {
    final format = _formats[countryCode.toUpperCase()];
    if (format == null) return null;
    return '${format.dialCode} ${format.example}';
  }
}
