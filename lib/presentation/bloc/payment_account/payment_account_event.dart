part of 'payment_account_bloc.dart';

abstract class PaymentAccountEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

/// Charger un compte pour une méthode de paiement donnée
class PaymentAccountGetForTransfer extends PaymentAccountEvent {
  final String paymentMethodId;
  final double amount;

  PaymentAccountGetForTransfer({
    required this.paymentMethodId,
    required this.amount,
  });

  @override
  List<Object?> get props => [paymentMethodId];
}
