import 'package:equatable/equatable.dart';

class Transaction extends Equatable {
  final String id;
  final String userId;
  final String recipientId;
  final double sendAmount;
  final String sendCurrency;
  final double receiveAmount;
  final String receiveCurrency;
  final double exchangeRate;
  final double commission;
  final double totalAmount;
  final TransactionStatus status;
  final PaymentMethod paymentMethod;
  final PaymentMethod payoutMethod;
  final String? referenceNumber;
  final String? description;
  final DateTime createdAt;
  final DateTime? completedAt;
  final String? failureReason;

  const Transaction({
    required this.id,
    required this.userId,
    required this.recipientId,
    required this.sendAmount,
    required this.sendCurrency,
    required this.receiveAmount,
    required this.receiveCurrency,
    required this.exchangeRate,
    required this.commission,
    required this.totalAmount,
    required this.status,
    required this.paymentMethod,
    required this.payoutMethod,
    this.referenceNumber,
    this.description,
    required this.createdAt,
    this.completedAt,
    this.failureReason,
  });

  bool get isCompleted => status == TransactionStatus.completed;
  bool get isPending => status == TransactionStatus.pending;
  bool get isFailed => status == TransactionStatus.failed;
  bool get isCancelled => status == TransactionStatus.cancelled;

  Transaction copyWith({
    String? id,
    String? userId,
    String? recipientId,
    double? sendAmount,
    String? sendCurrency,
    double? receiveAmount,
    String? receiveCurrency,
    double? exchangeRate,
    double? commission,
    double? totalAmount,
    TransactionStatus? status,
    PaymentMethod? paymentMethod,
    PaymentMethod? payoutMethod,
    String? referenceNumber,
    String? description,
    DateTime? createdAt,
    DateTime? completedAt,
    String? failureReason,
  }) {
    return Transaction(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      recipientId: recipientId ?? this.recipientId,
      sendAmount: sendAmount ?? this.sendAmount,
      sendCurrency: sendCurrency ?? this.sendCurrency,
      receiveAmount: receiveAmount ?? this.receiveAmount,
      receiveCurrency: receiveCurrency ?? this.receiveCurrency,
      exchangeRate: exchangeRate ?? this.exchangeRate,
      commission: commission ?? this.commission,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      payoutMethod: payoutMethod ?? this.payoutMethod,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      failureReason: failureReason ?? this.failureReason,
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    recipientId,
    sendAmount,
    sendCurrency,
    receiveAmount,
    receiveCurrency,
    exchangeRate,
    commission,
    totalAmount,
    status,
    paymentMethod,
    payoutMethod,
    referenceNumber,
    description,
    createdAt,
    completedAt,
    failureReason,
  ];
}

enum TransactionStatus {
  pending,
  processing,
  completed,
  failed,
  cancelled,
  refunded,
}

enum PaymentMethod { bankCard, bankAccount, cryptocurrency, wallet }

extension TransactionStatusExtension on TransactionStatus {
  String get displayName {
    switch (this) {
      case TransactionStatus.pending:
        return 'En attente';
      case TransactionStatus.processing:
        return 'En cours';
      case TransactionStatus.completed:
        return 'Terminée';
      case TransactionStatus.failed:
        return 'Échouée';
      case TransactionStatus.cancelled:
        return 'Annulée';
      case TransactionStatus.refunded:
        return 'Remboursée';
    }
  }
}

extension PaymentMethodExtension on PaymentMethod {
  String get displayName {
    switch (this) {
      case PaymentMethod.bankCard:
        return 'Carte bancaire';
      case PaymentMethod.bankAccount:
        return 'Compte bancaire';
      case PaymentMethod.cryptocurrency:
        return 'Crypto-monnaie';
      case PaymentMethod.wallet:
        return 'Portefeuille';
    }
  }

  String get iconName {
    switch (this) {
      case PaymentMethod.bankCard:
        return 'credit_card';
      case PaymentMethod.bankAccount:
        return 'account_balance';
      case PaymentMethod.cryptocurrency:
        return 'currency_bitcoin';
      case PaymentMethod.wallet:
        return 'account_balance_wallet';
    }
  }
}
