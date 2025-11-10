import 'dart:convert';
import 'package:rubbi_transfer_app/data/models/transfer_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service de gestion des transferts avec persistance locale
class TransferService {
  static const String _transfersKey = 'saved_transfers';
  static const String _draftTransfersKey = 'draft_transfers';

  static TransferService? _instance;
  final SharedPreferences _prefs;

  // Cache en mémoire
  List<Transfer> _allTransfers = [];
  bool _isLoaded = false;

  TransferService._(this._prefs);

  /// Obtenir l'instance singleton
  static Future<TransferService> getInstance() async {
    if (_instance == null) {
      final prefs = await SharedPreferences.getInstance();
      _instance = TransferService._(prefs);
      await _instance!._loadTransfers();
    }
    return _instance!;
  }

  /// Charger tous les transferts depuis le stockage
  Future<void> _loadTransfers() async {
    if (_isLoaded) return;

    try {
      final transfersJson = _prefs.getString(_transfersKey);
      if (transfersJson != null) {
        final List<dynamic> decoded = json.decode(transfersJson);
        _allTransfers = decoded
            .map((e) => Transfer.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      _isLoaded = true;
    } catch (e) {
      print('Error loading transfers: $e');
      _allTransfers = [];
    }
  }

  /// Sauvegarder tous les transferts
  Future<void> _saveTransfers() async {
    try {
      final jsonList = _allTransfers.map((t) => t.toJson()).toList();
      final encoded = json.encode(jsonList);
      await _prefs.setString(_transfersKey, encoded);
    } catch (e) {
      print('Error saving transfers: $e');
    }
  }

  /// Sauvegarder un transfert (brouillon ou en attente de paiement)
  Future<Transfer> saveTransfer(Transfer transfer) async {
    await _loadTransfers();

    // Vérifier si le transfert existe déjà
    final index = _allTransfers.indexWhere((t) => t.id == transfer.id);

    if (index >= 0) {
      // Mettre à jour
      _allTransfers[index] = transfer.copyWith(updatedAt: DateTime.now());
    } else {
      // Ajouter
      _allTransfers.insert(0, transfer);
    }

    await _saveTransfers();
    return _allTransfers.firstWhere((t) => t.id == transfer.id);
  }

  /// Obtenir tous les transferts
  Future<List<Transfer>> getAllTransfers() async {
    await _loadTransfers();
    // Trier par date de création (plus récent en premier)
    _allTransfers.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return List.unmodifiable(_allTransfers);
  }

  /// Obtenir les transferts par statut
  Future<List<Transfer>> getTransfersByStatus(TransferStatus status) async {
    final all = await getAllTransfers();
    return all.where((t) => t.status == status).toList();
  }

  /// Obtenir les brouillons
  Future<List<Transfer>> getDrafts() async {
    return getTransfersByStatus(TransferStatus.draft);
  }

  /// Obtenir les transferts en attente de paiement
  Future<List<Transfer>> getAwaitingPayment() async {
    return getTransfersByStatus(TransferStatus.awaitingPayment);
  }

  /// Obtenir les transferts complétés
  Future<List<Transfer>> getCompletedTransfers() async {
    return getTransfersByStatus(TransferStatus.completed);
  }

  /// Obtenir les transferts en cours (en attente ou en traitement)
  Future<List<Transfer>> getPendingTransfers() async {
    final all = await getAllTransfers();
    return all
        .where(
          (t) =>
              t.status == TransferStatus.awaitingPayment ||
              t.status == TransferStatus.paymentReceived ||
              t.status == TransferStatus.processing,
        )
        .toList();
  }

  /// Obtenir un transfert par son ID
  Future<Transfer?> getTransferById(String id) async {
    await _loadTransfers();
    try {
      return _allTransfers.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Mettre à jour le statut d'un transfert
  Future<Transfer?> updateTransferStatus(
    String transferId,
    TransferStatus newStatus, {
    String? transactionId,
  }) async {
    await _loadTransfers();

    final index = _allTransfers.indexWhere((t) => t.id == transferId);
    if (index < 0) return null;

    final updated = _allTransfers[index].copyWith(
      status: newStatus,
      updatedAt: DateTime.now(),
      transactionId: transactionId ?? _allTransfers[index].transactionId,
    );

    _allTransfers[index] = updated;
    await _saveTransfers();

    return updated;
  }

  /// Supprimer un transfert
  Future<bool> deleteTransfer(String transferId) async {
    await _loadTransfers();

    final index = _allTransfers.indexWhere((t) => t.id == transferId);
    if (index < 0) return false;

    _allTransfers.removeAt(index);
    await _saveTransfers();
    return true;
  }

  /// Annuler un transfert
  Future<Transfer?> cancelTransfer(String transferId) async {
    return updateTransferStatus(transferId, TransferStatus.cancelled);
  }

  /// Nettoyer les vieux brouillons (plus de 30 jours)
  Future<int> cleanOldDrafts({int daysOld = 30}) async {
    await _loadTransfers();

    final cutoffDate = DateTime.now().subtract(Duration(days: daysOld));
    final oldDrafts = _allTransfers
        .where(
          (t) =>
              t.status == TransferStatus.draft &&
              t.createdAt.isBefore(cutoffDate),
        )
        .toList();

    for (final draft in oldDrafts) {
      _allTransfers.removeWhere((t) => t.id == draft.id);
    }

    if (oldDrafts.isNotEmpty) {
      await _saveTransfers();
    }

    return oldDrafts.length;
  }

  /// Obtenir les statistiques
  Future<TransferStatistics> getStatistics() async {
    await _loadTransfers();

    final completed = _allTransfers
        .where((t) => t.status == TransferStatus.completed)
        .toList();

    final pending = _allTransfers
        .where(
          (t) =>
              t.status == TransferStatus.awaitingPayment ||
              t.status == TransferStatus.paymentReceived ||
              t.status == TransferStatus.processing,
        )
        .toList();

    final drafts = _allTransfers
        .where((t) => t.status == TransferStatus.draft)
        .toList();

    final totalSent = completed.fold<double>(0, (sum, t) => sum + t.sendAmount);

    final totalFees = completed.fold<double>(0, (sum, t) => sum + t.fees);

    return TransferStatistics(
      totalTransfers: _allTransfers.length,
      completedCount: completed.length,
      pendingCount: pending.length,
      draftsCount: drafts.length,
      totalAmountSent: totalSent,
      totalFeesPaid: totalFees,
    );
  }

  /// Nettoyer tout le cache (pour tests)
  Future<void> clearAll() async {
    _allTransfers.clear();
    await _prefs.remove(_transfersKey);
    await _prefs.remove(_draftTransfersKey);
    _isLoaded = false;
  }
}

/// Statistiques des transferts
class TransferStatistics {
  final int totalTransfers;
  final int completedCount;
  final int pendingCount;
  final int draftsCount;
  final double totalAmountSent;
  final double totalFeesPaid;

  TransferStatistics({
    required this.totalTransfers,
    required this.completedCount,
    required this.pendingCount,
    required this.draftsCount,
    required this.totalAmountSent,
    required this.totalFeesPaid,
  });
}
