import '../../l10n/generated/app_localizations.dart';

extension CountryNameExtension on AppLocalizations {
  String localizedCountryName(String countryCode) {
    switch (countryCode.toUpperCase()) {
      case 'CI':
        return country_CI;
      case 'SN':
        return country_SN;
      case 'CM':
        return country_CM;
      case 'ML':
        return country_ML;
      case 'BF':
        return country_BF;
      case 'NE':
        return country_NE;
      case 'TG':
        return country_TG;
      case 'BJ':
        return country_BJ;
      case 'GN':
        return country_GN;
      case 'GA':
        return country_GA;
      case 'CG':
        return country_CG;
      case 'TD':
        return country_TD;
      case 'CF':
        return country_CF;
      case 'GQ':
        return country_GQ;
      case 'GW':
        return country_GW;
      case 'RU':
        return country_RU;
      default:
        return countryCode;
    }
  }

  String countryWithFlag(String countryCode) {
    final flag = _flagFromCode(countryCode);
    final name = localizedCountryName(countryCode);
    return '$flag $name';
  }

  String _flagFromCode(String code) {
    return code.toUpperCase().replaceAllMapped(RegExp(r'[A-Z]'), (match) {
      final charCode = match.group(0)!.codeUnitAt(0);
      return String.fromCharCode(0x1F1E6 + charCode - 65);
    });
  }
}
