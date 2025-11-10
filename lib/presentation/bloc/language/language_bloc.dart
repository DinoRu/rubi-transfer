import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'language_event.dart';
import 'language_state.dart';

class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  static const String _languageKey = 'selected_language';

  LanguageBloc()
    : super(const LanguageState(locale: LanguageState.frenchLocale)) {
    on<LoadLanguage>(_onLoadLanguage);
    on<ChangeLanguage>(_onChangeLanguage);
  }

  Future<void> _onLoadLanguage(
    LoadLanguage event,
    Emitter<LanguageState> emit,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedLanguage = prefs.getString(_languageKey);

      if (savedLanguage != null) {
        final locale = _getLocaleFromCode(savedLanguage);
        emit(LanguageState(locale: locale));
      } else {
        // Utiliser la langue du système par défaut
        final systemLocale = WidgetsBinding.instance.platformDispatcher.locale;
        final supportedLanguage = _getSupportedLanguage(
          systemLocale.languageCode,
        );
        final locale = _getLocaleFromCode(supportedLanguage);
        emit(LanguageState(locale: locale));

        // Sauvegarder la langue détectée
        await prefs.setString(_languageKey, supportedLanguage);
      }
    } catch (e) {
      emit(const LanguageState(locale: LanguageState.frenchLocale));
    }
  }

  Future<void> _onChangeLanguage(
    ChangeLanguage event,
    Emitter<LanguageState> emit,
  ) async {
    try {
      final locale = _getLocaleFromCode(event.languageCode);
      emit(LanguageState(locale: locale));

      // Sauvegarder la préférence
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_languageKey, event.languageCode);
    } catch (e) {
      // En cas d'erreur, garder l'état actuel
      print('Error changing language: $e');
    }
  }

  Locale _getLocaleFromCode(String code) {
    switch (code) {
      case 'fr':
        return LanguageState.frenchLocale;
      case 'ru':
        return LanguageState.russianLocale;
      case 'en':
        return LanguageState.englishLocale;
      default:
        return LanguageState.frenchLocale;
    }
  }

  String _getSupportedLanguage(String systemLanguage) {
    // Vérifier si la langue du système est supportée
    switch (systemLanguage.toLowerCase()) {
      case 'fr':
        return 'fr';
      case 'ru':
        return 'ru';
      case 'en':
        return 'en';
      default:
        return 'fr'; // Français par défaut si langue non supportée
    }
  }
}
