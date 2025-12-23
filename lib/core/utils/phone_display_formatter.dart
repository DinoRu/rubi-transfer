import 'phone_number.dart';

class PhoneDisplayFormatter {
  /// Applique un mask sur un numéro déjà complet (affichage seulement)
  static String format(String phone, String? countryCode) {
    if (countryCode == null) return phone;

    final mask = PhoneFormatters.getMaskForCountry(countryCode);
    final digits = phone.replaceAll(RegExp(r'\D'), '');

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
