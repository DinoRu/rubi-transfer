/// Repository pour les devises
///
/// Gère toutes les opérations avec l'API des devises
library;

import 'package:logger/logger.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_endpoints.dart';
import '../../core/api/api_response.dart';
import '../../core/exceptions/app_exception.dart';
import '../models/api_models.dart';

class CurrencyRepository {
  final ApiClient _apiClient;
  final Logger _logger;

  CurrencyRepository({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient(),
      _logger = Logger();

  // ==================== Lister toutes les devises ====================

  /// Récupérer toutes les devises
  Future<List<Currency>> getAllCurrencies({bool activeOnly = true}) async {
    try {
      _logger.d('💵 Fetching all currencies (active: $activeOnly)');

      final response = await _apiClient.get(
        ApiEndpoints.currencies,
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

      // Parser les devises
      final currenciesData = apiResponse.data as List<dynamic>;
      final currencies = currenciesData
          .map((json) => Currency.fromJson(json as Map<String, dynamic>))
          .toList();

      _logger.i('✅ Fetched ${currencies.length} currencies');

      return currencies;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching currencies',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la récupération des devises',
        originalError: e,
      );
    }
  }

  // ==================== Obtenir une devise ====================

  /// Obtenir une devise par son code
  Future<Currency> getCurrencyByCode(String code) async {
    try {
      _logger.d('💵 Fetching currency: $code');

      final response = await _apiClient.get(
        '${ApiEndpoints.currencies}/${code.toUpperCase()}',
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser la devise
      final currency = Currency.fromJson(
        apiResponse.data as Map<String, dynamic>,
      );

      _logger.i('✅ Currency fetched: ${currency.name_fr}');

      return currency;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error fetching currency', error: e, stackTrace: stackTrace);
      throw ApiException(
        message: 'Erreur lors de la récupération de la devise',
        originalError: e,
      );
    }
  }
}
