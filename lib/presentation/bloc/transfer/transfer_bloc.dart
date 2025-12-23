// ==================== BLoC ====================

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';

import '../../../core/exceptions/app_exception.dart';
import '../../../data/models/api_models.dart';
import '../../../data/repositories/transfer_repository.dart';
import 'transfer_event.dart';
import 'transfer_state.dart';

class TransferBloc extends Bloc<TransferEvent, TransferState> {
  final TransferRepository _repository;
  final Logger _logger;

  TransferBloc({TransferRepository? repository})
    : _repository = repository ?? TransferRepository(),
      _logger = Logger(),
      super(const TransferInitial()) {
    on<TransferGetQuote>(_onGetQuote);
    on<TransferCreate>(_onCreate);
    on<TransferLoadList>(_onLoadList);
    on<TransferLoadDetails>(_onLoadDetails);
    on<TransferLoadStats>(_onLoadStats);
    on<TransferCancel>(_onCancel);
    on<TransferRefresh>(_onRefresh);
  }

  Future<void> _onGetQuote(
    TransferGetQuote event,
    Emitter<TransferState> emit,
  ) async {
    try {
      _logger.d('💰 Getting quote: ${event.sendAmount} ${event.sendCurrency}');
      emit(const TransferLoading(message: 'Calcul du devis...'));

      final request = TransferQuoteRequest(
        sendAmount: event.sendAmount,
        sendCurrency: event.sendCurrency,
        receiveCurrency: event.receiveCurrency,
      );

      final quote = await _repository.getQuote(request);

      emit(TransferQuoteLoaded(quote: quote));

      _logger.i(
        '✅ Quote loaded: ${quote.receiveAmount} ${quote.receiveCurrency}',
      );
    } on ApiException catch (e) {
      _logger.e('❌ Error getting quote: ${e.message}');
      emit(TransferError(message: e.message, errorCode: e.code));
    }
  }

  Future<void> _onCreate(
    TransferCreate event,
    Emitter<TransferState> emit,
  ) async {
    try {
      _logger.d('🚀 Creating transfer');
      emit(const TransferLoading(message: 'Création du transfert...'));

      final transfer = await _repository.createTransfer(event.request);

      emit(TransferCreated(transfer: transfer));

      _logger.i('✅ Transfer created: ${transfer.id}');
    } on AppException catch (e) {
      _logger.e('❌ Error creating transfer: ${e.message}');
      emit(TransferError(message: e.message, errorCode: e.code));
    }
  }

  Future<void> _onLoadList(
    TransferLoadList event,
    Emitter<TransferState> emit,
  ) async {
    try {
      _logger.d('📋 Loading transfers (page ${event.page})');
      emit(const TransferLoading(message: 'Chargement des transferts...'));

      final result = await _repository.listTransfers(
        page: event.page,
        pageSize: 20,
        status: event.status,
      );

      emit(
        TransferListLoaded(
          transfers: result.data,
          currentPage: result.meta.page,
          totalPages: result.meta.totalPages,
          total: result.meta.total,
          hasMore: result.meta.hasNext,
        ),
      );

      _logger.i('✅ Loaded ${result.data.length} transfers');
    } on AppException catch (e) {
      _logger.e('❌ Error loading transfers: ${e.message}');
      emit(TransferError(message: e.message, errorCode: e.code));
    }
  }

  Future<void> _onLoadDetails(
    TransferLoadDetails event,
    Emitter<TransferState> emit,
  ) async {
    try {
      _logger.d('🔎 Loading transfer details: ${event.transferId}');
      emit(const TransferLoading(message: 'Chargement...'));

      final transfer = await _repository.getTransfer(event.transferId);

      emit(TransferDetailsLoaded(transfer: transfer));

      _logger.i('✅ Transfer details loaded');
    } on AppException catch (e) {
      _logger.e('❌ Error loading transfer details: ${e.message}');
      emit(TransferError(message: e.message, errorCode: e.code));
    }
  }

  Future<void> _onLoadStats(
    TransferLoadStats event,
    Emitter<TransferState> emit,
  ) async {
    try {
      _logger.d('📊 Loading transfer stats');
      emit(const TransferLoading(message: 'Chargement des statistiques...'));

      final stats = await _repository.getStats(
        startDate: event.startDate,
        endDate: event.endDate,
      );

      emit(TransferStatsLoaded(stats: stats));

      _logger.i('✅ Stats loaded: ${stats.totalCount} transfers');
    } on AppException catch (e) {
      _logger.e('❌ Error loading stats: ${e.message}');
      emit(TransferError(message: e.message, errorCode: e.code));
    }
  }

  Future<void> _onCancel(
    TransferCancel event,
    Emitter<TransferState> emit,
  ) async {
    try {
      _logger.d('🛑 Cancelling transfer: ${event.transferId}');
      emit(const TransferLoading(message: 'Annulation...'));

      final transfer = await _repository.cancelTransfer(
        transferId: event.transferId,
        reason: event.reason,
      );

      emit(TransferCancelled(transfer: transfer));

      _logger.i('✅ Transfer cancelled');
    } on AppException catch (e) {
      _logger.e('❌ Error cancelling transfer: ${e.message}');
      emit(TransferError(message: e.message, errorCode: e.code));
    }
  }

  Future<void> _onRefresh(
    TransferRefresh event,
    Emitter<TransferState> emit,
  ) async {
    try {
      _logger.d('🔄 Refreshing transfers');

      final result = await _repository.listTransfers(page: 1, pageSize: 20);

      emit(
        TransferListLoaded(
          transfers: result.data,
          currentPage: result.meta.page,
          totalPages: result.meta.totalPages,
          total: result.meta.total,
          hasMore: result.meta.hasNext,
        ),
      );

      _logger.i('✅ Transfers refreshed');
    } on AppException catch (e) {
      _logger.e('❌ Error refreshing transfers: ${e.message}');
      // Ne pas changer l'état si on a déjà des données
      if (state is! TransferListLoaded) {
        emit(TransferError(message: e.message, errorCode: e.code));
      }
    }
  }
}
