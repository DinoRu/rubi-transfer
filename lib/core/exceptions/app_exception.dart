/// Exceptions personnalisées de l'application
///
/// Toutes les exceptions sont des sous-classes de AppException
library;

import 'package:dio/dio.dart';

/// Exception de base de l'application
abstract class AppException implements Exception {
  final String message;
  final String? code;
  final int? statusCode;
  final dynamic originalError;

  const AppException({
    required this.message,
    this.code,
    this.statusCode,
    this.originalError,
  });

  @override
  String toString() => message;

  factory AppException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkException(
          message:
              'Délai de connexion dépassé. Vérifiez votre connexion internet.',
          code: 'TIMEOUT',
        );

      case DioExceptionType.connectionError:
        return const NetworkException(
          message:
              'Impossible de se connecter au serveur. Vérifiez votre connexion internet.',
          code: 'CONNECTION_ERROR',
        );

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final data = error.response?.data;

        if (statusCode == 401) {
          return UnauthorizedException(
            message:
                data?['message'] ??
                'Session expirée. Veuillez vous reconnecter.',
            statusCode: statusCode,
          );
        } else if (statusCode == 403) {
          return ForbiddenException(
            message: data?['message'] ?? 'Accès refusé.',
            statusCode: statusCode,
          );
        } else if (statusCode == 404) {
          return NotFoundException(
            message: data?['message'] ?? 'Ressource introuvable.',
            statusCode: statusCode,
          );
        } else if (statusCode == 422) {
          return ValidationException(
            message: data?['message'] ?? 'Données invalides.',
            errors: data?['errors'] as Map<String, dynamic>?,
            statusCode: statusCode,
          );
        } else if (statusCode != null && statusCode >= 500) {
          return ServerException(
            message: 'Erreur serveur. Veuillez réessayer plus tard.',
            statusCode: statusCode,
          );
        }

        return NetworkException(
          message: data?['message'] ?? 'Une erreur est survenue.',
          code: 'BAD_RESPONSE',
          statusCode: statusCode,
        );

      case DioExceptionType.cancel:
        return const NetworkException(
          message: 'Requête annulée.',
          code: 'CANCELLED',
        );

      case DioExceptionType.badCertificate:
        return const NetworkException(
          message: 'Certificat SSL invalide.',
          code: 'BAD_CERTIFICATE',
        );

      case DioExceptionType.unknown:
        return NetworkException(
          message: 'Erreur réseau inattendue.',
          code: 'UNKNOWN',
          originalError: error,
        );
    }
  }
}

// ==================== Network Exceptions ====================

/// Exception réseau générale
class NetworkException extends AppException {
  const NetworkException({
    required super.message,
    super.code,
    super.statusCode,
    super.originalError,
  });
}

/// Exception de connexion Internet
class NoInternetException extends NetworkException {
  const NoInternetException()
    : super(
        message: 'Pas de connexion Internet. Vérifiez votre réseau.',
        code: 'NO_INTERNET',
      );
}

// ==================== Auth Exceptions ====================

/// Exception d'authentification
class AuthException extends AppException {
  const AuthException({required super.message, super.code, super.statusCode});
}

/// Exception non autorisé (401)
class UnauthorizedException extends AuthException {
  const UnauthorizedException({required super.message, super.statusCode})
    : super(code: 'UNAUTHORIZED');
}

class UserException extends AppException {
  const UserException({
    required super.message,
    super.code,
    super.statusCode,
    super.originalError,
  });
}

/// Exception accès interdit (403)
class ForbiddenException extends AuthException {
  const ForbiddenException({required super.message, super.statusCode})
    : super(code: 'FORBIDDEN');
}

/// Exception token expiré
class TokenExpiredException extends AuthException {
  const TokenExpiredException()
    : super(
        message: 'Session expirée. Veuillez vous reconnecter.',
        code: 'TOKEN_EXPIRED',
        statusCode: 401,
      );
}

/// Exception token invalide
class InvalidTokenException extends AuthException {
  const InvalidTokenException()
    : super(
        message: 'Token invalide. Veuillez vous reconnecter.',
        code: 'INVALID_TOKEN',
        statusCode: 401,
      );
}

// ==================== Validation Exceptions ====================

/// Exception de validation (422)
class ValidationException extends AppException {
  final Map<String, dynamic>? errors;

  const ValidationException({
    required super.message,
    this.errors,
    super.statusCode,
  }) : super(code: 'VALIDATION_ERROR');

  /// Obtenir les erreurs pour un champ spécifique
  List<String>? getFieldErrors(String field) {
    if (errors == null) return null;
    final fieldErrors = errors![field];
    if (fieldErrors is List) {
      return fieldErrors.cast<String>();
    }
    return null;
  }

  /// Obtenir le premier message d'erreur
  String? get firstError {
    if (errors == null || errors!.isEmpty) return message;
    final firstKey = errors!.keys.first;
    final firstErrors = getFieldErrors(firstKey);
    return firstErrors?.first ?? message;
  }
}

// ==================== Resource Exceptions ====================

/// Exception ressource introuvable (404)
class NotFoundException extends AppException {
  const NotFoundException({required super.message, super.statusCode})
    : super(code: 'NOT_FOUND');
}

/// Exception ressource déjà existante (409)
class ConflictException extends AppException {
  const ConflictException({required super.message, super.statusCode})
    : super(code: 'CONFLICT');
}

// ==================== Server Exceptions ====================

/// Exception serveur (500+)
class ServerException extends AppException {
  const ServerException({required super.message, super.code, super.statusCode});
}

// ==================== Business Logic Exceptions ====================

/// Exception de logique métier
class BusinessException extends AppException {
  const BusinessException({required super.message, super.code});
}

/// Exception solde insuffisant
class InsufficientBalanceException extends BusinessException {
  const InsufficientBalanceException()
    : super(
        message: 'Solde insuffisant pour effectuer cette opération.',
        code: 'INSUFFICIENT_BALANCE',
      );
}

/// Exception limite dépassée
class LimitExceededException extends BusinessException {
  const LimitExceededException({required super.message})
    : super(code: 'LIMIT_EXCEEDED');
}

/// Exception KYC requis
class KycRequiredException extends BusinessException {
  const KycRequiredException()
    : super(
        message: 'Vérification d\'identité requise pour cette opération.',
        code: 'KYC_REQUIRED',
      );
}

// ==================== Cache Exceptions ====================

/// Exception de cache
class CacheException extends AppException {
  const CacheException({required super.message, super.code});
}

// ==================== Storage Exceptions ====================

/// Exception de stockage
class StorageException extends AppException {
  const StorageException({required super.message, super.code});
}

// ==================== Unknown Exception ====================

/// Exception inconnue
class UnknownException extends AppException {
  const UnknownException({
    super.message = 'Une erreur inattendue est survenue.',
    super.originalError,
  }) : super(code: 'UNKNOWN');
}

class ExchangeRateException extends AppException {
  const ExchangeRateException({
    required super.message,
    super.code,
    super.statusCode,
    super.originalError,
  });
}

class ApiException extends AppException {
  const ApiException({
    required super.message,
    super.code,
    super.statusCode,
    super.originalError,
  });
}
