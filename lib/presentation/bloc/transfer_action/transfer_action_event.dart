part of 'transfer_action_bloc.dart';

abstract class TransferActionEvent extends Equatable {
  const TransferActionEvent();

  @override
  List<Object?> get props => [];
}

/// Créer un transfert
class TransferActionCreate extends TransferActionEvent {
  final TransferCreateRequest request;

  const TransferActionCreate({required this.request});

  @override
  List<Object?> get props => [request];
}

/// Mise à jour de l'état d'un transfert
class TransferMarkAsPaid extends TransferActionEvent {
  final String transferId;

  const TransferMarkAsPaid({required this.transferId});
  @override
  List<Object?> get props => [transferId];
}
