/// Repository pour les taux de change
///
/// Gère toutes les opérations avec l'API des taux de change
library;

import 'package:logger/logger.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_endpoints.dart';
import '../../core/api/api_response.dart';
import '../../core/exceptions/app_exception.dart';
import '../models/api_models.dart';
// import '../../core/exceptions/app_exception.dart';

class ExchangeRateRepository {
  final ApiClient _apiClient;
  final Logger _logger;

  ExchangeRateRepository({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient(),
      _logger = Logger();

  // ==================== Lister tous les taux ====================

  /// Récupérer tous les taux de change actuels
  Future<List<ExchangeRate>> getAllCurrentRates() async {
    try {
      _logger.d('📊 Fetching all current exchange rates');

      final response = await _apiClient.get(ApiEndpoints.exchangeRates);

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ExchangeRateException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser les taux
      final ratesData = apiResponse.data as List<dynamic>;
      final rates = ratesData
          .map((json) => ExchangeRate.fromJson(json as Map<String, dynamic>))
          .toList();

      _logger.i('✅ Fetched ${rates.length} exchange rates');

      return rates;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching exchange rates',
        error: e,
        stackTrace: stackTrace,
      );
      throw ExchangeRateException(
        message: 'Erreur lors de la récupération des taux de change',
        originalError: e,
      );
    }
  }

  // ==================== Obtenir un taux actuel ====================

  /// Obtenir le taux de change actuel entre deux devises
  Future<ExchangeRate> getCurrentRate({
    required String fromCurrency,
    required String toCurrency,
  }) async {
    try {
      _logger.d('📊 Fetching rate: $fromCurrency -> $toCurrency');

      final response = await _apiClient.get(
        '${ApiEndpoints.exchangeRates}/current',
        queryParameters: {
          'from_currency': fromCurrency.toUpperCase(),
          'to_currency': toCurrency.toUpperCase(),
        },
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ExchangeRateException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser le taux
      final rate = ExchangeRate.fromJson(
        apiResponse.data as Map<String, dynamic>,
      );

      _logger.i('✅ Rate fetched: ${rate.formattedRate}');

      return rate;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error fetching rate', error: e, stackTrace: stackTrace);
      throw ExchangeRateException(
        message: 'Erreur lors de la récupération du taux',
        originalError: e,
      );
    }
  }

  // ==================== Calculer une conversion ====================

  /// Calculer la conversion d'un montant
  Future<ExchangeCalculateResponse> calculateExchange(
    ExchangeCalculateRequest request,
  ) async {
    try {
      _logger.d(
        '💱 Calculating exchange: ${request.amount} ${request.fromCurrency} -> ${request.toCurrency}',
      );

      final response = await _apiClient.post(
        '${ApiEndpoints.exchangeRates}/calculate',
        data: request.toJson(),
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ExchangeRateException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser le résultat
      final result = ExchangeCalculateResponse.fromJson(
        apiResponse.data as Map<String, dynamic>,
      );

      _logger.i(
        '✅ Conversion calculated: ${result.amountReceived} ${result.toCurrency}',
      );

      return result;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error calculating exchange',
        error: e,
        stackTrace: stackTrace,
      );
      throw ExchangeRateException(
        message: 'Erreur lors du calcul de la conversion',
        originalError: e,
      );
    }
  }

  // ==================== Obtenir l'historique ====================

  /// Obtenir l'historique des taux de change
  Future<List<ExchangeRate>> getRateHistory({
    required String fromCurrency,
    required String toCurrency,
    DateTime? startDate,
    DateTime? endDate,
    int limit = 100,
  }) async {
    try {
      _logger.d('📈 Fetching rate history: $fromCurrency -> $toCurrency');

      final queryParams = <String, dynamic>{
        'from_currency': fromCurrency.toUpperCase(),
        'to_currency': toCurrency.toUpperCase(),
        'limit': limit,
      };

      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String();
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String();
      }

      final response = await _apiClient.get(
        '${ApiEndpoints.exchangeRates}/history',
        queryParameters: queryParams,
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ExchangeRateException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser l'historique
      final historyData = apiResponse.data as Map<String, dynamic>;
      final ratesData = historyData['rates'] as List<dynamic>;

      final rates = ratesData
          .map((json) => ExchangeRate.fromJson(json as Map<String, dynamic>))
          .toList();

      _logger.i('✅ Fetched ${rates.length} historical rates');

      return rates;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching rate history',
        error: e,
        stackTrace: stackTrace,
      );
      throw ExchangeRateException(
        message: 'Erreur lors de la récupération de l\'historique',
        originalError: e,
      );
    }
  }
}
