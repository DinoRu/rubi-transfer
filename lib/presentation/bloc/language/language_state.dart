import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class LanguageState extends Equatable {
  final Locale locale;

  const LanguageState({required this.locale});

  // Langues disponibles
  static const frenchLocale = Locale('fr', 'FR');
  static const russianLocale = Locale('ru', 'RU');
  static const englishLocale = Locale('en', 'US');

  bool get isFrench => locale.languageCode == 'fr';
  bool get isRussian => locale.languageCode == 'ru';
  bool get isEnglish => locale.languageCode == 'en';

  String get languageCode => locale.languageCode;

  String get displayName {
    switch (languageCode) {
      case 'fr':
        return 'Français';
      case 'ru':
        return 'Русский';
      case 'en':
        return 'English';
      default:
        return 'Français';
    }
  }

  LanguageState copyWith({Locale? locale}) {
    return LanguageState(locale: locale ?? this.locale);
  }

  @override
  List<Object?> get props => [locale];
}
