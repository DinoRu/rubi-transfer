/// Repository pour la gestion des utilisateurs
///
/// Gère toutes les opérations liées aux utilisateurs via l'API
library;

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_endpoints.dart';
import '../../core/api/api_response.dart';
import '../../core/exceptions/app_exception.dart';
import '../models/user_model.dart';

/// Repository utilisateur
class UserRepository {
  final ApiClient _apiClient;
  final Logger _logger;

  UserRepository({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient(),
      _logger = Logger(
        printer: PrettyPrinter(methodCount: 0, colors: true, printEmojis: true),
      );

  // ---------------------------------------------------------------------------
  //                              PROFIL UTILISATEUR
  // ---------------------------------------------------------------------------

  /// Récupérer le profil de l'utilisateur connecté
  ///
  /// GET /users/me
  Future<UserModel> getMyProfile() async {
    try {
      _logger.d('📥 Récupération du profil utilisateur...');

      final response = await _apiClient.get(ApiEndpoints.userMe);

      // Parser la réponse wrappée dans ApiResponse
      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data as Map<String, dynamic>,
        (json) => json as Map<String, dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          statusCode: response.statusCode,
        );
      }

      final user = UserModel.fromJson(apiResponse.data!);
      _logger.i('✅ Profil récupéré: ${user.email}');

      return user;
    } on DioException catch (e) {
      _logger.e('❌ Erreur lors de la récupération du profil', error: e.error);
      throw e.error as AppException? ?? AppException.fromDioError(e);
    } catch (e) {
      _logger.e('❌ Erreur inattendue: $e');
      throw ApiException(
        message: 'Erreur inattendue lors de la récupération du profil',
      );
    }
  }

  /// Mettre à jour le profil de l'utilisateur
  ///
  /// PATCH /users/me
  Future<UserModel> updateMyProfile(UpdateProfileRequest request) async {
    try {
      _logger.d('📝 Mise à jour du profil...');

      final response = await _apiClient.patch(
        ApiEndpoints.userMe,
        data: request.toJson(),
      );

      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data as Map<String, dynamic>,
        (json) => json as Map<String, dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          statusCode: response.statusCode,
        );
      }

      final user = UserModel.fromJson(apiResponse.data!);
      _logger.i('✅ Profil mis à jour: ${user.email}');

      return user;
    } on DioException catch (e) {
      _logger.e('❌ Erreur lors de la mise à jour du profil', error: e.error);
      throw e.error as AppException? ?? AppException.fromDioError(e);
    } catch (e) {
      _logger.e('❌ Erreur inattendue: $e');
      throw ApiException(
        message: 'Erreur inattendue lors de la mise à jour du profil',
      );
    }
  }

  // ---------------------------------------------------------------------------
  //                              STATISTIQUES
  // ---------------------------------------------------------------------------

  /// Récupérer les statistiques de l'utilisateur connecté
  ///
  /// GET /users/me/stats
  Future<UserStats> getMyStats() async {
    try {
      _logger.d('📊 Récupération des statistiques...');

      final response = await _apiClient.get(ApiEndpoints.userMeStats);

      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data as Map<String, dynamic>,
        (json) => json as Map<String, dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          statusCode: response.statusCode,
        );
      }

      final stats = UserStats.fromJson(apiResponse.data!);
      _logger.i('✅ Statistiques récupérées');

      return stats;
    } on DioException catch (e) {
      _logger.e('❌ Erreur lors de la récupération des stats', error: e.error);
      throw e.error as ApiException? ?? AppException.fromDioError(e);
    } catch (e) {
      _logger.e('❌ Erreur inattendue: $e');
      throw ApiException(
        message: 'Erreur inattendue lors de la récupération des statistiques',
      );
    }
  }
}
