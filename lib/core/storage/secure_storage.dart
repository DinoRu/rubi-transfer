/// Stockage sécurisé pour les tokens et données sensibles
///
/// Utilise flutter_secure_storage pour encryption automatique
library;

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logger/logger.dart';

import '../exceptions/app_exception.dart';

/// Clés de stockage
class StorageKeys {
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String userId = 'user_id';
  static const String userEmail = 'user_email';
  static const String _keyUserPhone = 'user_phone';
  static const String _keyUserCountryCode = 'user_country_code';
  static const String biometricEnabled = 'biometric_enabled';
  static const String rememberMe = 'remember_me';
}

/// Service de stockage sécurisé
class SecureStorage {
  static final SecureStorage _instance = SecureStorage._internal();
  factory SecureStorage() => _instance;

  late final FlutterSecureStorage _storage;
  late final Logger _logger;

  SecureStorage._internal() {
    _logger = Logger();

    // Configuration du stockage sécurisé
    const androidOptions = AndroidOptions(encryptedSharedPreferences: true);

    const iosOptions = IOSOptions(
      accessibility: KeychainAccessibility.first_unlock,
    );

    _storage = const FlutterSecureStorage(
      aOptions: androidOptions,
      iOptions: iosOptions,
    );
  }

  // ==================== Tokens ====================

  /// Sauvegarder le token d'accès
  Future<void> saveAccessToken(String token) async {
    try {
      await _storage.write(key: StorageKeys.accessToken, value: token);
      _logger.d('✅ Access token saved');
    } catch (e) {
      _logger.e('❌ Error saving access token: $e');
      throw const StorageException(
        message: 'Erreur lors de la sauvegarde du token',
        code: 'SAVE_TOKEN_ERROR',
      );
    }
  }

  /// Récupérer le token d'accès
  Future<String?> getAccessToken() async {
    try {
      return await _storage.read(key: StorageKeys.accessToken);
    } catch (e) {
      _logger.e('❌ Error reading access token: $e');
      return null;
    }
  }

  /// Sauvegarder le refresh token
  Future<void> saveRefreshToken(String token) async {
    try {
      await _storage.write(key: StorageKeys.refreshToken, value: token);
      _logger.d('✅ Refresh token saved');
    } catch (e) {
      _logger.e('❌ Error saving refresh token: $e');
      throw const StorageException(
        message: 'Erreur lors de la sauvegarde du refresh token',
        code: 'SAVE_REFRESH_TOKEN_ERROR',
      );
    }
  }

  /// Récupérer le refresh token
  Future<String?> getRefreshToken() async {
    try {
      return await _storage.read(key: StorageKeys.refreshToken);
    } catch (e) {
      _logger.e('❌ Error reading refresh token: $e');
      return null;
    }
  }

