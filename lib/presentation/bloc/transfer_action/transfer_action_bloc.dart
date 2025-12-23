import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logger/logger.dart';

import '../../../core/exceptions/app_exception.dart';
import '../../../data/models/api_models.dart';
import '../../../data/repositories/transfer_repository.dart';
part 'transfer_action_event.dart';
part 'transfer_action_state.dart';

class TransferActionBloc
    extends Bloc<TransferActionEvent, TransferActionState> {
  final TransferRepository _repository;
  final Logger _logger;

  TransferActionBloc({TransferRepository? repository})
    : _repository = repository ?? TransferRepository(),
      _logger = Logger(),
      super(TransferActionInitial()) {
    on<TransferActionCreate>(_onTransferCreate);
    on<TransferMarkAsPaid>(_onTransferUpdateStatus);
  }

  Future<void> _onTransferCreate(
    TransferActionCreate event,
    Emitter<TransferActionState> emit,
  ) async {
    try {
      _logger.d('🚀 Creating transfer');
      emit(const TransferActionLoading(message: 'Création du transfert...'));

      // Appeler le dépôt pour créer le transfert
      final transfer = await _repository.createTransfer(event.request);

      emit(TransferActionCreated(transfer: transfer));

      _logger.i('✅ Transfer created successfully');
    } catch (e, stackTrace) {
      _logger.e('❌ Error creating transfer', error: e, stackTrace: stackTrace);
      emit(
        TransferActionFailure(
          message: 'Erreur lors de la création du transfert',
          error: e.toString(),
        ),
      );
    }
  }

  Future<void> _onTransferUpdateStatus(
    TransferMarkAsPaid event,
    Emitter<TransferActionState> emit,
  ) async {
    try {
      _logger.d('💸 Marking transfer as paid: ${event.transferId}');
      emit(const TransferActionLoading(message: 'Mise à jour du transfert...'));

      // Appeler le dépôt pour mettre à jour le statut du transfert
      final transfer = await _repository.confirmClientPaid(event.transferId);

      emit(TransferMaskAsPaidSuccess(transfer: transfer));

      _logger.i('✅ Transfer marked as paid successfully');
    } on ApiException catch (e, stackTrace) {
      _logger.e(
        '❌ Error marking transfer as paid',
        error: e,
        stackTrace: stackTrace,
      );
      emit(
        TransferActionFailure(
          message: 'Erreur lors de la mise à jour du transfert',
          error: e.toString(),
        ),
      );
    }
  }
}
