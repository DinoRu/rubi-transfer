import 'package:dartz/dartz.dart';
import '../entities/transaction.dart';
import '../entities/exchange_rate.dart';
import '../../core/error/failures.dart';

abstract class TransactionRepository {
  /// Créer une nouvelle transaction
  Future<Either<Failure, Transaction>> createTransaction({
    required String recipientId,
    required double sendAmount,
    required String sendCurrency,
    required String receiveCurrency,
    required PaymentMethod paymentMethod,
    String? description,
  });

  /// Récupérer les transactions de l'utilisateur
  Future<Either<Failure, List<Transaction>>> getTransactions({
    int page = 1,
    int limit = 20,
    TransactionStatus? status,
  });

  /// Récupérer une transaction par ID
  Future<Either<Failure, Transaction>> getTransactionById(String id);

  /// Récupérer le taux de change
  Future<Either<Failure, ExchangeRate>> getExchangeRate({
    required String fromCurrency,
    required String toCurrency,
  });

  /// Calculer le montant à recevoir
  Future<Either<Failure, Map<String, dynamic>>> calculateReceiveAmount({
    required double sendAmount,
    required String fromCurrency,
    required String toCurrency,
  });

  /// Annuler une transaction
  Future<Either<Failure, void>> cancelTransaction(String transactionId);

  /// Confirmer une transaction
  Future<Either<Failure, Transaction>> confirmTransaction(String transactionId);

  /// Récupérer les statistiques de transactions
  Future<Either<Failure, Map<String, dynamic>>> getTransactionStats({
    DateTime? startDate,
    DateTime? endDate,
  });
}
