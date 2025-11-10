// local_storage_service.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/transfer_model.dart';

class LocalStorageService {
  static const String _transfersKey = 'pending_transfers';
  static const String _completedTransfersKey = 'completed_transfers';

  // Sauvegarder un transfert en attente
  static Future<void> savePendingTransfer(Transfer transfer) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> transfers = prefs.getStringList(_transfersKey) ?? [];

    // Vérifier si le transfert existe déjà
    transfers.removeWhere((jsonString) {
      final Map<String, dynamic> json = jsonDecode(jsonString);
      return json['id'] == transfer.id;
    });

    transfers.add(json.encode(transfer.toJson()));
    await prefs.setStringList(_transfersKey, transfers);
  }

  // Récupérer tous les transferts en attente
  static Future<List<Transfer>> getPendingTransfers() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> transfers = prefs.getStringList(_transfersKey) ?? [];

    return transfers
        .map((jsonString) {
          try {
            final Map<String, dynamic> json = jsonDecode(jsonString);
            return Transfer.fromJson(json);
          } catch (e) {
            print('Erreur de décodage: $e');
            return null;
          }
        })
        .where((transfer) => transfer != null)
        .cast<Transfer>()
        .toList();
  }

  // Marquer un transfert comme complété
  static Future<void> markTransferAsCompleted(Transfer transfer) async {
    // Supprimer des transferts en attente
    await removePendingTransfer(transfer.id);

    // Ajouter aux transferts complétés
    final prefs = await SharedPreferences.getInstance();
    final List<String> completed =
        prefs.getStringList(_completedTransfersKey) ?? [];

    final completedTransfer = transfer.copyWith(
      status: TransferStatus.completed,
      updatedAt: DateTime.now(),
    );

    completed.add(json.encode(completedTransfer.toJson()));
    await prefs.setStringList(_completedTransfersKey, completed);
  }

  // Supprimer un transfert en attente
  static Future<void> removePendingTransfer(String transferId) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> transfers = prefs.getStringList(_transfersKey) ?? [];

    transfers.removeWhere((jsonString) {
      try {
        final Map<String, dynamic> json = jsonDecode(jsonString);
        return json['id'] == transferId;
      } catch (e) {
        return false;
      }
    });

    await prefs.setStringList(_transfersKey, transfers);
  }

  // Vérifier si un transfert existe
  static Future<bool> transferExists(String transferId) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> transfers = prefs.getStringList(_transfersKey) ?? [];

    return transfers.any((jsonString) {
      try {
        final Map<String, dynamic> json = jsonDecode(jsonString);
        return json['id'] == transferId;
      } catch (e) {
        return false;
      }
    });
  }

  // Compter les transferts en attente
  static Future<int> getPendingTransfersCount() async {
    final transfers = await getPendingTransfers();
    return transfers.length;
  }

  // Effacer tous les transferts (pour le débogage)
  static Future<void> clearAllTransfers() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_transfersKey);
    await prefs.remove(_completedTransfersKey);
  }
}
