import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../core/error/failures.dart';
import '../entities/transaction.dart';
import '../repositories/transaction_repository.dart';
import 'usecase.dart';

class CreateTransaction
    implements UseCase<Transaction, CreateTransactionParams> {
  final TransactionRepository repository;

  CreateTransaction(this.repository);

  @override
  Future<Either<Failure, Transaction>> call(
    CreateTransactionParams params,
  ) async {
    return await repository.createTransaction(
      recipientId: params.recipientId,
      sendAmount: params.sendAmount,
      sendCurrency: params.sendCurrency,
      receiveCurrency: params.receiveCurrency,
      paymentMethod: params.paymentMethod,
      description: params.description,
    );
  }
}

class CreateTransactionParams extends Equatable {
  final String recipientId;
  final double sendAmount;
  final String sendCurrency;
  final String receiveCurrency;
  final PaymentMethod paymentMethod;
  final String? description;

  const CreateTransactionParams({
    required this.recipientId,
    required this.sendAmount,
    required this.sendCurrency,
    required this.receiveCurrency,
    required this.paymentMethod,
    this.description,
  });

  @override
  List<Object?> get props => [
    recipientId,
    sendAmount,
    sendCurrency,
    receiveCurrency,
    paymentMethod,
    description,
  ];
}
