import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../core/error/failures.dart';
import '../entities/exchange_rate.dart';
import '../repositories/transaction_repository.dart';
import 'usecase.dart';

class GetExchangeRate implements UseCase<ExchangeRate, ExchangeRateParams> {
  final TransactionRepository repository;

  GetExchangeRate(this.repository);

  @override
  Future<Either<Failure, ExchangeRate>> call(ExchangeRateParams params) async {
    return await repository.getExchangeRate(
      fromCurrency: params.fromCurrency,
      toCurrency: params.toCurrency,
    );
  }
}

class ExchangeRateParams extends Equatable {
  final String fromCurrency;
  final String toCurrency;

  const ExchangeRateParams({
    required this.fromCurrency,
    required this.toCurrency,
  });

  @override
  List<Object?> get props => [fromCurrency, toCurrency];
}