  /// Sauvegarder les tokens (access + refresh)
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await Future.wait([
      saveAccessToken(accessToken),
      saveRefreshToken(refreshToken),
    ]);
  }

  /// Supprimer les tokens
  Future<void> clearTokens() async {
    try {
      await Future.wait([
        _storage.delete(key: StorageKeys.accessToken),
        _storage.delete(key: StorageKeys.refreshToken),
      ]);
      _logger.d('✅ Tokens cleared');
    } catch (e) {
      _logger.e('❌ Error clearing tokens: $e');
    }
  }

  /// Vérifier si l'utilisateur est connecté
  Future<bool> isLoggedIn() async {
    final accessToken = await getAccessToken();
    return accessToken != null && accessToken.isNotEmpty;
  }

  // ==================== User Data ====================

  /// Sauvegarder l'ID utilisateur
  Future<void> saveUserId(String userId) async {
    try {
      await _storage.write(key: StorageKeys.userId, value: userId.toString());
    } catch (e) {
      _logger.e('❌ Error saving user ID: $e');
    }
  }

  /// Récupérer l'ID utilisateur
  Future<String?> getUserId() async {
    try {
      final value = await _storage.read(key: StorageKeys.userId);
      return value?.toString();
    } catch (e) {
      _logger.e('❌ Error reading user ID: $e');
      return null;
    }
  }

  /// Sauvegarder l'email utilisateur
  Future<void> saveUserEmail(String email) async {
    try {
      await _storage.write(key: StorageKeys.userEmail, value: email);
    } catch (e) {
      _logger.e('❌ Error saving user email: $e');
    }
  }

  /// Récupérer l'email utilisateur
  Future<String?> getUserEmail() async {
    try {
      return await _storage.read(key: StorageKeys.userEmail);
    } catch (e) {
      _logger.e('❌ Error reading user email: $e');
      return null;
    }
  }

  // ==================== Settings ====================

  /// Activer/désactiver la biométrie
  Future<void> setBiometricEnabled(bool enabled) async {
    try {
      await _storage.write(
        key: StorageKeys.biometricEnabled,
        value: enabled.toString(),
      );
    } catch (e) {
      _logger.e('❌ Error saving biometric setting: $e');
    }
  }

  /// Vérifier si la biométrie est activée
  Future<bool> isBiometricEnabled() async {
    try {
      final value = await _storage.read(key: StorageKeys.biometricEnabled);
      return value == 'true';
    } catch (e) {
      _logger.e('❌ Error reading biometric setting: $e');
      return false;
    }
  }

  /// Activer/désactiver "Se souvenir de moi"
  Future<void> setRememberMe(bool remember) async {
    try {
      await _storage.write(
        key: StorageKeys.rememberMe,
        value: remember.toString(),
      );
    } catch (e) {
      _logger.e('❌ Error saving remember me setting: $e');
    }
  }

  /// Vérifier si "Se souvenir de moi" est activé
  Future<bool> isRememberMeEnabled() async {
    try {
      final value = await _storage.read(key: StorageKeys.rememberMe);
      return value == 'true';
    } catch (e) {
      _logger.e('❌ Error reading remember me setting: $e');
      return false;
    }
  }

  /// Sauvegarder le numéro de téléphone de l'utilisateur
  Future<void> saveUserPhone(String countryCode, String phone) async {
    await _storage.write(
      key: StorageKeys._keyUserCountryCode,
      value: countryCode,
    );
    await _storage.write(key: StorageKeys._keyUserPhone, value: phone);
  }

  /// Récupérer le numéro de téléphone
  Future<String?> getUserPhone() async {
    return await _storage.read(key: StorageKeys._keyUserPhone);
  }

  /// Récupérer le code pays
  Future<String?> getUserCountryCode() async {
    return await _storage.read(key: StorageKeys._keyUserCountryCode);
  }

  /// Supprimer le numéro de téléphone
  Future<void> deleteUserPhone() async {
    await _storage.delete(key: StorageKeys._keyUserPhone);
    await _storage.delete(key: StorageKeys._keyUserCountryCode);
  }

  /// Vérifier si l'utilisateur s'est déjà connecté (a un numéro enregistré)
  Future<bool> hasLoggedInBefore() async {
    final phone = await getUserPhone();
    return phone != null;
  }

  // ==================== Cleanup ====================

  /// Supprimer toutes les données
  Future<void> clearAll() async {
    try {
      await _storage.deleteAll();
      _logger.d('✅ All data cleared');
    } catch (e) {
      _logger.e('❌ Error clearing all data: $e');
    }
  }

  Future<void> deleteAccessToken() async {
    try {
      await _storage.delete(key: StorageKeys.accessToken);
      _logger.d('✅ Access token deleted');
    } catch (e) {
      _logger.e('❌ Error deleting access token: $e');
    }
  }

  Future<void> deleteRefreshToken() async {
    try {
      await _storage.delete(key: StorageKeys.refreshToken);
      _logger.d('✅ Refresh token deleted');
    } catch (e) {
      _logger.e('❌ Error deleting refresh token: $e');
    }
  }

  Future<void> deleteUserId() async {
    try {
      await _storage.delete(key: StorageKeys.userId);
      _logger.d('✅ User ID deleted');
    } catch (e) {
      _logger.e('❌ Error deleting user ID: $e');
    }
  }

  Future<void> deleteUserEmail() async {
    try {
      await _storage.delete(key: StorageKeys.userEmail);
      _logger.d('✅ User email deleted');
    } catch (e) {
      _logger.e('❌ Error deleting user email: $e');
    }
  }

  /// Supprimer les données utilisateur mais garder les settings
  Future<void> clearUserData() async {
    try {
      await Future.wait([
        clearTokens(),
        _storage.delete(key: StorageKeys.userId),
        _storage.delete(key: StorageKeys.userEmail),
      ]);
      _logger.d('✅ User data cleared');
    } catch (e) {
      _logger.e('❌ Error clearing user data: $e');
    }
  }

  // ==================== Generic ====================

  /// Écrire une valeur
  Future<void> write(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } catch (e) {
      _logger.e('❌ Error writing $key: $e');
      throw StorageException(
        message: 'Erreur lors de l\'écriture de $key',
        code: 'WRITE_ERROR',
      );
    }
  }

  /// Lire une valeur
  Future<String?> read(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (e) {
      _logger.e('❌ Error reading $key: $e');
      return null;
    }
  }

  /// Supprimer une valeur
  Future<void> delete(String key) async {
    try {
      await _storage.delete(key: key);
    } catch (e) {
      _logger.e('❌ Error deleting $key: $e');
    }
  }
}
