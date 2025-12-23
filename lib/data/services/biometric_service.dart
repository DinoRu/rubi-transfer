/// Service d'authentification biométrique
///
/// Gère l'authentification par empreinte digitale / Face ID
library;

import 'package:local_auth/local_auth.dart';
import 'package:logger/logger.dart';

import '../../core/storage/secure_storage.dart';

class BiometricService {
  static final BiometricService _instance = BiometricService._internal();
  factory BiometricService() => _instance;

  final LocalAuthentication _localAuth = LocalAuthentication();
  final SecureStorage _storage = SecureStorage();
  final Logger _logger = Logger();

  BiometricService._internal();

  // ==================== Availability ====================

  /// Vérifier si la biométrie est disponible sur l'appareil
  Future<bool> isAvailable() async {
    try {
      final bool canCheckBiometrics = await _localAuth.canCheckBiometrics;
      final bool isDeviceSupported = await _localAuth.isDeviceSupported();

      _logger.d('📱 Biometric availability:');
      _logger.d('  - Can check biometrics: $canCheckBiometrics');
      _logger.d('  - Device supported: $isDeviceSupported');

      return canCheckBiometrics && isDeviceSupported;
    } catch (e) {
      _logger.e('❌ Error checking biometric availability: $e');
      return false;
    }
  }

  /// Obtenir les types de biométrie disponibles
  Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      final List<BiometricType> availableBiometrics = await _localAuth
          .getAvailableBiometrics();

      _logger.d('📱 Available biometrics: $availableBiometrics');

      return availableBiometrics;
    } catch (e) {
      _logger.e('❌ Error getting available biometrics: $e');
      return [];
    }
  }

  /// Vérifier si la biométrie est activée par l'utilisateur
  Future<bool> isEnabled() async {
    return await _storage.isBiometricEnabled();
  }

  /// Obtenir le nom du type de biométrie
  Future<String> getBiometricTypeName() async {
    final biometrics = await getAvailableBiometrics();

    if (biometrics.contains(BiometricType.face)) {
      return 'Face ID';
    } else if (biometrics.contains(BiometricType.fingerprint)) {
      return 'Empreinte digitale';
    } else if (biometrics.contains(BiometricType.iris)) {
      return 'Reconnaissance iris';
    } else if (biometrics.contains(BiometricType.strong)) {
      return 'Biométrie forte';
    } else if (biometrics.contains(BiometricType.weak)) {
      return 'Biométrie faible';
    }

    return 'Biométrie';
  }

  // ==================== Authentication ====================

  /// Authentifier avec la biométrie
  Future<bool> authenticate({
    String localizedReason = 'Veuillez vous authentifier pour continuer',
    bool useErrorDialogs = true,
    bool stickyAuth = true,
  }) async {
    try {
      _logger.d('🔐 Starting biometric authentication...');

      // Vérifier si disponible
      final isAvail = await isAvailable();
      if (!isAvail) {
        _logger.w('⚠️ Biometric not available');
        return false;
      }

      // Vérifier si activé
      final isEnabledBiometric = await isEnabled();
      if (!isEnabledBiometric) {
        _logger.w('⚠️ Biometric not enabled by user');
        return false;
      }

      // Authentifier
      final bool authenticated = await _localAuth.authenticate(
        localizedReason: localizedReason,
        // options: AuthenticationOptions(
        //   useErrorDialogs: useErrorDialogs,
        //   stickyAuth: stickyAuth,
        //   biometricOnly: true,
        // ),
      );

      if (authenticated) {
        _logger.i('✅ Biometric authentication successful');
      } else {
        _logger.w('❌ Biometric authentication failed');
      }

      return authenticated;
    } catch (e) {
      _logger.e('❌ Error during biometric authentication: $e');
      return false;
    }
  }

  /// Authentifier pour le login
  Future<bool> authenticateForLogin() async {
    return await authenticate(
      localizedReason: 'Authentifiez-vous pour vous connecter',
      useErrorDialogs: true,
      stickyAuth: true,
    );
  }

  /// Authentifier pour une transaction
  Future<bool> authenticateForTransaction() async {
    return await authenticate(
      localizedReason: 'Authentifiez-vous pour confirmer la transaction',
      useErrorDialogs: true,
      stickyAuth: true,
    );
  }

  /// Authentifier pour les paramètres
  Future<bool> authenticateForSettings() async {
    return await authenticate(
      localizedReason: 'Authentifiez-vous pour modifier les paramètres',
      useErrorDialogs: true,
      stickyAuth: false,
    );
  }

  // ==================== Enable/Disable ====================

  /// Activer l'authentification biométrique
  Future<void> enable() async {
    try {
      // Vérifier la disponibilité
      final isAvail = await isAvailable();
      if (!isAvail) {
        throw Exception('La biométrie n\'est pas disponible sur cet appareil');
      }

      // Demander l'authentification pour activer
      final authenticated = await authenticate(
        localizedReason: 'Authentifiez-vous pour activer la biométrie',
      );

      if (!authenticated) {
        throw Exception('Authentification échouée');
      }

      // Sauvegarder la préférence
      await _storage.setBiometricEnabled(true);

      _logger.i('✅ Biometric authentication enabled');
    } catch (e) {
      _logger.e('❌ Error enabling biometric: $e');
      rethrow;
    }
  }

  /// Désactiver l'authentification biométrique
  Future<void> disable() async {
    try {
      await _storage.setBiometricEnabled(false);
      _logger.i('✅ Biometric authentication disabled');
    } catch (e) {
      _logger.e('❌ Error disabling biometric: $e');
      rethrow;
    }
  }

  // ==================== Credentials Storage ====================

  /// Sauvegarder les credentials pour la biométrie
  /// (Pour permettre le login automatique après biométrie)
  Future<void> saveCredentialsForBiometric({required String email}) async {
    try {
      await _storage.saveUserEmail(email);
      _logger.d('✅ Credentials saved for biometric login');
    } catch (e) {
      _logger.e('❌ Error saving credentials: $e');
    }
  }

  /// Récupérer les credentials sauvegardés
  Future<String?> getSavedEmail() async {
    try {
      return await _storage.getUserEmail();
    } catch (e) {
      _logger.e('❌ Error getting saved email: $e');
      return null;
    }
  }

  /// Supprimer les credentials sauvegardés
  Future<void> clearSavedCredentials() async {
    try {
      await _storage.clearUserData();
      _logger.d('✅ Saved credentials cleared');
    } catch (e) {
      _logger.e('❌ Error clearing credentials: $e');
    }
  }

  // ==================== Utilities ====================

  /// Arrêter l'authentification en cours
  Future<void> stopAuthentication() async {
    try {
      await _localAuth.stopAuthentication();
      _logger.d('⏹️ Biometric authentication stopped');
    } catch (e) {
      _logger.e('❌ Error stopping authentication: $e');
    }
  }
}
