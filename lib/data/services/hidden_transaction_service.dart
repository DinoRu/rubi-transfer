import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class HiddenTransactionsService {
  static const String _hiddenTransactionsKey = 'hidden_transactions';
  static HiddenTransactionsService? _instance;
  final SharedPreferences _prefs;

  HiddenTransactionsService._(this._prefs);

  /// Obtenir l'instance singleton du service
  static Future<HiddenTransactionsService> getInstance() async {
    if (_instance != null) return _instance!;

    final prefs = await SharedPreferences.getInstance();
    _instance = HiddenTransactionsService._(prefs);
    return _instance!;
  }

  /// Obtenir la liste des IDs de transactions cachées
  List<String> getHiddenTransactionIds() {
    final jsonString = _prefs.getString(_hiddenTransactionsKey);
    if (jsonString == null) return [];

    try {
      final List<dynamic> decoded = json.decode(jsonString);
      return decoded.cast<String>();
    } catch (e) {
      print('Erreur lors de la lecture des transactions cachées: $e');
      return [];
    }
  }

  /// Cacher une transaction
  Future<bool> hideTransaction(String transactionId) async {
    final hiddenIds = getHiddenTransactionIds();

    // Ne pas ajouter si déjà caché
    if (hiddenIds.contains(transactionId)) {
      return true;
    }

    hiddenIds.add(transactionId);
    return await _saveHiddenIds(hiddenIds);
  }

  /// Afficher une transaction cachée
  Future<bool> unhideTransaction(String transactionId) async {
    final hiddenIds = getHiddenTransactionIds();
    hiddenIds.remove(transactionId);
    return await _saveHiddenIds(hiddenIds);
  }

  /// Vérifier si une transaction est cachée
  bool isHidden(String transactionId) {
    return getHiddenTransactionIds().contains(transactionId);
  }

  /// Obtenir le nombre de transactions cachées
  int getHiddenCount() {
    return getHiddenTransactionIds().length;
  }

  /// Effacer toutes les transactions cachées
  Future<bool> clearAllHidden() async {
    return await _prefs.remove(_hiddenTransactionsKey);
  }

  /// Sauvegarder les IDs cachés
  Future<bool> _saveHiddenIds(List<String> ids) async {
    try {
      final jsonString = json.encode(ids);
      return await _prefs.setString(_hiddenTransactionsKey, jsonString);
    } catch (e) {
      print('Erreur lors de la sauvegarde des transactions cachées: $e');
      return false;
    }
  }
}
