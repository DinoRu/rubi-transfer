import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Service de détection du pays avec support émulateur mock
class CountryDetectionService {
  static const _platform = MethodChannel('com.rubipay.app/country');

  // 🎭 CONFIGURATION MOCK POUR ÉMULATEUR
  // Changer ce pays pour tester différents scénarios
  static const String MOCK_COUNTRY_FOR_EMULATOR =
      'SN'; // Change ici pour tester !

  /// Détecte si on est sur un émulateur
  static Future<bool> _isEmulator() async {
    if (kDebugMode) {
      // Méthode 1 : Via Platform Channel (le plus fiable)
      try {
        final bool? isEmulator = await _platform.invokeMethod('isEmulator');
        if (isEmulator != null) {
          return isEmulator;
        }
      } catch (e) {
        // Pas grave, on utilise la méthode 2
      }

      // Méthode 2 : Détection via propriétés système (Android)
      if (Platform.isAndroid) {
        // Sur émulateur Android, plusieurs indices
        final brand = Platform.environment['ANDROID_DEVICE_BRAND'] ?? '';
        final model = Platform.environment['ANDROID_DEVICE_MODEL'] ?? '';

        // Patterns d'émulateur courants
        if (brand.toLowerCase().contains('generic') ||
            model.toLowerCase().contains('emulator') ||
            model.toLowerCase().contains('sdk')) {
          return true;
        }
      }

      // Méthode 3 : iOS Simulator
      if (Platform.isIOS) {
        // Sur iOS Simulator, Platform.environment contient des indices
        final simulator = Platform.environment['SIMULATOR_DEVICE_NAME'];
        if (simulator != null && simulator.isNotEmpty) {
          return true;
        }
      }
    }

    return false;
  }

  /// Détecte le pays de l'utilisateur avec mock pour émulateur
  static Future<String> detectCountry() async {
    // 🎭 MOCK : Si émulateur, utiliser le mock
    final isEmulator = await _isEmulator();
    if (isEmulator) {
      print('📱 ÉMULATEUR détecté → Mock pays: $MOCK_COUNTRY_FOR_EMULATOR');
      return MOCK_COUNTRY_FOR_EMULATOR;
    }

    // 🔴 VRAI APPAREIL : Utiliser détection réelle
    print('📱 APPAREIL RÉEL détecté → Détection SIM');

    // Méthode 1 : Code pays de la SIM (Priorité)
    String? countryFromSim = await _getCountryFromSim();
    if (countryFromSim != null && _isSupported(countryFromSim)) {
      print('🌍 Pays détecté via SIM: $countryFromSim');
      return countryFromSim;
    }

    // Méthode 2 : Locale du système (Fallback)
    String? countryFromLocale = await _getCountryFromLocale();
    if (countryFromLocale != null && _isSupported(countryFromLocale)) {
      print('🌍 Pays détecté via Locale: $countryFromLocale');
      return countryFromLocale;
    }

    // Méthode 3 : Fallback par défaut
    print('🌍 Pays par défaut: CI (Côte d\'Ivoire)');
    return 'CI';
  }

  /// Obtient le code pays depuis la SIM (Android/iOS natif)
  static Future<String?> _getCountryFromSim() async {
    try {
      final String? countryCode = await _platform.invokeMethod(
        'getCountryFromSim',
      );
      return countryCode?.toUpperCase();
    } catch (e) {
      print('⚠️ Erreur détection SIM: $e');
      return null;
    }
  }

  /// Obtient le code pays depuis la locale système
  static Future<String?> _getCountryFromLocale() async {
    try {
      final locale = Platform.localeName; // ex: "fr_CI", "en_SN"

      if (locale.contains('_')) {
        final countryCode = locale.split('_')[1].toUpperCase();
        return countryCode;
      }

      return null;
    } catch (e) {
      print('⚠️ Erreur détection Locale: $e');
      return null;
    }
  }

  /// Vérifie si le pays est supporté par l'application
  static bool _isSupported(String countryCode) {
    const supportedCountries = [
      'CI',
      'CM',
      'SN',
      'ML',
      'BF',
      'GN',
      'TG',
      'BJ',
      'NE',
      'CG',
      'GA',
      'TD',
      'RU',
    ];
    return supportedCountries.contains(countryCode.toUpperCase());
  }

  /// Obtient les infos complètes du pays (code + indicatif)
  static Future<Map<String, String>> getCountryInfo() async {
    final countryCode = await detectCountry();
    final dialCodes = {
      'CI': '+225',
      'CM': '+237',
      'SN': '+221',
      'ML': '+223',
      'BF': '+226',
      'GN': '+224',
      'TG': '+228',
      'BJ': '+229',
      'NE': '+227',
      'CG': '+242',
      'GA': '+241',
      'TD': '+235',
      'RU': '+7',
    };

    return {
      'countryCode': countryCode,
      'dialCode': dialCodes[countryCode] ?? '+225',
    };
  }

  /// Cache le dernier pays détecté
  static String? _cachedCountry;

  /// Obtient le pays avec cache
  static Future<String> getCountryWithCache() async {
    if (_cachedCountry != null) {
      return _cachedCountry!;
    }

    _cachedCountry = await detectCountry();
    return _cachedCountry!;
  }

  /// Réinitialise le cache
  static void clearCache() {
    _cachedCountry = null;
  }
}

/// 🎨 Helper pour tester différents pays facilement
class CountryMockHelper {
  /// Teste un pays spécifique (à utiliser dans les tests)
  static String testCountry = 'SN';

  /// Liste des pays disponibles pour les tests
  static const availableCountries = {
    'CI': {'name': 'Côte d\'Ivoire', 'dial': '+225', 'flag': '🇨🇮'},
    'SN': {'name': 'Sénégal', 'dial': '+221', 'flag': '🇸🇳'},
    'ML': {'name': 'Mali', 'dial': '+223', 'flag': '🇲🇱'},
    'CM': {'name': 'Cameroun', 'dial': '+237', 'flag': '🇨🇲'},
    'BF': {'name': 'Burkina Faso', 'dial': '+226', 'flag': '🇧🇫'},
    'GN': {'name': 'Guinée', 'dial': '+224', 'flag': '🇬🇳'},
    'TG': {'name': 'Togo', 'dial': '+228', 'flag': '🇹🇬'},
    'BJ': {'name': 'Bénin', 'dial': '+229', 'flag': '🇧🇯'},
    'NE': {'name': 'Niger', 'dial': '+227', 'flag': '🇳🇪'},
    'CG': {'name': 'Congo', 'dial': '+242', 'flag': '🇨🇬'},
    'GA': {'name': 'Gabon', 'dial': '+241', 'flag': '🇬🇦'},
    'TD': {'name': 'Tchad', 'dial': '+235', 'flag': '🇹🇩'},
  };

  /// Obtient le nom complet du pays mock
  static String getMockCountryName() {
    final country =
        availableCountries[CountryDetectionService.MOCK_COUNTRY_FOR_EMULATOR];
    return country?['name'] ?? 'Inconnu';
  }

  /// Obtient le drapeau du pays mock
  static String getMockCountryFlag() {
    final country =
        availableCountries[CountryDetectionService.MOCK_COUNTRY_FOR_EMULATOR];
    return country?['flag'] ?? '🌍';
  }
}
