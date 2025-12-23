/// Configuration de l'API
///
/// Contient toutes les configurations pour se connecter à l'API backend
library;

import 'package:flutter/foundation.dart';
import 'dart:io' show Platform;

class ApiConfig {
  // ==================== URLs ====================

  /// URL de base selon l'environnement et la plateforme
  static String get baseUrl {
    // URL définie par variable d'environnement (prioritaire)
    final fromEnv = String.fromEnvironment('API_BASE_URL');
    if (fromEnv.isNotEmpty) {
      return fromEnv;
    }

    // Sinon, utiliser l'URL de développement adaptée à la plateforme
    if (kReleaseMode) {
      return _prodBaseUrl;
    } else {
      return _getDevBaseUrl();
    }
  }

  /// Détermine l'URL de développement en fonction de la plateforme
  static String _getDevBaseUrl() {
    if (kIsWeb) {
      // Flutter Web - utiliser localhost
      return 'http://localhost:8000';
    } else {
      // Flutter Mobile
      if (Platform.isAndroid) {
        // Émulateur Android - utiliser l'adresse spéciale
        // return 'http://192.168.88.107:8000';
        return 'http://10.0.2.2:8000';
      } else if (Platform.isIOS) {
        // Simulateur iOS - localhost fonctionne
        return 'http://localhost:8000';
      } else {
        // Autres plateformes (macOS, Linux, Windows)
        return 'http://localhost:8000';
      }
    }
  }

  // URLs par environnement
  static const String _stagingBaseUrl = 'https://staging-api.rubitransfer.com';
  static const String _prodBaseUrl = 'https://api.rubitransfer.com';

  /// Préfixe API
  static const String apiPrefix = '/api';

  /// Version API (à NE PAS ajouter ici, elle est déjà dans ApiEndpoints)
  /// static const String apiVersion = '/v1'; // ← À SUPPRIMER

  /// URL complète SANS version (la version est dans les endpoints)
  static String get fullBaseUrl =>
      '$baseUrl$apiPrefix'; // ← Supprimer $apiVersion

  /// URL pour les pages web (utilisée par WebAuthHelper)
  static String get webBaseUrl =>
      '$baseUrl$apiPrefix/v1/web'; // ← Version fixe ici

  // ==================== Timeouts ====================

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // ==================== Retry ====================

  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 1);

  // ==================== Headers ====================

  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // ==================== Token ====================

  static const String authHeaderKey = 'Authorization';
  static const String authTokenPrefix = 'Bearer';

  // ==================== Cache ====================

  static const bool enableCache = true;
  static const Duration cacheMaxAge = Duration(minutes: 5);

  // ==================== Security ====================

  /// Activer le certificate pinning (production uniquement)
  static const bool enableCertificatePinning = false;

  /// Certificats à épingler (SHA256)
  static const List<String> pinnedCertificates = [
    // Ajouter les certificats en production
  ];

  // ==================== Logging ====================

  /// Activer les logs détaillés (désactivé en production)
  static bool get enableLogging => !isProduction;

  /// Log des corps de requête/réponse
  static bool get logRequestBody => !isProduction;
  static bool get logResponseBody => !isProduction;

  // ==================== Environment ====================

  static bool get isDevelopment => !isStaging && !isProduction;
  static bool get isStaging => baseUrl == _stagingBaseUrl;
  static bool get isProduction => baseUrl == _prodBaseUrl || kReleaseMode;

  static String get environmentName {
    if (isProduction) return 'Production';
    if (isStaging) return 'Staging';
    if (isDevelopment) return 'Development';
    return 'Unknown';
  }

  /// Détails de la plateforme pour le débogage
  static String get platformInfo {
    if (kIsWeb) return 'Web';
    if (Platform.isAndroid) return 'Android';
    if (Platform.isIOS) return 'iOS';
    if (Platform.isMacOS) return 'macOS';
    if (Platform.isLinux) return 'Linux';
    if (Platform.isWindows) return 'Windows';
    return 'Unknown';
  }

  /// Informations de configuration pour le débogage
  static void printConfig() {
    print('''
🌐 ApiConfig:
   Mode: ${kReleaseMode ? 'Release' : 'Debug'}
   Platform: $platformInfo
   Environment: $environmentName
   Base URL: $baseUrl
   Full Base URL: $fullBaseUrl
   Web Base URL: $webBaseUrl
''');
  }
}
