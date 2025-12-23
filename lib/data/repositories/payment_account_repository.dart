/// Repository pour les comptes de paiement
///
/// Gère toutes les opérations avec l'API des comptes de paiement
library;

import 'package:logger/logger.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_endpoints.dart';
import '../../core/api/api_response.dart';
import '../../core/exceptions/app_exception.dart';
import '../models/payment_models.dart';

class PaymentAccountRepository {
  final ApiClient _apiClient;
  final Logger _logger;

  PaymentAccountRepository({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient(),
      _logger = Logger();

  // ==================== Obtenir un compte pour transfert ====================

  /// Obtenir un compte approprié pour un transfert
  /// C'est l'endpoint principal utilisé lors de la création d'un transfert
  Future<PaymentAccountPublic> getAccountForTransfer({
    required String paymentMethodId,
    required double amount,
  }) async {
    try {
      _logger.d(
        '💰 Getting account for transfer: method=$paymentMethodId, amount=$amount',
      );

      final response = await _apiClient.get(
        '${ApiEndpoints.paymentAccounts}/for-transfer',
        queryParameters: {
          'payment_method_id': paymentMethodId,
          'amount': amount,
        },
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser le compte
      final account = PaymentAccountPublic.fromJson(
        apiResponse.data as Map<String, dynamic>,
      );

      _logger.i('✅ Account obtained: ${account.accountName}');

      return account;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error getting account for transfer',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Aucun compte disponible pour ce montant',
        originalError: e,
      );
    }
  }

  // ==================== Lister les comptes (Admin/Agent) ====================

  /// Lister tous les comptes (réservé agents/admins)
  Future<PaginatedResponse<PaymentAccount>> listAccounts({
    int page = 1,
    int pageSize = 20,
    int? paymentMethodId,
    String? currencyCode,
    bool? isActive,
  }) async {
    try {
      _logger.d('💰 Listing payment accounts (page: $page)');

      final queryParams = <String, dynamic>{
        'page': page,
        'page_size': pageSize,
      };

      if (paymentMethodId != null) {
        queryParams['payment_method_id'] = paymentMethodId;
      }
      if (currencyCode != null) {
        queryParams['currency_code'] = currencyCode.toUpperCase();
      }
      if (isActive != null) {
        queryParams['is_active'] = isActive;
      }

      final response = await _apiClient.get(
        ApiEndpoints.paymentAccounts,
        queryParameters: queryParams,
      );

      // Parser la réponse paginée
      final result = PaginatedResponse<PaymentAccount>.fromJson(
        response.data,
        (json) => PaymentAccount.fromJson(json as Map<String, dynamic>),
      );

      _logger.i('✅ Listed ${result.data.length} accounts');

      return result;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error listing accounts', error: e, stackTrace: stackTrace);
      throw ApiException(
        message: 'Erreur lors de la récupération des comptes',
        originalError: e,
      );
    }
  }

  // ==================== Comptes par méthode ====================

  /// Récupérer les comptes pour une méthode de paiement
  Future<List<PaymentAccount>> getAccountsByMethod({
    required int paymentMethodId,
    bool activeOnly = true,
  }) async {
    try {
      _logger.d('💰 Fetching accounts for method: $paymentMethodId');

      final response = await _apiClient.get(
        '${ApiEndpoints.paymentAccounts}/by-method/$paymentMethodId',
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

      // Parser les comptes
      final accountsData = apiResponse.data as List<dynamic>;
      final accounts = accountsData
          .map((json) => PaymentAccount.fromJson(json as Map<String, dynamic>))
          .toList();

      _logger.i('✅ Fetched ${accounts.length} accounts');

      return accounts;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching accounts by method',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la récupération des comptes',
        originalError: e,
      );
    }
  }

  // ==================== Comptes par devise ====================

  /// Récupérer les comptes pour une devise
  Future<List<PaymentAccount>> getAccountsByCurrency({
    required String currencyCode,
    bool activeOnly = true,
  }) async {
    try {
      _logger.d('💰 Fetching accounts for currency: $currencyCode');

      final response = await _apiClient.get(
        '${ApiEndpoints.paymentAccounts}/by-currency/${currencyCode.toUpperCase()}',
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

      // Parser les comptes
      final accountsData = apiResponse.data as List<dynamic>;
      final accounts = accountsData
          .map((json) => PaymentAccount.fromJson(json as Map<String, dynamic>))
          .toList();

      _logger.i('✅ Fetched ${accounts.length} accounts for $currencyCode');

      return accounts;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching accounts by currency',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la récupération des comptes',
        originalError: e,
      );
    }
  }

  // ==================== Solde total par devise ====================

  /// Récupérer le solde total pour une devise (Admin)
  Future<double> getTotalBalanceByCurrency({
    required String currencyCode,
  }) async {
    try {
      _logger.d('💰 Fetching total balance for currency: $currencyCode');

      final response = await _apiClient.get(
        '${ApiEndpoints.paymentAccounts}/balance/${currencyCode.toUpperCase()}',
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      final data = apiResponse.data as Map<String, dynamic>;
      final balance = (data['total_balance'] as num).toDouble();

      _logger.i('✅ Total balance for $currencyCode: $balance');

      return balance;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching total balance',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la récupération du solde',
        originalError: e,
      );
    }
  }

  // ==================== Obtenir un compte ====================

  /// Obtenir un compte par son ID
  Future<PaymentAccount> getAccountById(int accountId) async {
    try {
      _logger.d('💰 Fetching account: $accountId');

      final response = await _apiClient.get(
        '${ApiEndpoints.paymentAccounts}/$accountId',
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser le compte
      final account = PaymentAccount.fromJson(
        apiResponse.data as Map<String, dynamic>,
      );

      _logger.i('✅ Account fetched: ${account.accountName}');

      return account;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error fetching account', error: e, stackTrace: stackTrace);
      throw ApiException(
        message: 'Erreur lors de la récupération du compte',
        originalError: e,
      );
    }
  }

  /// Obtenir un compte par son account_id
  Future<PaymentAccount> getAccountByAccountId(String accountId) async {
    try {
      _logger.d('💰 Fetching account by account_id: $accountId');

      final response = await _apiClient.get(
        '${ApiEndpoints.paymentAccounts}/by-account-id/$accountId',
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser le compte
      final account = PaymentAccount.fromJson(
        apiResponse.data as Map<String, dynamic>,
      );

      _logger.i('✅ Account fetched: ${account.accountName}');

      return account;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching account by account_id',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la récupération du compte',
        originalError: e,
      );
    }
  }
}
