import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// État du thème de l'application
class ThemeState extends Equatable {
  final ThemeMode themeMode;

  const ThemeState({this.themeMode = ThemeMode.system});

  /// Copier l'état avec de nouvelles valeurs
  ThemeState copyWith({ThemeMode? themeMode}) {
    return ThemeState(themeMode: themeMode ?? this.themeMode);
  }

  @override
  List<Object?> get props => [themeMode];

  /// Helper pour savoir si le mode est light
  bool get isLight => themeMode == ThemeMode.light;

  /// Helper pour savoir si le mode est dark
  bool get isDark => themeMode == ThemeMode.dark;

  /// Helper pour savoir si le mode est system
  bool get isSystem => themeMode == ThemeMode.system;
}
