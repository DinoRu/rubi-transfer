// ==================== BLoC ====================
library;

import 'package:bloc/bloc.dart';
import 'package:logger/logger.dart';
import '../../../core/exceptions/app_exception.dart';
import '../../../data/repositories/country_repository.dart';
import 'country_event.dart';
import 'country_state.dart';

class CountryBloc extends Bloc<CountryEvent, CountryState> {
  final CountryRepository _repository;
  final Logger _logger;

  CountryBloc({CountryRepository? repository})
    : _repository = repository ?? CountryRepository(),
      _logger = Logger(),
      super(const CountryInitial()) {
    on<CountryLoadAll>(_onLoadAll);
    on<CountryLoadByCurrency>(_onLoadByCurrency);
    on<CountryLoadSendFrom>(_onLoadSendFrom);
    on<CountryLoadSendTo>(_onLoadSendTo);
    on<CountryGetByCode>(_onGetByCode);
  }

  Future<void> _onLoadAll(
    CountryLoadAll event,
    Emitter<CountryState> emit,
  ) async {
    try {
      _logger.d('🌍 Loading all countries');
      emit(const CountryLoading(message: 'Chargement des pays...'));

      final countries = await _repository.getAllCountries(
        activeOnly: event.activeOnly,
      );

      emit(CountryLoaded(countries: countries, filterInfo: 'Tous les pays'));

      _logger.i('✅ Loaded ${countries.length} countries');
    } on ApiException catch (e) {
      _logger.e('❌ Error loading countries: ${e.message}');
      emit(CountryError(message: e.message, errorCode: e.code));
    }
  }

  Future<void> _onLoadByCurrency(
    CountryLoadByCurrency event,
    Emitter<CountryState> emit,
  ) async {
    try {
      _logger.d('🌍 Loading countries for currency: ${event.currencyCode}');
      emit(const CountryLoading(message: 'Chargement...'));

      final countries = await _repository.getSendableCountriesByCurrency(
        currencyCode: event.currencyCode,
      );

      emit(
        CountryLoaded(
          countries: countries,
          filterInfo: 'Devise: ${event.currencyCode}',
        ),
      );

      _logger.i(
        '✅ Loaded ${countries.length} countries for ${event.currencyCode}',
      );
    } on ApiException catch (e) {
      _logger.e('❌ Error loading countries by currency: ${e.message}');
      emit(CountryError(message: e.message, errorCode: e.code));
    }
  }

  Future<void> _onLoadSendFrom(
    CountryLoadSendFrom event,
    Emitter<CountryState> emit,
  ) async {
    try {
      _logger.d('🌍 Loading send-from countries');
      emit(const CountryLoading(message: 'Chargement...'));

      final countries = await _repository.getSendFromCountries();

      emit(CountryLoaded(countries: countries, filterInfo: "Pays d'envoi"));

      _logger.i('✅ Loaded ${countries.length} send-from countries');
    } on ApiException catch (e) {
      _logger.e('❌ Error loading send-from countries: ${e.message}');
      emit(CountryError(message: e.message, errorCode: e.code));
    }
  }

  Future<void> _onLoadSendTo(
    CountryLoadSendTo event,
    Emitter<CountryState> emit,
  ) async {
    try {
      _logger.d('🌍 Loading send-to countries');
      emit(const CountryLoading(message: 'Chargement...'));

      final countries = await _repository.getSendToCountries();

      emit(
        CountryLoaded(countries: countries, filterInfo: 'Pays de destination'),
      );

      _logger.i('✅ Loaded ${countries.length} send-to countries');
    } on ApiException catch (e) {
      _logger.e('❌ Error loading send-to countries: ${e.message}');
      emit(CountryError(message: e.message, errorCode: e.code));
    }
  }

  Future<void> _onGetByCode(
    CountryGetByCode event,
    Emitter<CountryState> emit,
  ) async {
    try {
      _logger.d('🌍 Getting country: ${event.countryCode}');
      emit(const CountryLoading(message: 'Chargement...'));

      final country = await _repository.getCountryByCode(event.countryCode);

      emit(CountryDetail(country: country));

      _logger.i('✅ Country loaded: ${country.name}');
    } on ApiException catch (e) {
      _logger.e('❌ Error loading country: ${e.message}');
      emit(CountryError(message: e.message, errorCode: e.code));
    }
  }
}
