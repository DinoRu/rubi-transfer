import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logger/logger.dart';

import '../../../data/models/api_models.dart';
import '../../../data/repositories/transfer_repository.dart';

part 'quote_event.dart';
part 'quote_state.dart';

class QuoteBloc extends Bloc<QuoteEvent, QuoteState> {
  final TransferRepository _repository;
  final Logger _logger;
  QuoteBloc({TransferRepository? repository})
    : _repository = repository ?? TransferRepository(),
      _logger = Logger(),
      super(const QuoteInitial()) {
    on<QuoteGet>(_onGetQuote);
  }

  Future<void> _onGetQuote(QuoteGet event, Emitter<QuoteState> emit) async {
    try {
      _logger.d('💰 Getting quote: ${event.sendAmount} ${event.sendCurrency}');
      emit(const QuoteLoading(message: 'Calcul du devis...'));

      final request = TransferQuoteRequest(
        sendAmount: event.sendAmount,
        sendCurrency: event.sendCurrency,
        receiveCurrency: event.receiveCurrency,
      );

      final quote = await _repository.getQuote(request);

      emit(QuoteLoaded(quote: quote));

      _logger.i(
        '✅ Quote loaded: ${quote.receiveAmount} ${quote.receiveCurrency}',
      );
    } catch (e) {
      _logger.e('❌ Error getting quote: ${e.toString()}');
      emit(QuoteInitial());
    }
  }
}
