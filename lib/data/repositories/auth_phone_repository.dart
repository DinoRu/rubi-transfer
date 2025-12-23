/// Repository pour l'authentification par téléphone
///
/// Gère toutes les opérations avec l'API d'authentification phone/PIN/OTP
library;

import 'package:logger/logger.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_endpoints.dart';
import '../../core/api/api_response.dart';
import '../../core/exceptions/app_exception.dart';
import '../../core/storage/secure_storage.dart';
import '../models/auth_phone_models.dart';

class AuthPhoneRepository {
  final ApiClient _apiClient;
  final SecureStorage _storage;
  final Logger _logger;

  AuthPhoneRepository({ApiClient? apiClient, SecureStorage? storage})
    : _apiClient = apiClient ?? ApiClient(),
      _storage = storage ?? SecureStorage(),
      _logger = Logger();

  // ==================== Phone Check ====================

  /// Vérifier si un numéro de téléphone est disponible
  Future<PhoneCheckResponse> checkPhone(
    String phone,
    String countryCode,
  ) async {
    try {
      _logger.d('📞 Checking phone: $phone ($countryCode)');

      final response = await _apiClient.post(
        '${ApiEndpoints.auth}/phone/check',
        data: PhoneCheckRequest(
          phone: phone,
          countryCode: countryCode,
        ).toJson(),
      );

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => PhoneCheckResponse.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      _logger.i('✅ Phone check completed');
      return apiResponse.data!;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error checking phone', error: e, stackTrace: stackTrace);
      throw ApiException(
        message: 'Erreur lors de la vérification du numéro',
        originalError: e,
      );
    }
  }

  // ==================== OTP Operations ====================

  /// Envoyer un code OTP par SMS
  Future<OTPSendResponse> sendOTP(String phone, String purpose) async {
    try {
      _logger.d('📲 Sending OTP to: $phone (purpose: $purpose)');

      final response = await _apiClient.post(
        '${ApiEndpoints.auth}/phone/send-otp',
        data: OTPSendRequest(phone: phone, purpose: purpose).toJson(),
      );

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => OTPSendResponse.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      _logger.i('✅ OTP sent successfully');
      return apiResponse.data!;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error sending OTP', error: e, stackTrace: stackTrace);
      throw ApiException(
        message: 'Erreur lors de l\'envoi du code',
        originalError: e,
      );
    }
  }

  /// Vérifier un code OTP
  Future<OTPVerifyResponse> verifyOTP(String otpId, String code) async {
    try {
      _logger.d('🔐 Verifying OTP: $otpId');

      final response = await _apiClient.post(
        '${ApiEndpoints.auth}/phone/verify-otp',
        data: OTPVerifyRequest(otpId: otpId, code: code).toJson(),
      );

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => OTPVerifyResponse.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      _logger.i('✅ OTP verified successfully');
      return apiResponse.data!;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error verifying OTP', error: e, stackTrace: stackTrace);
      throw ApiException(
        message: 'Erreur lors de la vérification du code',
        originalError: e,
      );
    }
  }

  // ==================== Registration ====================

