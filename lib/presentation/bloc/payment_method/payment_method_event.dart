/// Payment Method BLoC
///
/// Gère l'état des méthodes de paiement
library;

import 'package:equatable/equatable.dart';

import '../../../data/models/payment_models.dart';

// ==================== Events ====================

abstract class PaymentMethodEvent extends Equatable {
  const PaymentMethodEvent();

  @override
  List<Object?> get props => [];
}

/// Charger toutes les méthodes
class PaymentMethodLoadAll extends PaymentMethodEvent {
  final bool activeOnly;

  const PaymentMethodLoadAll({this.activeOnly = true});

  @override
  List<Object?> get props => [activeOnly];
}

/// Charger les méthodes par pays
class PaymentMethodLoadByCountry extends PaymentMethodEvent {
  final String countryCode;
  final bool activeOnly;

  const PaymentMethodLoadByCountry({
    required this.countryCode,
    this.activeOnly = true,
  });

  @override
  List<Object?> get props => [countryCode, activeOnly];
}

/// Charger les méthodes d'envoi
class PaymentMethodLoadSend extends PaymentMethodEvent {
  final String? countryCode;

  const PaymentMethodLoadSend({this.countryCode});

  @override
  List<Object?> get props => [countryCode];
}

/// Charger les méthodes de réception
class PaymentMethodLoadReceive extends PaymentMethodEvent {
  final String? countryCode;

  const PaymentMethodLoadReceive({this.countryCode});

  @override
  List<Object?> get props => [countryCode];
}

/// Charger les méthodes par type
class PaymentMethodLoadByType extends PaymentMethodEvent {
  final PaymentMethodType type;
  final String? countryCode;

  const PaymentMethodLoadByType({required this.type, this.countryCode});

  @override
  List<Object?> get props => [type, countryCode];
}

/// Obtenir un compte pour transfert
class PaymentMethodGetAccountForTransfer extends PaymentMethodEvent {
  final String paymentMethodId;
  final double amount;

  const PaymentMethodGetAccountForTransfer({
    required this.paymentMethodId,
    required this.amount,
  });

  @override
  List<Object?> get props => [paymentMethodId, amount];
}
