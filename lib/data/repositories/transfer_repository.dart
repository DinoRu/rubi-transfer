/// Repository pour les transferts
///
/// Gère toutes les opérations avec l'API des transferts
library;

import 'package:logger/logger.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_endpoints.dart';
import '../../core/api/api_response.dart';
import '../../core/exceptions/app_exception.dart';
import '../models/api_models.dart';

class TransferRepository {
  final ApiClient _apiClient;
  final Logger _logger;

  TransferRepository({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient(),
      _logger = Logger();

  // ==================== Obtenir un devis ====================

  /// Obtenir un devis de transfert
  Future<TransferQuoteResponse> getQuote(TransferQuoteRequest request) async {
    try {
      _logger.d(
        '💰 Getting transfer quote: ${request.sendAmount} ${request.sendCurrency} -> ${request.receiveCurrency}',
      );

      final response = await _apiClient.post(
        '${ApiEndpoints.transfers}/quote',
        data: request.toJson(),
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser le devis
      final quote = TransferQuoteResponse.fromJson(
        apiResponse.data as Map<String, dynamic>,
      );

      _logger.i(
        '✅ Quote received: ${quote.receiveAmount} ${quote.receiveCurrency}',
      );

      return quote;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error getting quote', error: e, stackTrace: stackTrace);
      throw ApiException(
        message: 'Erreur lors de l\'obtention du devis',
        originalError: e,
      );
    }
  }

  // ==================== Créer un transfert ====================

  /// Créer un nouveau transfert
  Future<Transfer> createTransfer(TransferCreateRequest request) async {
    try {
      _logger.d(
        '🚀 Creating transfer: ${request.sendAmount} ${request.sendCurrencyCode}',
      );

      final response = await _apiClient.post(
        ApiEndpoints.transfers,
        data: request.toJson(),
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser le transfert
      final transfer = Transfer.fromJson(
        apiResponse.data as Map<String, dynamic>,
      );

      _logger.i('✅ Transfer created: ${transfer.id}');

      return transfer;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error creating transfer', error: e, stackTrace: stackTrace);
      throw ApiException(
        message: 'Erreur lors de la création du transfert',
        originalError: e,
      );
    }
  }

  // ==================== Lister les transferts ====================

  /// Lister les transferts de l'utilisateur
  Future<PaginatedResponse<Transfer>> listTransfers({
    int page = 1,
    int pageSize = 20,
    TransferStatus? status,
    String? sendCurrency,
    String? receiveCurrency,
    double? minAmount,
    double? maxAmount,
    DateTime? dateFrom,
    DateTime? dateTo,
    String? recipientPhone,
  }) async {
    try {
      _logger.d('📋 Fetching transfers (page $page)');

      final queryParams = <String, dynamic>{
        'page': page,
        'page_size': pageSize,
      };

      if (status != null) {
        queryParams['status'] = status.name.toUpperCase();
      }
      if (sendCurrency != null) {
        queryParams['send_currency'] = sendCurrency;
      }
      if (receiveCurrency != null) {
        queryParams['receive_currency'] = receiveCurrency;
      }
      if (minAmount != null) {
        queryParams['min_amount'] = minAmount;
      }
      if (maxAmount != null) {
        queryParams['max_amount'] = maxAmount;
      }
      if (dateFrom != null) {
        queryParams['date_from'] = dateFrom.toIso8601String();
      }
      if (dateTo != null) {
        queryParams['date_to'] = dateTo.toIso8601String();
      }
      if (recipientPhone != null) {
        queryParams['recipient_phone'] = recipientPhone;
      }

      final response = await _apiClient.get(
        ApiEndpoints.transfers,
        queryParameters: queryParams,
      );

      // Parser la réponse paginée
      final paginatedResponse = PaginatedResponse.fromJson(
        response.data,
        (json) => Transfer.fromJson(json as Map<String, dynamic>),
      );

      _logger.i('✅ Fetched ${paginatedResponse.data.length} transfers');

      return paginatedResponse;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error listing transfers', error: e, stackTrace: stackTrace);
      throw ApiException(
        message: 'Erreur lors de la récupération des transferts',
        originalError: e,
      );
    }
  }

  // ==================== Obtenir un transfert ====================

  /// Obtenir les détails d'un transfert
  Future<Transfer> getTransfer(String transferId) async {
    try {
      _logger.d('🔎 Fetching transfer: $transferId');

      final response = await _apiClient.get(
        ApiEndpoints.transferById(transferId),
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser le transfert
      final transfer = Transfer.fromJson(
        apiResponse.data as Map<String, dynamic>,
      );

      _logger.i('✅ Transfer fetched: ${transfer.id}');

      return transfer;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error fetching transfer', error: e, stackTrace: stackTrace);
      throw ApiException(
        message: 'Erreur lors de la récupération du transfert',
        originalError: e,
      );
    }
  }

  // ==================== Statistiques ====================

  /// Obtenir les statistiques des transferts
  Future<TransferStats> getStats({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      _logger.d('📊 Fetching transfer stats');

      final queryParams = <String, dynamic>{};

      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String();
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String();
      }

      final response = await _apiClient.get(
        '${ApiEndpoints.transfers}/stats',
        queryParameters: queryParams,
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser les stats
      final stats = TransferStats.fromJson(
        apiResponse.data as Map<String, dynamic>,
      );

      _logger.i('✅ Stats fetched: ${stats.totalCount} transfers');

      return stats;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error fetching stats', error: e, stackTrace: stackTrace);
      throw ApiException(
        message: 'Erreur lors de la récupération des statistiques',
        originalError: e,
      );
    }
  }

  // ===================== Mettre à jour le statut =====================
  /// Le client confirme qu'il a payé.
  Future<Transfer> confirmClientPaid(String transferId) async {
    try {
      _logger.d('💸 Client confirming payment for $transferId');

      final response = await _apiClient.post(
        ApiEndpoints.transferMarkAsPay(transferId),
      );

      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      final transfer = Transfer.fromJson(
        apiResponse.data as Map<String, dynamic>,
      );

      _logger.i('✅ Client payment confirmation sent');

      return transfer;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error confirming client payment',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la confirmation du paiement',
        originalError: e,
      );
    }
  }

  // ==================== Annuler un transfert ====================

  /// Annuler un transfert
  Future<Transfer> cancelTransfer({
    required String transferId,
    required String reason,
  }) async {
    try {
      _logger.d('🛑 Cancelling transfer: $transferId');

      final response = await _apiClient.post(
        ApiEndpoints.cancelTransfer(transferId),
        queryParameters: {'reason': reason},
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser le transfert annulé
      final transfer = Transfer.fromJson(
        apiResponse.data as Map<String, dynamic>,
      );

      _logger.i('✅ Transfer cancelled: ${transfer.id}');

      return transfer;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error cancelling transfer',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de l\'annulation du transfert',
        originalError: e,
      );
    }
  }
}
