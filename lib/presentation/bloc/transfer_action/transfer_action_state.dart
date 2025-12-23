part of 'transfer_action_bloc.dart';

abstract class TransferActionState extends Equatable {
  const TransferActionState();

  @override
  List<Object?> get props => [];
}

class TransferActionInitial extends TransferActionState {
  const TransferActionInitial();

  @override
  List<Object?> get props => [];
}

class TransferActionLoading extends TransferActionState {
  final String message;

  const TransferActionLoading({this.message = 'Chargement...'});

  @override
  List<Object?> get props => [message];
}

/// Transfert créé
class TransferActionCreated extends TransferActionState {
  final Transfer transfer;

  const TransferActionCreated({required this.transfer});

  @override
  List<Object?> get props => [transfer];
}

class TransferActionSuccess extends TransferActionState {
  final String message;

  const TransferActionSuccess({this.message = 'Action réussie.'});

  @override
  List<Object?> get props => [message];
}

class TransferMaskAsPaidSuccess extends TransferActionState {
  final Transfer transfer;

  const TransferMaskAsPaidSuccess({required this.transfer});

  @override
  List<Object?> get props => [transfer];
}

class TransferActionFailure extends TransferActionState {
  final String message;
  final String? error;

  const TransferActionFailure({required this.message, this.error});

  @override
  List<Object?> get props => [error];
}
