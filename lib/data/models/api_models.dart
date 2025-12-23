/// Models pour l'API RubiTransfer
///
/// Tous les models pour Currency, ExchangeRate, Country, Transfer
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'payment_models.dart';

part 'api_models.freezed.dart';
part 'api_models.g.dart';

// ==================== Currency ====================

@freezed
class Currency with _$Currency {
  const factory Currency({
    required String id,
    required String code,
    required String name_fr,
    required String symbol,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _Currency;

  factory Currency.fromJson(Map<String, dynamic> json) =>
      _$CurrencyFromJson(json);
}

// ==================== Exchange Rate ====================

@freezed
class ExchangeRate with _$ExchangeRate {
  const factory ExchangeRate({
    @JsonKey(name: 'from_currency') required String fromCurrency,
    @JsonKey(name: 'to_currency') required String toCurrency,
    required double rate,
    @JsonKey(name: 'markup_percentage') double? markupPercentage, // ← ?
    @JsonKey(name: 'effective_rate') double? effectiveRate, // ← ?
    @JsonKey(name: 'is_active') bool? isActive,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _ExchangeRate;

  factory ExchangeRate.fromJson(Map<String, dynamic> json) =>
      _$ExchangeRateFromJson(json);

  const ExchangeRate._();

  /// Formater le taux
  String get formattedRate => rate.toStringAsFixed(2);

  /// Obtenir la paire de devises
  String get currencyPair => '$fromCurrency/$toCurrency';
}

@freezed
class ExchangeCalculateRequest with _$ExchangeCalculateRequest {
  const factory ExchangeCalculateRequest({
    @JsonKey(name: 'from_currency') required String fromCurrency,
    @JsonKey(name: 'to_currency') required String toCurrency,
    required double amount,
    @JsonKey(name: 'apply_markup') @Default(true) bool applyMarkup,
  }) = _ExchangeCalculateRequest;

  factory ExchangeCalculateRequest.fromJson(Map<String, dynamic> json) =>
      _$ExchangeCalculateRequestFromJson(json);
}

@freezed
class ExchangeCalculateResponse with _$ExchangeCalculateResponse {
  const factory ExchangeCalculateResponse({
    @JsonKey(name: 'from_currency') required String fromCurrency,
    @JsonKey(name: 'to_currency') required String toCurrency,
    @JsonKey(name: 'amount_from') required double amountSent,
    @JsonKey(name: 'amount_to') required double amountReceived,
    required double rate,
    @JsonKey(name: 'markup_percentage') required double markupPercentage,
    @JsonKey(name: 'calculated_at') required DateTime calculatedAt,
  }) = _ExchangeCalculateResponse;

  factory ExchangeCalculateResponse.fromJson(Map<String, dynamic> json) =>
      _$ExchangeCalculateResponseFromJson(json);
}

@freezed
class ExchangeRateCalculation with _$ExchangeRateCalculation {
  const factory ExchangeRateCalculation({
    /// Montant à envoyer
    required double amount,

    /// Devise d'envoi
    required String fromCurrency,

    /// Devise de réception
    required String toCurrency,

    /// Taux de change
    required double rate,

    /// Markup (commission sur le taux)
    // @Default(0.0) double markup,

    /// Pourcentage de markup
    // @Default(0.0) double markupPercentage,

    /// Frais de transfert
    @Default(0.0) double fees,

    /// Montant que le destinataire recevra
    required double amountReceived,

    /// Montant total à payer (montant + frais)
    required double totalAmount,

    /// Date du calcul
    required DateTime createdAt,
  }) = _ExchangeRateCalculation;

  factory ExchangeRateCalculation.fromJson(Map<String, dynamic> json) =>
      _$ExchangeRateCalculationFromJson(json);
}

// ==================== Country ====================

@freezed
class Country with _$Country {
  const factory Country({
    required String id,
    required String code,
    required String name,
    @JsonKey(name: 'name_fr') String? nameFr,
    @JsonKey(name: 'dial_code') required String phoneCode,
    @JsonKey(name: 'flag') required String flagCode,
    Currency? currency,
    @JsonKey(name: 'display_order') int? displayOrder,
    String? description,
    @JsonKey(name: 'can_send_from') required bool canSendFrom,
    @JsonKey(name: 'can_send_to') required bool canSendTo,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'phone_number_length') required int phoneNumberLength,
    @JsonKey(name: 'phone_format_example') required String phoneFormatter,
  }) = _Country;

  factory Country.fromJson(Map<String, dynamic> json) =>
      _$CountryFromJson(json);

  const Country._();

  /// Convert backend flag “CI” into emoji
  String get flagEmoji => code.toFlagEmoji;

  /// Nom à afficher (priorité français)
  String get displayName => nameFr ?? name;

  /// Currency code (XOF)
  String? get currencyCode => currency?.code;

  /// Numeric phone code without + (e.g., "225")
  String get numericPhoneCode => phoneCode.replaceAll('+', '');

  /// Get phone format example
  String get phoneFormatExample => phoneFormatter;
}

// ==================== Transfer ====================

// ==================== TransferStatus ====================
enum TransferStatus {
  @JsonValue('awaiting_payment')
  awaitingPayment,

  @JsonValue('payment_received')
  paymentReceived,

  @JsonValue('processing')
  processing,

  @JsonValue('completed')
  completed,

  @JsonValue('failed')
  failed,

  @JsonValue('cancelled')
  cancelled,

  @JsonValue('refunded')
  refunded;

  String get displayNameFr {
    switch (this) {
      case awaitingPayment:
        return 'En attente de paiement';
      case processing:
        return 'En cours';
      case completed:
        return 'Complété';
      case failed:
        return 'Échoué';
      case paymentReceived:
        return 'Paiement reçu';
      case refunded:
        return "Remboursé";
      case cancelled:
        return 'Annulé';
    }
  }

  bool get isCompleted => this == completed;
  bool get isAwaitingPayment => this == awaitingPayment;
  bool get isProcessing => this == processing;
  bool get isFailed => this == failed;
  bool get isCancelled => this == cancelled;
}

// ==================== TransferRecipient ====================
@freezed
class TransferRecipient with _$TransferRecipient {
  const factory TransferRecipient({
    required String name,
    required String phone,
    String? email,
    @JsonKey(name: 'country_code') required String countryCode,
  }) = _TransferRecipient;

  factory TransferRecipient.fromJson(Map<String, dynamic> json) =>
      _$TransferRecipientFromJson(json);
}

// ==================== Transfer ====================
@freezed
class Transfer with _$Transfer {
  const factory Transfer({
    required String id,
    @JsonKey(name: 'transfer_id') required String transferId,
    @JsonKey(name: 'sender_id') required String senderId,
    @JsonKey(name: 'send_amount') required double sendAmount,
    @JsonKey(name: 'send_currency_code') required String sendCurrency,
    @JsonKey(name: 'receive_amount') required double receiveAmount,
    @JsonKey(name: 'receive_currency_code') required String receiveCurrency,
    @JsonKey(name: 'exchange_rate') required double exchangeRate,
    required double fees,
    @JsonKey(name: 'total_amount') required double totalAmount,
    required TransferStatus status,
    @JsonKey(name: 'recipient_name') required String recipientName,
    @JsonKey(name: 'recipient_phone') required String recipientPhone,
    @JsonKey(name: 'recipient_email') String? recipientEmail,
    @JsonKey(name: 'recipient_country_code')
    required String recipientCountryCode,
    @JsonKey(name: 'sender_payment_method_id')
    required String senderPaymentMethodId,
    @JsonKey(name: 'recipient_payment_method_id')
    required String recipientPaymentMethodId,
    @JsonKey(name: 'payment_account_id') String? paymentAccountId,

    // NOUVEAUX CHAMPS - Relations avec les méthodes de paiement
    @JsonKey(name: 'sender_payment_method') PaymentMethod? senderPaymentMethod,
    @JsonKey(name: 'recipient_payment_method')
    PaymentMethod? recipientPaymentMethod,
    @JsonKey(name: 'payment_account') PaymentAccountPublic? paymentMethod,

    @JsonKey(name: 'transaction_id') String? transactionId,
    @JsonKey(name: 'payment_reference') String? paymentReference,
    @JsonKey(name: 'expires_at') DateTime? expiresAt,
    @JsonKey(name: 'payment_received_at') DateTime? paymentReceivedAt,
    @JsonKey(name: 'processing_started_at') DateTime? processingStartedAt,
    @JsonKey(name: 'completed_at') DateTime? completedAt,
    @JsonKey(name: 'cancelled_at') DateTime? cancelledAt,
    String? notes,
    @JsonKey(name: 'cancellation_reason') String? cancellationReason,
    @JsonKey(name: 'failure_reason') String? failureReason,
    @JsonKey(name: 'ip_address') String? ipAddress,
    @JsonKey(name: 'processed_by_user_id') int? processedByUserId,
    @JsonKey(name: 'can_be_cancelled') bool? canBeCancelled,
    @JsonKey(name: 'can_be_resumed') bool? canBeResumed,
    @JsonKey(name: 'status_label_fr') String? statusLabelFr,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _Transfer;

  factory Transfer.fromJson(Map<String, dynamic> json) =>
      _$TransferFromJson(json);

  const Transfer._();

  String get formattedSendAmount =>
      '${sendAmount.toStringAsFixed(0)} $sendCurrency';
  String get formattedReceiveAmount =>
      '${receiveAmount.toStringAsFixed(0)} $receiveCurrency';
  String get formattedFees => '${fees.toStringAsFixed(2)} $sendCurrency';
  String get formattedTotalAmount =>
      '${totalAmount.toStringAsFixed(2)} $sendCurrency';

  /// Nom de la méthode d'envoi
  String get sendingMethodName =>
      senderPaymentMethod?.displayName ?? 'Méthode inconnue';

  /// Nom de la méthode de réception
  String get receivingMethodName =>
      recipientPaymentMethod?.displayName ?? 'Méthode inconnue';

  /// Emoji drapeau du pays du bénéficiaire
  String get recipientCountryFlag => recipientCountryCode.toFlagEmoji;

  /// URL du logo de la méthode d'envoi
  String? get sendingMethodLogo => senderPaymentMethod?.logoUrl;

  /// URL du logo de la méthode de réception
  String? get receivingMethodLogo => recipientPaymentMethod?.logoUrl;

  // Puis dans le modèle Transfer, ajoutez :
  String get recipientCountryName => recipientCountryCode.toCountryName;
  String get recipientCountryWithNameAndFlag =>
      '$recipientCountryFlag $recipientCountryName';

  /// Obtenir le téléphone formaté
  String get formattedRecipientPhone {
    // Formater selon le code pays si possible
    if (recipientPhone.startsWith('+')) {
      return recipientPhone;
    }
    return '+$recipientPhone';
  }

  /// Obtenir les initiales du bénéficiaire
  String get recipientInitials {
    final parts = recipientName.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return recipientName.isNotEmpty ? recipientName[0].toUpperCase() : '?';
  }

  /// Nom du pays de destination
  String get destinationCountryName => recipientCountryCode.toCountryName;

  DateTime get displayDate =>
      completedAt ?? cancelledAt ?? processingStartedAt ?? createdAt;
}

// ==================== TransferQuoteRequest ====================
@freezed
class TransferQuoteRequest with _$TransferQuoteRequest {
  const factory TransferQuoteRequest({
    @JsonKey(name: 'send_amount') required double sendAmount,
    @JsonKey(name: 'send_currency') required String sendCurrency,
    @JsonKey(name: 'receive_currency') required String receiveCurrency,
    String? recipientPaymentMethodId,
  }) = _TransferQuoteRequest;

  factory TransferQuoteRequest.fromJson(Map<String, dynamic> json) =>
      _$TransferQuoteRequestFromJson(json);
}

// ==================== TransferQuoteResponse ====================
@freezed
class TransferQuoteResponse with _$TransferQuoteResponse {
  const factory TransferQuoteResponse({
    @JsonKey(name: 'send_amount') required double sendAmount,
    @JsonKey(name: 'send_currency') required String sendCurrency,
    @JsonKey(name: 'receive_amount') required double receiveAmount,
    @JsonKey(name: 'receive_currency') required String receiveCurrency,
    @JsonKey(name: 'exchange_rate') required double exchangeRate,
    required double fees,
    @JsonKey(name: 'total_amount') required double totalAmount,
    @JsonKey(name: 'estimated_delivery_minutes') int? estimatedDeliveryMinutes,
    @JsonKey(name: 'expires_at') required DateTime expiresAt,
  }) = _TransferQuoteResponse;

  factory TransferQuoteResponse.fromJson(Map<String, dynamic> json) =>
      _$TransferQuoteResponseFromJson(json);

  const TransferQuoteResponse._();

  /// Vérifie si le devis est expiré
  bool get isExpired {
    return DateTime.now().isAfter(expiresAt);
  }

  /// Temps restant avant expiration (en minutes)
  int? get minutesUntilExpiry {
    final difference = expiresAt.difference(DateTime.now());
    return difference.inMinutes;
  }
}

// ==================== TransferCreateRequest ====================
@freezed
class TransferCreateRequest with _$TransferCreateRequest {
  const factory TransferCreateRequest({
    @JsonKey(name: 'send_amount') required double sendAmount,
    @JsonKey(name: 'send_currency_code') required String sendCurrencyCode,
    @JsonKey(name: 'receive_amount') required double receiveAmount,
    @JsonKey(name: 'receive_currency_code') required String receiveCurrencyCode,
    @JsonKey(name: 'exchange_rate') required double exchangeRate,
    required double fees,
    @JsonKey(name: 'recipient_name') required String recipientName,
    @JsonKey(name: 'recipient_phone') required String recipientPhone,
    @JsonKey(name: 'recipient_country_code')
    required String recipientCountryCode,
    @JsonKey(name: 'recipient_email') String? recipientEmail,
    @JsonKey(name: 'sender_payment_method_id')
    required String senderPaymentMethodId,
    @JsonKey(name: 'recipient_payment_method_id')
    required String recipientPaymentMethodId,
    String? notes,
  }) = _TransferCreateRequest;

  factory TransferCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$TransferCreateRequestFromJson(json);
}

// ==================== TransferStats ====================
@freezed
class TransferStats with _$TransferStats {
  const factory TransferStats({
    @JsonKey(name: 'total_count') required int totalCount,
    @JsonKey(name: 'completed_count') required int completedCount,
    @JsonKey(name: 'pending_count') required int pendingCount,
    @JsonKey(name: 'failed_count') required int failedCount,
    @JsonKey(name: 'cancelled_count') required int cancelledCount,
    @JsonKey(name: 'total_volume') required double totalVolume,
    @JsonKey(name: 'total_fees') required double totalFees,
    @JsonKey(name: 'average_amount') required double averageAmount,
    required String currency,
  }) = _TransferStats;

  factory TransferStats.fromJson(Map<String, dynamic> json) =>
      _$TransferStatsFromJson(json);

  const TransferStats._();

  double get successRate {
    if (totalCount == 0) return 0.0;
    return (completedCount / totalCount) * 100;
  }
}

// Ajoutez cette extension dans votre fichier api_models.dart
extension CountryCodeExtensions on String {
  /// Convertit un code pays (ex: "CI", "FR") en emoji drapeau
  String get toFlagEmoji {
    if (length != 2) return '🏳️';

    final countryCode = toUpperCase();
    final firstLetter = countryCode.codeUnitAt(0) - 0x41 + 0x1F1E6;
    final secondLetter = countryCode.codeUnitAt(1) - 0x41 + 0x1F1E6;

    return String.fromCharCode(firstLetter) + String.fromCharCode(secondLetter);
  }

  /// Vérifie si le code pays est valide pour générer un drapeau
  bool get isValidCountryCode {
    if (length != 2) return false;
    final code = toUpperCase();
    return code.codeUnitAt(0) >= 65 &&
        code.codeUnitAt(0) <= 90 &&
        code.codeUnitAt(1) >= 65 &&
        code.codeUnitAt(1) <= 90;
  }

  /// Convertit un code pays en nom de pays (français si disponible)
  String get toCountryName {
    const countryNames = {
      'RU': 'Russie',
      'CI': 'Côte d\'Ivoire',
      'SN': 'Sénégal',
      'ML': 'Mali',
      'BF': 'Burkina Faso',
      'GN': 'Guinée',
      'TG': 'Togo',
      'BJ': 'Bénin',
      'NE': 'Niger',
      'CM': "Cameroun",
      'CG': "Congo-Brazzaville",
      'GA': "Gabon",
      'TD': 'Tchad',
      // Ajoutez d'autres pays selon vos besoins
    };

    return countryNames[toUpperCase()] ?? toUpperCase();
  }
}
