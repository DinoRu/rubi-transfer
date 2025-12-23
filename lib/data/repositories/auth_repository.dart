import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_endpoints.dart';
import '../../core/api/api_response.dart';
import '../../core/exceptions/app_exception.dart';
import '../../core/storage/secure_storage.dart';

import '../models/auth_model.dart';
import '../models/user_model.dart';

class AuthRepository {
  final ApiClient _apiClient;
  final SecureStorage _storage;
  final Logger _logger;

  AuthRepository({ApiClient? apiClient, SecureStorage? storage})
    : _apiClient = apiClient ?? ApiClient(),
      _storage = storage ?? SecureStorage(),
      _logger = Logger();

  // ---------------------------------------------------------------------------
  // LOGIN
  // ---------------------------------------------------------------------------
  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      _logger.d('🔐 Login attempt for: $email');

      final request = LoginRequest(email: email, password: password);

      final response = await _apiClient.post(
        ApiEndpoints.login,
        data: request.toJson(),
      );

      final apiResponse = ApiResponse<AuthResponse>.fromJson(
        response.data,
        (json) => AuthResponse.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw AuthException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      final authResponse = apiResponse.data!;

      // Save tokens
      await _storage.saveTokens(
        accessToken: authResponse.tokens.accessToken,
        refreshToken: authResponse.tokens.refreshToken,
      );

      // Save user basic info
      await _storage.saveUserId(authResponse.user.id);
      await _storage.saveUserEmail(authResponse.user.email ?? '');

      _logger.i('✅ Login successful for: $email');

      return authResponse;
    } catch (e, stack) {
      _logger.e('❌ Login error', error: e, stackTrace: stack);
      throw AuthException(
        message: 'Erreur lors de la connexion',
        code: 'LOGIN_ERROR',
      );
    }
  }

  // ---------------------------------------------------------------------------
  // REGISTER
  // ---------------------------------------------------------------------------
  Future<AuthResponse> register({
    required String email,
    required String password,
    required String fullName,
    String? phone,
    String preferredLanguage = 'fr',
  }) async {
    try {
      _logger.d('📝 Register attempt for: $email');

      final request = RegisterRequest(
        email: email,
        password: password,
        fullName: fullName,
        phone: phone,
        preferredLanguage: preferredLanguage,
      );

      final response = await _apiClient.post(
        ApiEndpoints.register,
        data: request.toJson(),
      );

      final apiResponse = ApiResponse<AuthResponse>.fromJson(
        response.data,
        (json) => AuthResponse.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw AuthException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      final authResponse = apiResponse.data!;

      await _storage.saveTokens(
        accessToken: authResponse.tokens.accessToken,
        refreshToken: authResponse.tokens.refreshToken,
      );

      await _storage.saveUserId(authResponse.user.id);
      await _storage.saveUserEmail(authResponse.user.email ?? "");

      _logger.i('✅ Register successful for: $email');

      return authResponse;
    } catch (e, stack) {
      _logger.e('❌ Register error', error: e, stackTrace: stack);
      throw AuthException(
        message: "Erreur lors de l'inscription",
        code: 'REGISTER_ERROR',
      );
    }
  }

  // ---------------------------------------------------------------------------
  // GET CURRENT USER
  // ---------------------------------------------------------------------------
  Future<UserModel> getCurrentUser() async {
    try {
      _logger.d('👤 Fetching current user');

      final response = await _apiClient.get(ApiEndpoints.me);

      // CORRECTION: Parser la réponse complète d'abord
      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (json) => json as Map<String, dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw AuthException(
          message: apiResponse.message,
          code: apiResponse.errorCode ?? 'GET_USER_FAILED',
        );
      }

      // CORRECTION: Extraire les données utilisateur du champ 'data'
      final userData = apiResponse.data!;
      final user = UserModel.fromJson(userData);

      await _storage.saveUserId(user.id);
      await _storage.saveUserEmail(user.email ?? '');

      _logger.i('✅ Current user fetched: ${user.id}');

      return user;
    } on DioException catch (e) {
      _logger.e('❌ Dio error fetching current user', error: e);
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException(message: 'Session expirée');
      }
      rethrow;
    } catch (e, stack) {
      _logger.e(
        '❌ Unexpected error fetching user',
        error: e,
        stackTrace: stack,
      );
      throw AuthException(
        message: 'Erreur lors de la récupération des informations',
        code: 'GET_CURRENT_USER_ERROR',
      );
    }
  }

  // ---------------------------------------------------------------------------
  // LOGOUT
  // ---------------------------------------------------------------------------
  Future<void> logout() async {
    try {
      _logger.d('👋 Logout attempt');
      await _apiClient.post(ApiEndpoints.logout);
    } catch (_) {}

    await _storage.clearUserData();
    _logger.i('✅ Logout successful');
  }

  // ---------------------------------------------------------------------------
  // REFRESH TOKEN
  // ---------------------------------------------------------------------------
  Future<TokenResponse> refreshToken() async {
    try {
      final refreshToken = await _storage.getRefreshToken();
      if (refreshToken == null) throw const TokenExpiredException();

      final request = RefreshTokenRequest(refreshToken: refreshToken);

      final response = await _apiClient.post(
        ApiEndpoints.refreshToken,
        data: request.toJson(),
      );

      final apiResponse = ApiResponse<TokenResponse>.fromJson(
        response.data,
        (json) => TokenResponse.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw const TokenExpiredException();
      }

      final newTokens = apiResponse.data!;

      await _storage.saveTokens(
        accessToken: newTokens.accessToken,
        refreshToken: newTokens.refreshToken,
      );

      _logger.i('✅ Token refreshed successfully');

      return newTokens;
    } catch (e, stack) {
      _logger.e('❌ Token refresh error', error: e, stackTrace: stack);
      throw const TokenExpiredException();
    }
  }

  // ==================== Session ====================

  /// Vérifier si l'utilisateur est connecté
  Future<bool> isLoggedIn() async {
    return await _storage.isLoggedIn();
  }

  /// Obtenir l'ID de l'utilisateur connecté
  Future<String?> getCurrentUserId() async {
    return await _storage.getUserId();
  }

  /// Obtenir l'email de l'utilisateur connecté
  Future<String?> getCurrentUserEmail() async {
    return await _storage.getUserEmail();
  }

  // ==================== Password ====================

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final request = ChangePasswordRequest(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );

      final response = await _apiClient.post(
        ApiEndpoints.changePassword,
        data: request.toJson(),
      );

      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success) {
        throw AuthException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }
    } catch (e) {
      throw AuthException(
        message: "Erreur lors du changement du mot de passe",
        code: "CHANGE_PASSWORD_ERROR",
      );
    }
  }

  // ==================== Password Reset ====================

  Future<void> resetPassword({required String email}) async {
    try {
      final request = ResetPasswordRequest(email: email);

      final response = await _apiClient.post(
        ApiEndpoints.resetPassword,
        data: request.toJson(),
      );

      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success) {
        throw AuthException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }
    } catch (e) {
      throw AuthException(
        message: "Erreur lors de la réinitialisation du mot de passe",
        code: "RESET_PASSWORD_ERROR",
      );
    }
  }

  // ==================== Email Verification ====================

  Future<void> verifyEmail({required String token}) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.verifyEmail,
        data: {"token": token},
      );

      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success) {
        throw AuthException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }
    } catch (_) {
      throw AuthException(
        message: "Erreur lors de la vérification de l’email",
        code: "VERIFY_EMAIL_ERROR",
      );
    }
  }

  Future<void> resendVerificationEmail({required String email}) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.resendVerification,
        data: {"email": email},
      );

      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success) {
        throw AuthException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }
    } catch (_) {
      throw AuthException(
        message: "Erreur lors de l’envoi de l’email de vérification",
        code: "RESEND_VERIFICATION_ERROR",
      );
    }
  }

  /// Confirmer la réinitialisation de mot de passe
  Future<void> confirmPasswordReset({
    required String token,
    required String newPassword,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.confirmPassword,
        data: {'token': token, 'new_password': newPassword},
      );
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success) {
        throw AuthException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }
    } catch (_) {
      throw AuthException(
        message: "Erreur de réinitilisation de l'email",
        code: "PASSWORD_RESET_CONFIRM_ERROR",
      );
    }
  }
}
