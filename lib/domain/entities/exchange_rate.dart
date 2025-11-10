import 'package:equatable/equatable.dart';

class ExchangeRate extends Equatable {
  final String fromCurrency;
  final String toCurrency;
  final double rate;
  final double commission;
  final DateTime validUntil;
  final DateTime createdAt;

  const ExchangeRate({
    required this.fromCurrency,
    required this.toCurrency,
    required this.rate,
    required this.commission,
    required this.validUntil,
    required this.createdAt,
  });

  bool get isExpired => DateTime.now().isAfter(validUntil);

  double calculateReceiveAmount(double sendAmount) {
    return sendAmount * rate;
  }

  double calculateCommission(double sendAmount) {
    return sendAmount * commission;
  }

  double calculateTotalAmount(double sendAmount) {
    return sendAmount + calculateCommission(sendAmount);
  }

  ExchangeRate copyWith({
    String? fromCurrency,
    String? toCurrency,
    double? rate,
    double? commission,
    DateTime? validUntil,
    DateTime? createdAt,
  }) {
    return ExchangeRate(
      fromCurrency: fromCurrency ?? this.fromCurrency,
      toCurrency: toCurrency ?? this.toCurrency,
      rate: rate ?? this.rate,
      commission: commission ?? this.commission,
      validUntil: validUntil ?? this.validUntil,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    fromCurrency,
    toCurrency,
    rate,
    commission,
    validUntil,
    createdAt,
  ];
}
