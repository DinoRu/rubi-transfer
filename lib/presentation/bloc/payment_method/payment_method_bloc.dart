// ==================== BLoC ====================

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'package:rubipay/data/models/payment_models.dart';

import '../../../core/exceptions/app_exception.dart';
import '../../../data/repositories/payment_account_repository.dart';
import '../../../data/repositories/payment_method_repository.dart';
import 'payment_method_event.dart';
import 'payment_method_state.dart';

class PaymentMethodBloc extends Bloc<PaymentMethodEvent, PaymentMethodState> {
  final PaymentMethodRepository _methodRepository;
  final PaymentAccountRepository _accountRepository;
  final Logger _logger;

  PaymentMethodBloc({
    PaymentMethodRepository? methodRepository,
    PaymentAccountRepository? accountRepository,
  }) : _methodRepository = methodRepository ?? PaymentMethodRepository(),
       _accountRepository = accountRepository ?? PaymentAccountRepository(),
       _logger = Logger(),
       super(const PaymentMethodInitial()) {
    on<PaymentMethodLoadAll>(_onLoadAll);
    on<PaymentMethodLoadByCountry>(_onLoadByCountry);
    on<PaymentMethodLoadSend>(_onLoadSend);
    on<PaymentMethodLoadReceive>(_onLoadReceive);
    on<PaymentMethodLoadByType>(_onLoadByType);
    on<PaymentMethodGetAccountForTransfer>(_onGetAccountForTransfer);
  }

  Future<void> _onLoadAll(
    PaymentMethodLoadAll event,
    Emitter<PaymentMethodState> emit,
  ) async {
    try {
      _logger.d('💳 Loading all payment methods');
      emit(const PaymentMethodLoading(message: 'Chargement des méthodes...'));

      final methods = await _methodRepository.getAllMethods(
        activeOnly: event.activeOnly,
      );

      emit(
        PaymentMethodLoaded(
          methods: methods,
          filterInfo: 'Toutes les méthodes',
        ),
      );

      _logger.i('✅ Loaded ${methods.length} payment methods');
    } on ApiException catch (e) {
      _logger.e('❌ Error loading payment methods: ${e.message}');
      emit(PaymentMethodError(message: e.message, errorCode: e.code));
    }
  }

  Future<void> _onLoadByCountry(
    PaymentMethodLoadByCountry event,
    Emitter<PaymentMethodState> emit,
  ) async {
    try {
      _logger.d('💳 Loading methods for country: ${event.countryCode}');
      emit(const PaymentMethodLoading(message: 'Chargement...'));

      final methods = await _methodRepository.getMethodsByCountry(
        countryCode: event.countryCode,
        activeOnly: event.activeOnly,
      );

      emit(
        PaymentMethodLoaded(
          methods: methods,
          filterInfo: 'Pays: ${event.countryCode}',
        ),
      );

      _logger.i('✅ Loaded ${methods.length} methods for ${event.countryCode}');
    } on ApiException catch (e) {
      _logger.e('❌ Error loading methods by country: ${e.message}');
      emit(PaymentMethodError(message: e.message, errorCode: e.code));
    }
  }

  Future<void> _onLoadSend(
    PaymentMethodLoadSend event,
    Emitter<PaymentMethodState> emit,
  ) async {
    try {
      _logger.d('💳 Loading send methods');
      emit(const PaymentMethodLoading(message: 'Chargement...'));

      final methods = await _methodRepository.getSendMethods(
        countryCode: event.countryCode,
      );

      emit(
        PaymentMethodLoaded(
          methods: methods,
          filterInfo: event.countryCode != null
              ? 'Envoi depuis ${event.countryCode}'
              : "Méthodes d'envoi",
        ),
      );

      _logger.i('✅ Loaded ${methods.length} send methods');
    } on ApiException catch (e) {
      _logger.e('❌ Error loading send methods: ${e.message}');
      emit(PaymentMethodError(message: e.message, errorCode: e.code));
    }
  }

  Future<void> _onLoadReceive(
    PaymentMethodLoadReceive event,
    Emitter<PaymentMethodState> emit,
  ) async {
    try {
      _logger.d('💳 Loading receive methods');
      emit(const PaymentMethodLoading(message: 'Chargement...'));

      final methods = await _methodRepository.getReceiveMethods(
        countryCode: event.countryCode,
      );

      emit(
        PaymentMethodLoaded(
          methods: methods,
          filterInfo: event.countryCode != null
              ? 'Réception en ${event.countryCode}'
              : 'Méthodes de réception',
        ),
      );

      _logger.i('✅ Loaded ${methods.length} receive methods');
    } on ApiException catch (e) {
      _logger.e('❌ Error loading receive methods: ${e.message}');
      emit(PaymentMethodError(message: e.message, errorCode: e.code));
    }
  }

  Future<void> _onLoadByType(
    PaymentMethodLoadByType event,
    Emitter<PaymentMethodState> emit,
  ) async {
    try {
      _logger.d('💳 Loading methods by type: ${event.type}');
      emit(const PaymentMethodLoading(message: 'Chargement...'));

      final methods = await _methodRepository.getMethodsByType(
        type: event.type,
        countryCode: event.countryCode,
      );

      emit(
        PaymentMethodLoaded(
          methods: methods,
          filterInfo: 'Type: ${event.type.displayType}',
        ),
      );

      _logger.i('✅ Loaded ${methods.length} methods of type ${event.type}');
    } on ApiException catch (e) {
      _logger.e('❌ Error loading methods by type: ${e.message}');
      emit(PaymentMethodError(message: e.message, errorCode: e.code));
    }
  }

  Future<void> _onGetAccountForTransfer(
    PaymentMethodGetAccountForTransfer event,
    Emitter<PaymentMethodState> emit,
  ) async {
    try {
      _logger.d('💳 Getting account for transfer');
      emit(
        const PaymentMethodAccountLoading(message: 'Recherche du compte...'),
      );

      final account = await _accountRepository.getAccountForTransfer(
        paymentMethodId: event.paymentMethodId,
        amount: event.amount,
      );

      emit(
        PaymentMethodAccountObtained(
          account: account,
          paymentMethodId: event.paymentMethodId,
          amount: event.amount,
        ),
      );

      _logger.i('✅ Account obtained: ${account.accountName}');
    } on ApiException catch (e) {
      _logger.e('❌ Error getting account: ${e.message}');
      emit(PaymentMethodError(message: e.message, errorCode: e.code));
    }
  }
}
