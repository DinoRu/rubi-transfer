// Ajoutez cette extension dans votre fichier api_models.dart
extension CountryCodeExtensions on String {
  /// Convertit un code pays (ex: "CI", "FR") en emoji drapeau
  String get toFlagEmoji {
    if (length != 2) return '🏳️';

    final countryCode = toUpperCase();
    final firstLetter = countryCode.codeUnitAt(0) - 0x41 + 0x1F1E6;
    final secondLetter = countryCode.codeUnitAt(1) - 0x41 + 0x1F1E6;

    return String.fromCharCode(firstLetter) + String.fromCharCode(secondLetter);
  }

  /// Vérifie si le code pays est valide pour générer un drapeau
  bool get isValidCountryCode {
    if (length != 2) return false;
    final code = toUpperCase();
    return code.codeUnitAt(0) >= 65 &&
        code.codeUnitAt(0) <= 90 &&
        code.codeUnitAt(1) >= 65 &&
        code.codeUnitAt(1) <= 90;
  }
}
