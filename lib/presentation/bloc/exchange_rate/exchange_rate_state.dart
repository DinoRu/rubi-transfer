// ==================== States ====================

import 'package:equatable/equatable.dart';

import '../../../data/models/api_models.dart';

abstract class ExchangeRateState extends Equatable {
  const ExchangeRateState();

  @override
  List<Object?> get props => [];
}

/// État initial
class ExchangeRateInitial extends ExchangeRateState {
  const ExchangeRateInitial();
}

/// Chargement
class ExchangeRateLoading extends ExchangeRateState {
  const ExchangeRateLoading();
}

/// Taux chargés
class ExchangeRateLoaded extends ExchangeRateState {
  final List<ExchangeRate> rates;
  final DateTime lastUpdated;

  const ExchangeRateLoaded({required this.rates, required this.lastUpdated});

  @override
  List<Object?> get props => [rates, lastUpdated];

  /// Obtenir un taux spécifique
  ExchangeRate? getRate(String fromCurrency, String toCurrency) {
    try {
      return rates.firstWhere(
        (rate) =>
            rate.fromCurrency == fromCurrency.toUpperCase() &&
            rate.toCurrency == toCurrency.toUpperCase(),
      );
    } catch (e) {
      return null;
    }
  }

  /// Grouper les taux par devise source
  Map<String, List<ExchangeRate>> get groupedBySource {
    final Map<String, List<ExchangeRate>> grouped = {};
    for (final rate in rates) {
      if (!grouped.containsKey(rate.fromCurrency)) {
        grouped[rate.fromCurrency] = [];
      }
      grouped[rate.fromCurrency]!.add(rate);
    }
    return grouped;
  }
}

/// Calcul chargé
class ExchangeRateCalculated extends ExchangeRateState {
  final ExchangeCalculateResponse calculation;

  const ExchangeRateCalculated({required this.calculation});

  @override
  List<Object?> get props => [calculation];
}

/// Erreur
class ExchangeRateError extends ExchangeRateState {
  final String message;

  const ExchangeRateError({required this.message});

  @override
  List<Object?> get props => [message];
}
