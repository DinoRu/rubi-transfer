import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

// Network Failures
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Erreur serveur']);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Pas de connexion internet']);
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'Session expirée']);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'Ressource introuvable']);
}

class BadRequestFailure extends Failure {
  const BadRequestFailure([super.message = 'Requête invalide']);
}

// Cache Failures
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Erreur de cache']);
}

// Validation Failures
class ValidationFailure extends Failure {
  const ValidationFailure([super.message = 'Validation échouée']);
}

// Authentication Failures
class InvalidCredentialsFailure extends Failure {
  const InvalidCredentialsFailure([super.message = 'Identifiants invalides']);
}

class EmailAlreadyExistsFailure extends Failure {
  const EmailAlreadyExistsFailure([super.message = 'Email déjà utilisé']);
}

// Transaction Failures
class InsufficientBalanceFailure extends Failure {
  const InsufficientBalanceFailure([super.message = 'Solde insuffisant']);
}

class TransactionLimitExceededFailure extends Failure {
  const TransactionLimitExceededFailure([
    super.message = 'Limite de transaction dépassée',
  ]);
}

class RecipientNotFoundFailure extends Failure {
  const RecipientNotFoundFailure([super.message = 'Destinataire introuvable']);
}

class KYCRequiredFailure extends Failure {
  const KYCRequiredFailure([
    super.message = 'Vérification d\'identité requise',
  ]);
}

// Generic Failures
class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Erreur inconnue']);
}
