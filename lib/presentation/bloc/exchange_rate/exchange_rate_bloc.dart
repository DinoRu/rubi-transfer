// ==================== BLoC ====================

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';

import '../../../core/exceptions/app_exception.dart';
import '../../../data/models/api_models.dart';
import '../../../data/repositories/exchange_rate_repository.dart';
import 'exchange_rate_event.dart';
import 'exchange_rate_state.dart';

class ExchangeRateBloc extends Bloc<ExchangeRateEvent, ExchangeRateState> {
  final ExchangeRateRepository _repository;
  final Logger _logger;

  ExchangeRateBloc({ExchangeRateRepository? repository})
    : _repository = repository ?? ExchangeRateRepository(),
      _logger = Logger(),
      super(const ExchangeRateInitial()) {
    on<ExchangeRateLoadAll>(_onLoadAll);
    on<ExchangeRateRefresh>(_onRefresh);
    on<ExchangeRateLoadSpecific>(_onLoadSpecific);
    on<ExchangeRateCalculate>(_onCalculate);
  }

  Future<void> _onLoadAll(
    ExchangeRateLoadAll event,
    Emitter<ExchangeRateState> emit,
  ) async {
    try {
      _logger.d('📊 Loading all exchange rates');
      emit(const ExchangeRateLoading());

      final rates = await _repository.getAllCurrentRates();

      emit(ExchangeRateLoaded(rates: rates, lastUpdated: DateTime.now()));

      _logger.i('✅ Exchange rates loaded: ${rates.length}');
    } on ApiException catch (e) {
      _logger.e('❌ Error loading rates: ${e.message}');
      emit(ExchangeRateError(message: e.message));
    }
  }

  Future<void> _onRefresh(
    ExchangeRateRefresh event,
    Emitter<ExchangeRateState> emit,
  ) async {
    try {
      _logger.d('🔄 Refreshing exchange rates');

      final rates = await _repository.getAllCurrentRates();

      emit(ExchangeRateLoaded(rates: rates, lastUpdated: DateTime.now()));

      _logger.i('✅ Exchange rates refreshed');
    } on AppException catch (e) {
      _logger.e('❌ Error refreshing rates: ${e.message}');
      // Ne pas changer l'état si on a déjà des données
      if (state is! ExchangeRateLoaded) {
        emit(ExchangeRateError(message: e.message));
      }
    }
  }

  Future<void> _onLoadSpecific(
    ExchangeRateLoadSpecific event,
    Emitter<ExchangeRateState> emit,
  ) async {
    try {
      _logger.d(
        '📊 Loading specific rate: ${event.fromCurrency} -> ${event.toCurrency}',
      );

      final rate = await _repository.getCurrentRate(
        fromCurrency: event.fromCurrency,
        toCurrency: event.toCurrency,
      );

      // Mettre à jour la liste des taux
      if (state is ExchangeRateLoaded) {
        final currentState = state as ExchangeRateLoaded;
        final updatedRates = [...currentState.rates];

        // Remplacer ou ajouter le taux
        final index = updatedRates.indexWhere(
          (r) =>
              r.fromCurrency == rate.fromCurrency &&
              r.toCurrency == rate.toCurrency,
        );

        if (index != -1) {
          updatedRates[index] = rate;
        } else {
          updatedRates.add(rate);
        }

        emit(
          ExchangeRateLoaded(rates: updatedRates, lastUpdated: DateTime.now()),
        );
      } else {
        emit(ExchangeRateLoaded(rates: [rate], lastUpdated: DateTime.now()));
      }

      _logger.i('✅ Specific rate loaded');
    } on AppException catch (e) {
      _logger.e('❌ Error loading specific rate: ${e.message}');
      emit(ExchangeRateError(message: e.message));
    }
  }

  Future<void> _onCalculate(
    ExchangeRateCalculate event,
    Emitter<ExchangeRateState> emit,
  ) async {
    try {
      _logger.d(
        '💱 Calculating: ${event.amount} ${event.fromCurrency} -> ${event.toCurrency}',
      );

      final request = ExchangeCalculateRequest(
        fromCurrency: event.fromCurrency,
        toCurrency: event.toCurrency,
        amount: event.amount,
      );

      final result = await _repository.calculateExchange(request);

      emit(ExchangeRateCalculated(calculation: result));

      _logger.i(
        '✅ Calculation done: ${result.amountReceived} ${result.toCurrency}',
      );
    } on AppException catch (e) {
      _logger.e('❌ Error calculating: ${e.message}');
      emit(ExchangeRateError(message: e.message));
    }
  }
}
