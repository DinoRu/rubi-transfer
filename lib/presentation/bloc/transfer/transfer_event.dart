/// Transfer BLoC
///
/// Gère l'état des transferts
library;

import 'package:equatable/equatable.dart';

import '../../../data/models/api_models.dart';

// ==================== Events ====================

abstract class TransferEvent extends Equatable {
  const TransferEvent();

  @override
  List<Object?> get props => [];
}

/// Obtenir un devis
class TransferGetQuote extends TransferEvent {
  final double sendAmount;
  final String sendCurrency;
  final String receiveCurrency;

  const TransferGetQuote({
    required this.sendAmount,
    required this.sendCurrency,
    required this.receiveCurrency,
  });

  @override
  List<Object?> get props => [sendAmount, sendCurrency, receiveCurrency];
}

/// Créer un transfert
class TransferCreate extends TransferEvent {
  final TransferCreateRequest request;

  const TransferCreate({required this.request});

  @override
  List<Object?> get props => [request];
}

/// Charger les transferts
class TransferLoadList extends TransferEvent {
  final int page;
  final TransferStatus? status;

  const TransferLoadList({this.page = 1, this.status});

  @override
  List<Object?> get props => [page, status];
}

/// Charger un transfert spécifique
class TransferLoadDetails extends TransferEvent {
  final String transferId;

  const TransferLoadDetails({required this.transferId});

  @override
  List<Object?> get props => [transferId];
}

/// Charger les statistiques
class TransferLoadStats extends TransferEvent {
  final DateTime? startDate;
  final DateTime? endDate;

  const TransferLoadStats({this.startDate, this.endDate});

  @override
  List<Object?> get props => [startDate, endDate];
}

/// Annuler un transfert
class TransferCancel extends TransferEvent {
  final String transferId;
  final String reason;

  const TransferCancel({required this.transferId, required this.reason});

  @override
  List<Object?> get props => [transferId, reason];
}

/// Rafraîchir la liste
class TransferRefresh extends TransferEvent {
  const TransferRefresh();
}

/// Get transfer by ID
class TransferGetById extends TransferEvent {
  final String transferId;

  const TransferGetById({required this.transferId});

  @override
  List<Object?> get props => [transferId];
}

/// Charger les statistiques
class TransferLoadStatistics extends TransferEvent {
  const TransferLoadStatistics();
}
