/// Repository pour les pays
///
/// Gère toutes les opérations avec l'API des pays
library;

import 'package:logger/logger.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_endpoints.dart';
import '../../core/api/api_response.dart';
import '../../core/exceptions/app_exception.dart';
import '../models/api_models.dart';

class CountryRepository {
  final ApiClient _apiClient;
  final Logger _logger;

  CountryRepository({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient(),
      _logger = Logger();

  // ==================== Lister tous les pays ====================

  /// Récupérer tous les pays
  Future<List<Country>> getAllCountries({bool activeOnly = true}) async {
    try {
      _logger.d('🌍 Fetching all countries (active: $activeOnly)');

      final response = await _apiClient.get(
        ApiEndpoints.countries,
        queryParameters: {'active_only': activeOnly},
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser les pays
      final countriesData = apiResponse.data as List<dynamic>;
      final countries = countriesData
          .map((json) => Country.fromJson(json as Map<String, dynamic>))
          .toList();

      _logger.i('✅ Fetched ${countries.length} countries');

      return countries;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error fetching countries', error: e, stackTrace: stackTrace);
      throw ApiException(
        message: 'Erreur lors de la récupération des pays',
        originalError: e,
      );
    }
  }

  // ==================== Pays d'envoi ====================

  /// Récupérer les pays depuis lesquels on peut envoyer
  Future<List<Country>> getSendFromCountries() async {
    try {
      _logger.d('🌍 Fetching send-from countries');

      final response = await _apiClient.get(
        '${ApiEndpoints.countries}/send-from',
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser les pays
      final countriesData = apiResponse.data as List<dynamic>;
      final countries = countriesData
          .map((json) => Country.fromJson(json as Map<String, dynamic>))
          .toList();

      _logger.i('✅ Fetched ${countries.length} send-from countries');

      return countries;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching send-from countries',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la récupération des pays d\'envoi',
        originalError: e,
      );
    }
  }

  // ==================== Pays de destination ====================

  /// Récupérer les pays vers lesquels on peut envoyer
  Future<List<Country>> getSendToCountries() async {
    try {
      _logger.d('🌍 Fetching send-to countries');

      final response = await _apiClient.get(
        '${ApiEndpoints.countries}/send-to',
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser les pays
      final countriesData = apiResponse.data as List<dynamic>;
      final countries = countriesData
          .map((json) => Country.fromJson(json as Map<String, dynamic>))
          .toList();

      _logger.i('✅ Fetched ${countries.length} send-to countries');

      return countries;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching send-to countries',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la récupération des pays de destination',
        originalError: e,
      );
    }
  }

  // ==================== Pays par devise ====================

  /// Récupérer les pays utilisant une devise spécifique
  Future<List<Country>> getCountriesByCurrency(String currencyCode) async {
    try {
      _logger.d('🌍 Fetching countries for currency: $currencyCode');

      final response = await _apiClient.get(
        '${ApiEndpoints.countries}/currency/${currencyCode.toUpperCase()}',
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser les pays
      final countriesData = apiResponse.data as List<dynamic>;
      final countries = countriesData
          .map((json) => Country.fromJson(json as Map<String, dynamic>))
          .toList();

      _logger.i('✅ Fetched ${countries.length} countries for $currencyCode');

      return countries;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching countries by currency',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la récupération des pays',
        originalError: e,
      );
    }
  }

  /// Récupère uniquement les pays où on peut envoyer (can_send_to = true) pour une devise
  Future<List<Country>> getSendableCountriesByCurrency({
    required String currencyCode,
  }) async {
    final all = await getCountriesByCurrency(currencyCode);
    return all.where((country) => country.canSendTo == true).toList();
  }

  // ==================== Obtenir un pays ====================

  /// Obtenir un pays par son code
  Future<Country> getCountryByCode(String code) async {
    try {
      _logger.d('🌍 Fetching country: $code');

      final response = await _apiClient.get(
        '${ApiEndpoints.countries}/${code.toUpperCase()}',
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser le pays
      final country = Country.fromJson(
        apiResponse.data as Map<String, dynamic>,
      );

      _logger.i('✅ Country fetched: ${country.name}');

      return country;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error fetching country', error: e, stackTrace: stackTrace);
      throw ApiException(
        message: 'Erreur lors de la récupération du pays',
        originalError: e,
      );
    }
  }
}
