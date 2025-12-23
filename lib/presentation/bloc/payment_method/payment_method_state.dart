// ==================== States ====================

import 'package:equatable/equatable.dart';

import '../../../data/models/payment_models.dart';

abstract class PaymentMethodState extends Equatable {
  const PaymentMethodState();

  @override
  List<Object?> get props => [];
}

/// État initial
class PaymentMethodInitial extends PaymentMethodState {
  const PaymentMethodInitial();
}

/// Chargement
class PaymentMethodLoading extends PaymentMethodState {
  final String? message;

  const PaymentMethodLoading({this.message});

  @override
  List<Object?> get props => [message];
}

/// Méthodes chargées
class PaymentMethodLoaded extends PaymentMethodState {
  final List<PaymentMethod> methods;
  final String? filterInfo;

  const PaymentMethodLoaded({required this.methods, this.filterInfo});

  @override
  List<Object?> get props => [methods, filterInfo];

  /// Méthodes par type
  Map<PaymentMethodType, List<PaymentMethod>> get groupedByType {
    final Map<PaymentMethodType, List<PaymentMethod>> grouped = {};
    for (final method in methods) {
      grouped.putIfAbsent(method.type, () => []).add(method);
    }
    return grouped;
  }

  /// Méthodes Mobile Money
  List<PaymentMethod> get mobileMoneyMethods =>
      methods.where((m) => m.type == PaymentMethodType.mobileMoney).toList();

  /// Méthodes Virement bancaire
  List<PaymentMethod> get bankTransferMethods =>
      methods.where((m) => m.type == PaymentMethodType.bankTransfer).toList();

  /// Méthodes Carte
  List<PaymentMethod> get cardMethods =>
      methods.where((m) => m.type == PaymentMethodType.card).toList();

  /// Méthodes actives uniquement
  List<PaymentMethod> get activeMethods =>
      methods.where((m) => m.isActive).toList();

  /// Méthodes pour envoyer
  List<PaymentMethod> get sendMethods =>
      methods.where((m) => m.canBeUsedForSending).toList();

  /// Méthodes pour recevoir
  List<PaymentMethod> get receiveMethods =>
      methods.where((m) => m.canBeUsedForReceiving).toList();
}

class PaymentMethodAccountLoading extends PaymentMethodState {
  final String? message;
  const PaymentMethodAccountLoading({this.message});

  @override
  List<Object?> get props => [message];
}

/// Compte pour transfert obtenu
class PaymentMethodAccountObtained extends PaymentMethodState {
  final PaymentAccountPublic account;
  final String paymentMethodId;
  final double amount;

  const PaymentMethodAccountObtained({
    required this.account,
    required this.paymentMethodId,
    required this.amount,
  });

  @override
  List<Object?> get props => [account, paymentMethodId, amount];
}

/// Erreur
class PaymentMethodError extends PaymentMethodState {
  final String message;
  final String? errorCode;

  const PaymentMethodError({required this.message, this.errorCode});

  @override
  List<Object?> get props => [message, errorCode];
}
