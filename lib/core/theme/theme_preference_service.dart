import 'package:shared_preferences/shared_preferences.dart';

/// Service pour gérer la sauvegarde et le chargement du thème
class ThemePreferencesService {
  static const String _themeKey = 'theme_mode';
  static ThemePreferencesService? _instance;
  final SharedPreferences _prefs;

  ThemePreferencesService._(this._prefs);

  /// Obtenir l'instance singleton du service
  static Future<ThemePreferencesService> getInstance() async {
    if (_instance != null) return _instance!;

    final prefs = await SharedPreferences.getInstance();
    _instance = ThemePreferencesService._(prefs);
    return _instance!;
  }

  /// Obtenir le thème sauvegardé
  /// Retourne: 'light', 'dark', ou 'system'
  String getThemeMode() {
    return _prefs.getString(_themeKey) ?? 'system';
  }

  /// Sauvegarder le thème
  Future<bool> setThemeMode(String themeMode) async {
    return await _prefs.setString(_themeKey, themeMode);
  }

  /// Effacer la préférence (retour au mode système)
  Future<bool> clearThemeMode() async {
    return await _prefs.remove(_themeKey);
  }
}
