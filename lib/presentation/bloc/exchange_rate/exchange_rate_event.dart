/// Exchange Rate BLoC
///
/// Gère l'état des taux de change
library;

import 'package:equatable/equatable.dart';

// ==================== Events ====================

abstract class ExchangeRateEvent extends Equatable {
  const ExchangeRateEvent();

  @override
  List<Object?> get props => [];
}

/// Charger tous les taux actuels
class ExchangeRateLoadAll extends ExchangeRateEvent {
  const ExchangeRateLoadAll();
}

/// Rafraîchir les taux
class ExchangeRateRefresh extends ExchangeRateEvent {
  const ExchangeRateRefresh();
}

/// Obtenir un taux spécifique
class ExchangeRateLoadSpecific extends ExchangeRateEvent {
  final String fromCurrency;
  final String toCurrency;

  const ExchangeRateLoadSpecific({
    required this.fromCurrency,
    required this.toCurrency,
  });

  @override
  List<Object?> get props => [fromCurrency, toCurrency];
}

/// Calculer une conversion
class ExchangeRateCalculate extends ExchangeRateEvent {
  final double amount;
  final String fromCurrency;
  final String toCurrency;

  const ExchangeRateCalculate({
    required this.amount,
    required this.fromCurrency,
    required this.toCurrency,
  });

  @override
  List<Object?> get props => [amount, fromCurrency, toCurrency];
}
