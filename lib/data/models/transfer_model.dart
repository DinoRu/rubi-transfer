import '../../../core/data/country_data.dart';

/// Statuts possibles d'un transfert
enum TransferStatus {
  draft,
  awaitingPayment,
  paymentReceived,
  processing,
  completed,
  failed,
  cancelled,
}

/// Modèle complet d'un transfert
class Transfer {
  final String id;
  final DateTime createdAt;
  final DateTime? updatedAt;

  // Informations d'envoi
  final double sendAmount;
  final String sendCurrency;

  // Informations de réception
  final double receiveAmount;
  final String receiveCurrency;

  // Bénéficiaire
  final String recipientName;
  final String recipientPhone;
  final String recipientCountryCode;
  final String recipientMethodId;

  // Expéditeur
  final String senderMethodId;
  final String? paymentAccountId;

  // Détails financiers
  final double exchangeRate;
  final double fees;
  final double totalAmount;

  // Statut
  final TransferStatus status;
  final String? transactionId;

  Transfer({
    required this.id,
    required this.createdAt,
    this.updatedAt,
    required this.sendAmount,
    required this.sendCurrency,
    required this.receiveAmount,
    required this.receiveCurrency,
    required this.recipientName,
    required this.recipientPhone,
    required this.recipientCountryCode,
    required this.recipientMethodId,
    required this.senderMethodId,
    this.paymentAccountId,
    required this.exchangeRate,
    required this.fees,
    required this.totalAmount,
    required this.status,
    this.transactionId,
  });

  /// Créer un nouveau transfert (brouillon)
  factory Transfer.draft({
    required double sendAmount,
    required String sendCurrency,
    required double receiveAmount,
    required String receiveCurrency,
    required String recipientName,
    required String recipientPhone,
    required Country recipientCountry,
    required PaymentMethod recipientMethod,
    required PaymentMethod senderMethod,
    String? paymentAccountId,
    required double exchangeRate,
    required double fees,
  }) {
    final now = DateTime.now();
    final id = 'RTF${now.millisecondsSinceEpoch}';

    return Transfer(
      id: id,
      createdAt: now,
      sendAmount: sendAmount,
      sendCurrency: sendCurrency,
      receiveAmount: receiveAmount,
      receiveCurrency: receiveCurrency,
      recipientName: recipientName,
      recipientPhone: recipientPhone,
      recipientCountryCode: recipientCountry.code,
      recipientMethodId: recipientMethod.id,
      senderMethodId: senderMethod.id,
      paymentAccountId: paymentAccountId,
      exchangeRate: exchangeRate,
      fees: fees,
      totalAmount: sendAmount + fees,
      status: TransferStatus.draft,
    );
  }

  /// Copier avec modifications
  Transfer copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    double? sendAmount,
    String? sendCurrency,
    double? receiveAmount,
    String? receiveCurrency,
    String? recipientName,
    String? recipientPhone,
    String? recipientCountryCode,
    String? recipientMethodId,
    String? senderMethodId,
    String? paymentAccountId,
    double? exchangeRate,
    double? fees,
    double? totalAmount,
    TransferStatus? status,
    String? transactionId,
  }) {
    return Transfer(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
      sendAmount: sendAmount ?? this.sendAmount,
      sendCurrency: sendCurrency ?? this.sendCurrency,
      receiveAmount: receiveAmount ?? this.receiveAmount,
      receiveCurrency: receiveCurrency ?? this.receiveCurrency,
      recipientName: recipientName ?? this.recipientName,
      recipientPhone: recipientPhone ?? this.recipientPhone,
      recipientCountryCode: recipientCountryCode ?? this.recipientCountryCode,
      recipientMethodId: recipientMethodId ?? this.recipientMethodId,
      senderMethodId: senderMethodId ?? this.senderMethodId,
      paymentAccountId: paymentAccountId ?? this.paymentAccountId,
      exchangeRate: exchangeRate ?? this.exchangeRate,
      fees: fees ?? this.fees,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      transactionId: transactionId ?? this.transactionId,
    );
  }

  /// Vérifier si le transfert peut être repris
  bool get canBeResumed {
    return status == TransferStatus.draft ||
        status == TransferStatus.awaitingPayment;
  }

  /// Vérifier si le transfert peut être annulé
  bool get canBeCancelled {
    return status == TransferStatus.draft ||
        status == TransferStatus.awaitingPayment;
  }

  /// Obtenir le label du statut en français
  String get statusLabel {
    switch (status) {
      case TransferStatus.draft:
        return 'Brouillon';
      case TransferStatus.awaitingPayment:
        return 'En attente de paiement';
      case TransferStatus.paymentReceived:
        return 'Paiement reçu';
      case TransferStatus.processing:
        return 'En cours';
      case TransferStatus.completed:
        return 'Terminé';
      case TransferStatus.failed:
        return 'Échoué';
      case TransferStatus.cancelled:
        return 'Annulé';
    }
  }

  /// Sérialisation JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'sendAmount': sendAmount,
      'sendCurrency': sendCurrency,
      'receiveAmount': receiveAmount,
      'receiveCurrency': receiveCurrency,
      'recipientName': recipientName,
      'recipientPhone': recipientPhone,
      'recipientCountryCode': recipientCountryCode,
      'recipientMethodId': recipientMethodId,
      'senderMethodId': senderMethodId,
      'paymentAccountId': paymentAccountId,
      'exchangeRate': exchangeRate,
      'fees': fees,
      'totalAmount': totalAmount,
      'status': status.name,
      'transactionId': transactionId,
    };
  }

  /// Désérialisation JSON
  factory Transfer.fromJson(Map<String, dynamic> json) {
    return Transfer(
      id: json['id'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
      sendAmount: (json['sendAmount'] as num).toDouble(),
      sendCurrency: json['sendCurrency'] as String,
      receiveAmount: (json['receiveAmount'] as num).toDouble(),
      receiveCurrency: json['receiveCurrency'] as String,
      recipientName: json['recipientName'] as String,
      recipientPhone: json['recipientPhone'] as String,
      recipientCountryCode: json['recipientCountryCode'] as String,
      recipientMethodId: json['recipientMethodId'] as String,
      senderMethodId: json['senderMethodId'] as String,
      paymentAccountId: json['paymentAccountId'] as String?,
      exchangeRate: (json['exchangeRate'] as num).toDouble(),
      fees: (json['fees'] as num).toDouble(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      status: TransferStatus.values.firstWhere((e) => e.name == json['status']),
      transactionId: json['transactionId'] as String?,
    );
  }
}
