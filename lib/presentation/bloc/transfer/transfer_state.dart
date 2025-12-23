// ==================== States ====================

import 'package:equatable/equatable.dart';

import '../../../data/models/api_models.dart';

abstract class TransferState extends Equatable {
  const TransferState();

  @override
  List<Object?> get props => [];
}

/// État initial
class TransferInitial extends TransferState {
  const TransferInitial();
}

/// Chargement
class TransferLoading extends TransferState {
  final String? message;

  const TransferLoading({this.message});

  @override
  List<Object?> get props => [message];
}

/// Devis obtenu
class TransferQuoteLoaded extends TransferState {
  final TransferQuoteResponse quote;

  const TransferQuoteLoaded({required this.quote});

  @override
  List<Object?> get props => [quote];
}

/// Transfert créé
class TransferCreated extends TransferState {
  final Transfer transfer;

  const TransferCreated({required this.transfer});

  @override
  List<Object?> get props => [transfer];
}

/// Liste chargée
class TransferListLoaded extends TransferState {
  final List<Transfer> transfers;
  final int currentPage;
  final int totalPages;
  final int total;
  final bool hasMore;

  const TransferListLoaded({
    required this.transfers,
    required this.currentPage,
    required this.totalPages,
    required this.total,
    required this.hasMore,
  });

  @override
  List<Object?> get props => [
    transfers,
    currentPage,
    totalPages,
    total,
    hasMore,
  ];

  /// Transferts en attente
  List<Transfer> get awaitingPaymentTransfers =>
      transfers.where((t) => t.status.isAwaitingPayment).toList();

  /// Transferts complétés
  List<Transfer> get completedTransfers =>
      transfers.where((t) => t.status.isCompleted).toList();

  /// Transferts échoués
  List<Transfer> get failedTransfers =>
      transfers.where((t) => t.status.isFailed).toList();
}

/// Détails chargés
class TransferDetailsLoaded extends TransferState {
  final Transfer transfer;

  const TransferDetailsLoaded({required this.transfer});

  @override
  List<Object?> get props => [transfer];
}

/// Statistiques chargées
class TransferStatsLoaded extends TransferState {
  final TransferStats stats;

  const TransferStatsLoaded({required this.stats});

  @override
  List<Object?> get props => [stats];
}

/// Transfert annulé
class TransferCancelled extends TransferState {
  final Transfer transfer;
  final String message;

  const TransferCancelled({
    required this.transfer,
    this.message = 'Transfert annulé avec succès',
  });

  @override
  List<Object?> get props => [transfer, message];
}

/// Succès d'une opération
class TransferOperationSuccess extends TransferState {
  final String message;

  const TransferOperationSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

/// Erreur
class TransferError extends TransferState {
  final String message;
  final String? errorCode;

  const TransferError({required this.message, this.errorCode});

  @override
  List<Object?> get props => [message, errorCode];
}
