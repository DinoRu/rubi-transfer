/// Country BLoC
///
/// Gère l'état des pays depuis l'API
library;

import 'package:equatable/equatable.dart';

// ==================== Events ====================

abstract class CountryEvent extends Equatable {
  const CountryEvent();

  @override
  List<Object?> get props => [];
}

/// Charger tous les pays
class CountryLoadAll extends CountryEvent {
  final bool activeOnly;

  const CountryLoadAll({this.activeOnly = true});

  @override
  List<Object?> get props => [activeOnly];
}

/// Charger les pays par devise
class CountryLoadByCurrency extends CountryEvent {
  final String currencyCode;

  const CountryLoadByCurrency({required this.currencyCode});

  @override
  List<Object?> get props => [currencyCode];
}

/// Charger les pays d'envoi
class CountryLoadSendFrom extends CountryEvent {
  const CountryLoadSendFrom();
}

/// Charger les pays de destination
class CountryLoadSendTo extends CountryEvent {
  const CountryLoadSendTo();
}

/// Obtenir un pays par code
class CountryGetByCode extends CountryEvent {
  final String countryCode;

  const CountryGetByCode({required this.countryCode});

  @override
  List<Object?> get props => [countryCode];
}
