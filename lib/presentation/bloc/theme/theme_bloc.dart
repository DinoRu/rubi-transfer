import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:rubbi_transfer_app/presentation/bloc/theme/theme_state.dart';

import '../../../core/theme/theme_preference_service.dart';

part 'theme_event.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final ThemePreferencesService _preferencesService;
  ThemeBloc(this._preferencesService) : super(const ThemeState()) {
    on<ThemeLoaded>(_onThemeLoaded);
    on<ThemeChanged>(_onThemeChanged);
  }

  /// Charger le thème sauvegardé au démarrage
  Future<void> _onThemeLoaded(
    ThemeLoaded event,
    Emitter<ThemeState> emit,
  ) async {
    final savedTheme = _preferencesService.getThemeMode();
    final themeMode = _stringToThemeMode(savedTheme);
    emit(state.copyWith(themeMode: themeMode));
  }

  /// Changer le thème et le sauvegarder
  Future<void> _onThemeChanged(
    ThemeChanged event,
    Emitter<ThemeState> emit,
  ) async {
    // Sauvegarder la préférence
    final themeModeString = _themeModeToString(event.themeMode);
    await _preferencesService.setThemeMode(themeModeString);

    // Mettre à jour l'état
    emit(state.copyWith(themeMode: event.themeMode));
  }

  /// Convertir une string en ThemeMode
  ThemeMode _stringToThemeMode(String themeMode) {
    switch (themeMode) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }

  /// Convertir un ThemeMode en string
  String _themeModeToString(ThemeMode themeMode) {
    switch (themeMode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
      default:
        return 'system';
    }
  }
}
