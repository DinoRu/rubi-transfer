import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logger/logger.dart';

import '../../../core/exceptions/app_exception.dart';
import '../../../data/models/payment_models.dart';
import '../../../data/repositories/payment_account_repository.dart';

part 'payment_account_event.dart';
part 'payment_account_state.dart';

class PaymentAccountBloc
    extends Bloc<PaymentAccountEvent, PaymentAccountState> {
  final PaymentAccountRepository _repository;
  final Logger _logger = Logger();
  PaymentAccountBloc({PaymentAccountRepository? repository})
    : _repository = repository ?? PaymentAccountRepository(),
      super(PaymentAccountInitial()) {
    on<PaymentAccountGetForTransfer>(_onGetForTransfer);
  }

  Future<void> _onGetForTransfer(
    PaymentAccountGetForTransfer event,
    Emitter<PaymentAccountState> emit,
  ) async {
    try {
      _logger.d('💳 Getting account for transfer');
      emit(PaymentAccountLoading(message: 'Recherche du compte...'));

      final account = await _repository.getAccountForTransfer(
        paymentMethodId: event.paymentMethodId,
        amount: event.amount,
      );

      emit(
        PaymentAccountLoaded(
          account: account,
          paymentMethodId: event.paymentMethodId,
          amount: event.amount,
        ),
      );

      _logger.i('✅ Account obtained: ${account.accountName}');
    } on ApiException catch (e) {
      _logger.e('❌ Error getting account: ${e.message}');
      emit(PaymentAccountError(message: e.message));
    }
  }
}
