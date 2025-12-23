/// Repository pour les méthodes de paiement
///
/// Gère toutes les opérations avec l'API des méthodes de paiement
library;

import 'package:logger/logger.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_endpoints.dart';
import '../../core/exceptions/app_exception.dart';
import '../models/payment_models.dart';
import '../../core/api/api_response.dart';

class PaymentMethodRepository {
  final ApiClient _apiClient;
  final Logger _logger;

  PaymentMethodRepository({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient(),
      _logger = Logger();

  // ==================== Lister toutes les méthodes ====================

  /// Récupérer toutes les méthodes de paiement
  Future<List<PaymentMethod>> getAllMethods({bool activeOnly = true}) async {
    try {
      _logger.d('💳 Fetching all payment methods (active: $activeOnly)');

      final response = await _apiClient.get(
        ApiEndpoints.paymentMethods,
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

      // Parser les méthodes
      final methodsData = apiResponse.data as List<dynamic>;
      final methods = methodsData
          .map((json) => PaymentMethod.fromJson(json as Map<String, dynamic>))
          .toList();

      _logger.i('✅ Fetched ${methods.length} payment methods');

      return methods;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching payment methods',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la récupération des méthodes de paiement',
        originalError: e,
      );
    }
  }

  // ==================== Méthodes par pays ====================

  /// Récupérer les méthodes par pays
  Future<List<PaymentMethod>> getMethodsByCountry({
    required String countryCode,
    bool activeOnly = true,
  }) async {
    try {
      _logger.d('💳 Fetching payment methods for country: $countryCode');

      final response = await _apiClient.get(
        '${ApiEndpoints.paymentMethods}/by-country/${countryCode.toUpperCase()}',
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

      // Parser les méthodes
      final methodsData = apiResponse.data as List<dynamic>;
      final methods = methodsData
          .map((json) => PaymentMethod.fromJson(json as Map<String, dynamic>))
          .toList();

      _logger.i('✅ Fetched ${methods.length} methods for $countryCode');

      return methods;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching methods by country',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la récupération des méthodes',
        originalError: e,
      );
    }
  }

  // ==================== Méthodes par type ====================

  /// Récupérer les méthodes par type
  Future<List<PaymentMethod>> getMethodsByType({
    required PaymentMethodType type,
    String? countryCode,
  }) async {
    try {
      _logger.d('💳 Fetching payment methods by type: $type');

      final queryParams = <String, dynamic>{};
      if (countryCode != null) {
        queryParams['country_code'] = countryCode.toUpperCase();
      }

      final response = await _apiClient.get(
        '${ApiEndpoints.paymentMethods}/by-type/${_getTypeString(type)}',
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

      // Parser les méthodes
      final methodsData = apiResponse.data as List<dynamic>;
      final methods = methodsData
          .map((json) => PaymentMethod.fromJson(json as Map<String, dynamic>))
          .toList();

      _logger.i('✅ Fetched ${methods.length} methods of type $type');

      return methods;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching methods by type',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la récupération des méthodes',
        originalError: e,
      );
    }
  }

  // ==================== Méthodes avec filtres ====================

  /// Récupérer les méthodes avec filtres complexes
  Future<List<PaymentMethod>> getMethodsWithFilters({
    String? countryCode,
    bool? canReceive,
    bool? canSend,
    PaymentMethodType? type,
    bool activeOnly = true,
  }) async {
    try {
      _logger.d('💳 Fetching payment methods with filters');

      final queryParams = <String, dynamic>{'active_only': activeOnly};

      if (countryCode != null) {
        queryParams['country_code'] = countryCode.toUpperCase();
      }
      if (canReceive != null) {
        queryParams['can_receive'] = canReceive;
      }
      if (canSend != null) {
        queryParams['can_send'] = canSend;
      }
      if (type != null) {
        queryParams['type'] = _getTypeString(type);
      }

      final response = await _apiClient.get(
        ApiEndpoints.paymentMethods,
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

      // Parser les méthodes
      final methodsData = apiResponse.data as List<dynamic>;
      final methods = methodsData
          .map((json) => PaymentMethod.fromJson(json as Map<String, dynamic>))
          .toList();

      _logger.i('✅ Fetched ${methods.length} methods with filters');

      return methods;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching methods with filters',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la récupération des méthodes',
        originalError: e,
      );
    }
  }

  // ==================== Méthodes d'envoi ====================

  /// Récupérer les méthodes pour envoyer de l'argent
  Future<List<PaymentMethod>> getSendMethods({String? countryCode}) async {
    return getMethodsWithFilters(
      countryCode: countryCode,
      canSend: true,
      activeOnly: true,
    );
  }

  // ==================== Méthodes de réception ====================

  /// Récupérer les méthodes pour recevoir de l'argent
  Future<List<PaymentMethod>> getReceiveMethods({String? countryCode}) async {
    return getMethodsWithFilters(
      countryCode: countryCode,
      canReceive: true,
      activeOnly: true,
    );
  }

  // ==================== Obtenir une méthode ====================

  /// Obtenir une méthode par son ID
  Future<PaymentMethod> getMethodById(int methodId) async {
    try {
      _logger.d('💳 Fetching payment method: $methodId');

      final response = await _apiClient.get(
        '${ApiEndpoints.paymentMethods}/$methodId',
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser la méthode
      final method = PaymentMethod.fromJson(
        apiResponse.data as Map<String, dynamic>,
      );

      _logger.i('✅ Method fetched: ${method.name}');

      return method;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e('❌ Error fetching method', error: e, stackTrace: stackTrace);
      throw ApiException(
        message: 'Erreur lors de la récupération de la méthode',
        originalError: e,
      );
    }
  }

  /// Obtenir une méthode par son method_id
  Future<PaymentMethod> getMethodByMethodId(String methodId) async {
    try {
      _logger.d('💳 Fetching payment method by method_id: $methodId');

      final response = await _apiClient.get(
        '${ApiEndpoints.paymentMethods}/by-method-id/$methodId',
      );

      // Parser la réponse
      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(
          message: apiResponse.message,
          code: apiResponse.errorCode,
        );
      }

      // Parser la méthode
      final method = PaymentMethod.fromJson(
        apiResponse.data as Map<String, dynamic>,
      );

      _logger.i('✅ Method fetched: ${method.name}');

      return method;
    } on ApiException {
      rethrow;
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error fetching method by method_id',
        error: e,
        stackTrace: stackTrace,
      );
      throw ApiException(
        message: 'Erreur lors de la récupération de la méthode',
        originalError: e,
      );
    }
  }

  // ==================== Helper Methods ====================

  String _getTypeString(PaymentMethodType type) {
    switch (type) {
      case PaymentMethodType.mobileMoney:
        return 'MOBILE_MONEY';
      case PaymentMethodType.bankTransfer:
        return 'BANK_TRANSFER';
      case PaymentMethodType.card:
        return 'CARD';
      case PaymentMethodType.cash:
        return 'CASH';
      case PaymentMethodType.wallet:
        return 'WALLET';
    }
  }
}