  /// S'inscrire avec un numéro de téléphone
  Future<PhoneRegisterResponse> register(PhoneRegisterRequest request) async {
    try {
      _logger.d(
        '📝 Registering user: ${request.firstName} ${request.lastName}',
      );

      final response = await _apiClient.post(
        '${ApiEndpoints.auth}/phone/register',
        data: request.toJson(),
      );

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => PhoneRegisterResponse.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Sauvegarder les tokens
      final tokens = apiResponse.data!.tokens;
      await _saveTokens(tokens);

      // Sauvegarder les infos utilisateur
      await _saveUserInfo(apiResponse.data!.user);

      _logger.i('✅ Registration successful');
      return apiResponse.data!;
    } on ValidationException {
      rethrow;
    } on ConflictException {
      rethrow;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error during registration',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de l\'inscription',
        originalError: e,
      );
    }
  }

  // ==================== Login ====================

  /// Se connecter avec téléphone + PIN
  Future<PhoneLoginResponse> login(String phone, String pin) async {
    try {
      _logger.d('🔑 Login attempt for: $phone');

      final response = await _apiClient.post(
        '${ApiEndpoints.auth}/phone/login',
        data: PhoneLoginRequest(phone: phone, pin: pin).toJson(),
      );

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => PhoneLoginResponse.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Sauvegarder les tokens
      final tokens = apiResponse.data!.tokens;
      await _saveTokens(tokens);

      // Sauvegarder les infos utilisateur
      await _saveUserInfo(apiResponse.data!.user);

      _logger.i('✅ Login successful');
      return apiResponse.data!;
    } on UnauthorizedException {
      rethrow;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error during login', error: e, stackTrace: stackTrace);
      throw ApiException(
        message: 'Erreur lors de la connexion',
        originalError: e,
      );
    }
  }

  /// Se connecter avec OTP (si PIN oublié)
  Future<OTPSendResponse> requestLoginOTP(String phone) async {
    try {
      _logger.d('📲 Requesting login OTP for: $phone');

      final response = await _apiClient.post(
        '${ApiEndpoints.auth}/phone/login/otp',
        data: {'phone': phone},
      );

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => OTPSendResponse.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      _logger.i('✅ Login OTP sent');
      return apiResponse.data!;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error requesting login OTP',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la demande de code',
        originalError: e,
      );
    }
  }

  /// Vérifier l'OTP de connexion et se connecter
  Future<PhoneLoginResponse> verifyLoginOTP(String otpId, String code) async {
    try {
      _logger.d('🔐 Verifying login OTP: $otpId');

      final response = await _apiClient.post(
        '${ApiEndpoints.auth}/phone/login/otp/verify',
        data: OTPVerifyRequest(otpId: otpId, code: code).toJson(),
      );

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => PhoneLoginResponse.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Sauvegarder les tokens
      final tokens = apiResponse.data!.tokens;
      await _saveTokens(tokens);

      // Sauvegarder les infos utilisateur
      await _saveUserInfo(apiResponse.data!.user);

      _logger.i('✅ Login with OTP successful');
      return apiResponse.data!;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error verifying login OTP',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la vérification du code',
        originalError: e,
      );
    }
  }

  // ==================== PIN Reset ====================

  /// Demander une réinitialisation de PIN
  Future<OTPSendResponse> requestPINReset(String phone) async {
    try {
      _logger.d('🔐 Requesting PIN reset for: $phone');

      final response = await _apiClient.post(
        '${ApiEndpoints.auth}/phone/pin/reset',
        data: PINResetRequest(phone: phone).toJson(),
      );

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => OTPSendResponse.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      _logger.i('✅ PIN reset OTP sent');
      return apiResponse.data!;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error requesting PIN reset',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la demande de réinitialisation',
        originalError: e,
      );
    }
  }

  /// Confirmer la réinitialisation avec un nouveau PIN
  Future<void> confirmPINReset(String phoneToken, String newPin) async {
    try {
      _logger.d('🔐 Confirming PIN reset');

      final response = await _apiClient.post(
        '${ApiEndpoints.auth}/phone/pin/reset/confirm',
        data: PINResetConfirmRequest(
          phoneToken: phoneToken,
          newPin: newPin,
        ).toJson(),
      );

      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      _logger.i('✅ PIN reset successful');
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error confirming PIN reset',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la réinitialisation du PIN',
        originalError: e,
      );
    }
  }

  // ==================== Logout ====================

  /// Se déconnecter
  Future<void> logout() async {
    try {
      _logger.d('👋 Logging out');

      // Appeler l'API de déconnexion (optionnel)
      try {
        await _apiClient.post('${ApiEndpoints.auth}/logout');
      } catch (e) {
        _logger.w('⚠️ Logout API call failed: $e');
        // Ne pas bloquer la déconnexion si l'API échoue
      }

      // Supprimer les données locales
      await _clearLocalData();

      _logger.i('✅ Logout successful');
    } catch (e, stackTrace) {
      _logger.e('❌ Error during logout', error: e, stackTrace: stackTrace);
      // Forcer la suppression des données même en cas d'erreur
      await _clearLocalData();
    }
  }

  // ==================== Helpers ====================

  /// Vérifier si l'utilisateur est connecté
  Future<bool> isLoggedIn() async {
    try {
      final accessToken = await _storage.getAccessToken();
      return accessToken != null && accessToken.isNotEmpty;
    } catch (e) {
      _logger.w('⚠️ Error checking login status: $e');
      return false;
    }
  }

  /// Récupérer l'utilisateur actuel depuis le stockage local
  Future<UserPhoneModel?> getCurrentUserFromStorage() async {
    try {
      final userId = await _storage.getUserId();
      final phone = await _storage.getUserPhone();
      final firstName = await _storage.getUserFirstName();
      final lastName = await _storage.getUserLastName();
      final countryCode = await _storage.getUserCountryCode();

      if (userId == null ||
          phone == null ||
          firstName == null ||
          lastName == null ||
          countryCode == null) {
        return null;
      }

      return UserPhoneModel(
        id: userId,
        phone: phone,
        phoneVerified: true,
        firstName: firstName,
        lastName: lastName,
        countryCode: countryCode,
        createdAt: DateTime.now(),
      );
    } catch (e) {
      _logger.w('⚠️ Error getting user from storage: $e');
      return null;
    }
  }

  /// Récupérer l'utilisateur actuel depuis l'API
  Future<UserPhoneModel> getCurrentUser() async {
    try {
      _logger.d('👤 Fetching current user');

      final response = await _apiClient.get('${ApiEndpoints.users}/me');

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => UserPhoneModel.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Mettre à jour le stockage local
      await _saveUserInfo(apiResponse.data!);

      _logger.i('✅ Current user fetched');
      return apiResponse.data!;
    } on UnauthorizedException {
      rethrow;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching current user',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la récupération de l\'utilisateur',
        originalError: e,
      );
    }
  }

  /// Rafraîchir le token
  Future<TokenResponse> refreshToken() async {
    try {
      _logger.d('🔄 Refreshing token');

      final refreshToken = await _storage.getRefreshToken();
      if (refreshToken == null) {
        throw UnauthorizedException(message: 'No refresh token available');
      }

      final response = await _apiClient.post(
        '${ApiEndpoints.auth}/refresh',
        data: {'refresh_token': refreshToken},
      );

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => TokenResponse.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Sauvegarder les nouveaux tokens
      await _saveTokens(apiResponse.data!);

      _logger.i('✅ Token refreshed');
      return apiResponse.data!;
    } on UnauthorizedException {
      rethrow;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error refreshing token', error: e, stackTrace: stackTrace);
      throw UnauthorizedException(
        message: 'Session expirée. Veuillez vous reconnecter.',
      );
    }
  }

  // ==================== Private Helpers ====================

  /// Sauvegarder les tokens
  Future<void> _saveTokens(TokenResponse tokens) async {
    await _storage.saveAccessToken(tokens.accessToken);
    await _storage.saveRefreshToken(tokens.refreshToken);
    _logger.d('💾 Tokens saved');
  }

  /// Sauvegarder les informations utilisateur
  Future<void> _saveUserInfo(UserPhoneModel user) async {
    await _storage.saveUserId(user.id);
    await _storage.saveUserPhone(user.phone, user.countryCode);
    await _storage.saveUserFirstName(user.firstName);
    await _storage.saveUserLastName(user.lastName);
    await _storage.saveUserEmail(user.email ?? '');
    await _storage.saveUserCountryCode(user.countryCode);
    _logger.d('💾 User info saved');
  }

  /// Supprimer toutes les données locales
  Future<void> _clearLocalData() async {
    await _storage.deleteAccessToken();
    await _storage.deleteRefreshToken();
    await _storage.deleteUserId();
    await _storage.deleteUserPhone();
    await _storage.deleteUserFirstName();
    await _storage.deleteUserLastName();
    await _storage.deleteUserEmail();
    await _storage.deleteUserCountryCode();
    _logger.d('🗑️ Local data cleared');
  }
}

// ==================== Extensions pour SecureStorage ====================

extension AuthPhoneStorageExtensions on SecureStorage {
  // Phone
  Future<String?> getUserPhone() => read('user_phone');
  Future<void> saveUserPhone(String phone) => write('user_phone', phone);
  Future<void> deleteUserPhone() => delete('user_phone');

  // First Name
  Future<String?> getUserFirstName() => read('user_first_name');
  Future<void> saveUserFirstName(String name) => write('user_first_name', name);
  Future<void> deleteUserFirstName() => delete('user_first_name');

  // Last Name
  Future<String?> getUserLastName() => read('user_last_name');
  Future<void> saveUserLastName(String name) => write('user_last_name', name);
  Future<void> deleteUserLastName() => delete('user_last_name');

  // Country Code
  Future<String?> getUserCountryCode() => read('user_country_code');
  Future<void> saveUserCountryCode(String code) =>
      write('user_country_code', code);
  Future<void> deleteUserCountryCode() => delete('user_country_code');
}
