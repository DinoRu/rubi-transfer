import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logger/logger.dart';

import '../../../core/exceptions/app_exception.dart';
import '../../../data/models/payment_models.dart';
import '../../../data/repositories/payment_method_repository.dart';

part 'receive_method_event.dart';
part 'receive_method_state.dart';

class ReceiveMethodBloc extends Bloc<ReceiveMethodEvent, ReceiveMethodState> {
  final PaymentMethodRepository _methodRepository;
  final Logger _logger = Logger();
  ReceiveMethodBloc({PaymentMethodRepository? methodRepository})
    : _methodRepository = methodRepository ?? PaymentMethodRepository(),
      super(ReceiveMethodInitial()) {
    on<ReceiveMethodLoad>(_onLoadReceiveMethods);
  }

  Future<void> _onLoadReceiveMethods(
    ReceiveMethodLoad event,
    Emitter<ReceiveMethodState> emit,
  ) async {
    try {
      _logger.d('💳 Loading receive methods for country: ${event.countryCode}');
      emit(ReceiveMethodLoading(message: 'Loading receive methods...'));

      final methods = await _methodRepository.getMethodsByCountry(
        countryCode: event.countryCode,
        activeOnly: event.activeOnly,
      );

      emit(ReceiveMethodLoaded(methods: methods));

      _logger.i('✅ Loaded ${methods.length} receive methods');
    } on ApiException catch (e) {
      _logger.e('❌ Error loading receive methods: ${e.message}');
      emit(ReceiveMethodError(message: e.message));
    }
  }
}
