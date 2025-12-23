// lib/core/navigation/transfer_flow_args.dart

import '../../data/models/api_models.dart';
import '../../data/models/payment_models.dart';

class TransferConfirmation {
  final TransferQuoteResponse quote;
  final Country recipientCountry;
  final String recipientName;
  final String recipientPhone;
  final PaymentMethod recipientMethod;
  final PaymentMethod senderMethod;

  final PaymentAccountPublic paymentAccount;
  final String? existingTransferId;
  final DateTime? expiresAt;

  const TransferConfirmation({
    required this.quote,
    required this.recipientCountry,
    required this.recipientName,
    required this.recipientPhone,
    required this.recipientMethod,
    required this.senderMethod,
    required this.paymentAccount,
    this.existingTransferId,
    this.expiresAt,
  });
}

class TransferSuccessArgs {
  final String transactionId;
  final double sendAmount;
  final String sendCurrency;
  final double receiveAmount;
  final String receiveCurrency;
  final String recipientName;
  final String recipientPhone;
  final Country recipientCountry;
  final PaymentMethod recipientMethod;
  final String estimatedTime;

  const TransferSuccessArgs({
    required this.transactionId,
    required this.sendAmount,
    required this.sendCurrency,
    required this.receiveAmount,
    required this.receiveCurrency,
    required this.recipientName,
    required this.recipientPhone,
    required this.recipientCountry,
    required this.recipientMethod,
    required this.estimatedTime,
  });
}
