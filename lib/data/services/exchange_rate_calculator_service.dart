/// Service de calcul local des taux de change
///
/// Permet de calculer les conversions localement sans appeler l'API
library;

import '../models/api_models.dart';

class ExchangeRateCalculatorService {
  /// Calculer une conversion localement avec un taux donné
  static ExchangeRateCalculation calculateLocal({
    required double amount,
    required String fromCurrency,
    required String toCurrency,
    required ExchangeRate rate,
  }) {
    // Montant converti (avant frais)
    final amountConverted = amount * rate.rate;

    // Calculer les frais
    final fees = _calculateFees(amount, fromCurrency);

    // Montant total à payer (montant + frais)
    final totalAmount = amount + fees;

    // // Calculer le markup si présent
    // final markup = rate.markup * amount;
    // final markupPercentage = rate.markup * 100;

    // Montant final reçu (après markup)
    final amountReceived = amountConverted;

    return ExchangeRateCalculation(
      amount: amount,
      fromCurrency: fromCurrency,
      toCurrency: toCurrency,
      rate: rate.rate,
      //   markup: markup,
      //   markupPercentage: markupPercentage,
      fees: fees,
      amountReceived: amountReceived,
      totalAmount: totalAmount,
      createdAt: DateTime.now(),
    );
  }

  /// Calculer les frais localement
  /// TODO: Ces valeurs devraient idéalement venir de l'API
  /// Pour l'instant, on utilise les mêmes règles que le backend
  static double _calculateFees(double amount, String currency) {
    switch (currency.toUpperCase()) {
      case 'RUB':
        if (amount <= 10000) return 150;
        if (amount <= 50000) return 300;
        if (amount <= 100000) return 500;
        return 800;

      case 'XOF':
      case 'XAF':
        if (amount <= 50000) return 500;
        if (amount <= 100000) return 1000;
        if (amount <= 500000) return 2000;
        return 5000;

      case 'EUR':
        if (amount <= 100) return 2;
        if (amount <= 500) return 5;
        if (amount <= 1000) return 10;
        return 15;

      case 'USD':
        if (amount <= 100) return 2;
        if (amount <= 500) return 5;
        if (amount <= 1000) return 10;
        return 15;

      default:
        return amount * 0.02; // 2% par défaut
    }
  }

  /// Trouver un taux dans une liste de taux
  static ExchangeRate? findRate({
    required List<ExchangeRate> rates,
    required String fromCurrency,
    required String toCurrency,
  }) {
    try {
      return rates.firstWhere(
        (rate) =>
            rate.fromCurrency == fromCurrency.toUpperCase() &&
            rate.toCurrency == toCurrency.toUpperCase(),
      );
    } catch (_) {
      return null;
    }
  }

  /// Valider qu'un montant est dans les limites
  static ValidationResult validateAmount({
    required double amount,
    required String currency,
  }) {
    final limits = _getCurrencyLimits(currency);

    if (amount < limits.min) {
      return ValidationResult.error(
        'Le montant minimum est ${limits.min.toStringAsFixed(0)} $currency',
      );
    }

    if (amount > limits.max) {
      return ValidationResult.error(
        'Le montant maximum est ${limits.max.toStringAsFixed(0)} $currency',
      );
    }

    return ValidationResult.success();
  }

  /// Obtenir les limites pour une devise
  static CurrencyLimits _getCurrencyLimits(String currency) {
    switch (currency.toUpperCase()) {
      case 'RUB':
        return CurrencyLimits(min: 1000, max: 600000);
      case 'XOF':
      case 'XAF':
        return CurrencyLimits(min: 5000, max: 5000000);
      case 'EUR':
        return CurrencyLimits(min: 10, max: 10000);
      case 'USD':
        return CurrencyLimits(min: 10, max: 10000);
      default:
        return CurrencyLimits(min: 1, max: 1000000);
    }
  }
}

/// Limites de montant pour une devise
class CurrencyLimits {
  final double min;
  final double max;

  CurrencyLimits({required this.min, required this.max});
}

/// Résultat de validation
class ValidationResult {
  final bool isValid;
  final String? errorMessage;

  ValidationResult.success() : isValid = true, errorMessage = null;

  ValidationResult.error(this.errorMessage) : isValid = false;
}
