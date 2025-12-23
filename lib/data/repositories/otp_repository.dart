import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_endpoints.dart';
import '../../core/api/api_response.dart';
import '../../core/exceptions/app_exception.dart';
import '../../core/storage/secure_storage.dart';
import '../models/otp_model.dart';

class OTPRepository {
  final ApiClient _apiClient;
  final SecureStorage _storage;
  final Logger _logger;

  OTPRepository({ApiClient? apiClient, SecureStorage? storage})
    : _apiClient = apiClient ?? ApiClient(),
      _storage = storage ?? SecureStorage(),
      _logger = Logger();

  // ---------------------------------------------------------------------------
  // SEND OTP
  // ---------------------------------------------------------------------------

  /// Envoyer un code OTP
  Future<SendOTPResponse> sendOTP({
    required String phone,
    required String countryCode,
  }) async {
    try {
      _logger.d('📱 Sending OTP to: $countryCode$phone');

      final request = SendOTPRequest(phone: phone, countryCode: countryCode);

      final response = await _apiClient.post(
        ApiEndpoints.sendOTP,
        data: request.toJson(),
      );

      final apiResponse = ApiResponse<SendOTPResponse>.fromJson(
        response.data,
        (json) => SendOTPResponse.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw AuthException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      _logger.i('✅ OTP sent successfully');

      // En dev, afficher le code
      if (apiResponse.data!.devCode != null) {
        _logger.w('🔢 DEV OTP CODE: ${apiResponse.data!.devCode}');
      }

      return apiResponse.data!;
    } on DioException catch (e) {
      _logger.e('❌ Dio error sending OTP', error: e);

      if (e.response?.statusCode == 429) {
        throw LimitExceededException(
          message: 'Trop de tentatives. Veuillez patienter.',
        );
      }

      throw AuthException(
        message: 'Erreur lors de l\'envoi du code',
        code: 'SEND_OTP_ERROR',
      );
    } catch (e, stack) {
      _logger.e('❌ Send OTP error', error: e, stackTrace: stack);
      throw AuthException(
        message: 'Erreur lors de l\'envoi du code',
        code: 'SEND_OTP_ERROR',
      );
    }
  }

  // ---------------------------------------------------------------------------
  // VERIFY OTP
  // ---------------------------------------------------------------------------

  /// Vérifier un code OTP et se connecter/inscrire
  Future<VerifyOTPResponse> verifyOTP({
    required String phone,
    required String countryCode,
    required String otpCode,
    String? fullName,
  }) async {
    try {
      _logger.d('🔐 Verifying OTP for: $countryCode$phone');

      final request = VerifyOTPRequest(
        phone: phone,
        countryCode: countryCode,
        otpCode: otpCode,
      );

      final response = await _apiClient.post(
        ApiEndpoints.verifyOTP,
        data: request.toJson(),
      );

      final apiResponse = ApiResponse<VerifyOTPResponse>.fromJson(
        response.data,
        (json) => VerifyOTPResponse.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw AuthException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      final verifyResponse = apiResponse.data!;

      // Sauvegarder les tokens
      await _storage.saveTokens(
        accessToken: verifyResponse.tokens.accessToken,
        refreshToken: verifyResponse.tokens.refreshToken,
      );

      // Sauvegarder les infos utilisateur
      await _storage.saveUserId(verifyResponse.user.id);
      await _storage.saveUserEmail(verifyResponse.user.email ?? "");

      // Sauvegarder le numéro pour pré-remplissage
      await _storage.saveUserPhone(countryCode, phone);

      _logger.i('✅ OTP verified and user authenticated');

      return verifyResponse;
    } on DioException catch (e) {
      _logger.e('❌ Dio error verifying OTP', error: e);

      if (e.response?.statusCode == 400) {
        final errorData = e.response?.data;
        if (errorData != null && errorData is Map) {
          throw ValidationException(
            message: errorData['message'] ?? 'Code OTP invalide',
            statusCode: errorData['error_code'] ?? 'OTP_INVALID',
          );
        }
      }

      throw AuthException(
        message: 'Erreur lors de la vérification du code',
        code: 'VERIFY_OTP_ERROR',
      );
    } catch (e, stack) {
      _logger.e('❌ Verify OTP error', error: e, stackTrace: stack);
      throw AuthException(
        message: 'Erreur lors de la vérification du code',
        code: 'VERIFY_OTP_ERROR',
      );
    }
  }

  // ---------------------------------------------------------------------------
  // RESEND OTP
  // ---------------------------------------------------------------------------

  /// Renvoyer un code OTP
  Future<SendOTPResponse> resendOTP({
    required String phone,
    required String countryCode,
  }) async {
    try {
      _logger.d('🔄 Resending OTP to: $countryCode$phone');

      final request = SendOTPRequest(phone: phone, countryCode: countryCode);

      final response = await _apiClient.post(
        ApiEndpoints.resendOTP,
        data: request.toJson(),
      );

      final apiResponse = ApiResponse<SendOTPResponse>.fromJson(
        response.data,
        (json) => SendOTPResponse.fromJson(json as Map<String, dynamic>),
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw AuthException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      _logger.i('✅ OTP resent successfully');

      return apiResponse.data!;
    } catch (e, stack) {
      _logger.e('❌ Resend OTP error', error: e, stackTrace: stack);
      throw AuthException(
        message: 'Erreur lors du renvoi du code',
        code: 'RESEND_OTP_ERROR',
      );
    }
  }
}
