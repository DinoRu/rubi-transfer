// ==================== States ====================
library;

import 'package:equatable/equatable.dart';

import '../../../data/models/api_models.dart';

abstract class CountryState extends Equatable {
  const CountryState();

  @override
  List<Object?> get props => [];
}

/// État initial
class CountryInitial extends CountryState {
  const CountryInitial();
}

/// Chargement
class CountryLoading extends CountryState {
  final String? message;

  const CountryLoading({this.message});

  @override
  List<Object?> get props => [message];
}

/// Pays chargés
class CountryLoaded extends CountryState {
  final List<Country> countries;
  final String? filterInfo;

  const CountryLoaded({required this.countries, this.filterInfo});

  @override
  List<Object?> get props => [countries, filterInfo];

  /// Pays groupés par devise
  Map<String, List<Country>> get groupedByCurrency {
    final Map<String, List<Country>> grouped = {};
    for (final country in countries) {
      grouped.putIfAbsent(country.currencyCode!, () => []).add(country);
    }
    return grouped;
  }

  /// Pays actifs uniquement
  List<Country> get activeCountries =>
      countries.where((c) => c.isActive).toList();

  /// Pays pouvant envoyer
  List<Country> get sendFromCountries =>
      countries.where((c) => c.canSendFrom).toList();

  /// Pays pouvant recevoir
  List<Country> get sendToCountries =>
      countries.where((c) => c.canSendTo).toList();
}

/// Un pays spécifique obtenu
class CountryDetail extends CountryState {
  final Country country;

  const CountryDetail({required this.country});

  @override
  List<Object?> get props => [country];
}

/// Erreur
class CountryError extends CountryState {
  final String message;
  final String? errorCode;

  const CountryError({required this.message, this.errorCode});

  @override
  List<Object?> get props => [message, errorCode];
}
