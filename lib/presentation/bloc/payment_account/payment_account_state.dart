part of 'payment_account_bloc.dart';

abstract class PaymentAccountState extends Equatable {
  @override
  List<Object?> get props => [];
}

/// État initial
class PaymentAccountInitial extends PaymentAccountState {}

/// Chargement du compte
class PaymentAccountLoading extends PaymentAccountState {
  final String? message;
  PaymentAccountLoading({this.message});

  @override
  List<Object?> get props => [message];
}

/// Compte obtenu
class PaymentAccountLoaded extends PaymentAccountState {
  final PaymentAccountPublic account;
  final String paymentMethodId;
  final double amount;
  PaymentAccountLoaded({
    required this.account,
    required this.paymentMethodId,
    required this.amount,
  });
  @override
  List<Object?> get props => [account, paymentMethodId, amount];
}

class PaymentAccountError extends PaymentAccountState {
  final String message;

  PaymentAccountError({required this.message});

  @override
  List<Object?> get props => [message];
}
