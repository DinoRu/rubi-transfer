/// Models pour Payment Methods et Payment Accounts
///
/// Intégration complète avec l'API
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'api_models.dart';

part 'payment_models.freezed.dart';
part 'payment_models.g.dart';

// ==================== Payment Method Type ====================

enum PaymentMethodType {
  @JsonValue('mobile_money')
  mobileMoney,
  @JsonValue('bank_transfer')
  bankTransfer,
  @JsonValue('card')
  card,
  @JsonValue('cash')
  cash,
  @JsonValue('wallet')
  wallet,
}

extension PaymentMethodTypeExtension on PaymentMethodType {
  String get displayType {
    switch (this) {
      case PaymentMethodType.mobileMoney:
        return 'Mobile Money';
      case PaymentMethodType.bankTransfer:
        return 'Virement bancaire';
      case PaymentMethodType.card:
        return 'Carte bancaire';
      case PaymentMethodType.cash:
        return 'Espèces';
      case PaymentMethodType.wallet:
        return 'Portefeuille';
    }
  }

  String get icon {
    switch (this) {
      case PaymentMethodType.mobileMoney:
        return 'assets/icons/mobile_money.png';
      case PaymentMethodType.bankTransfer:
        return 'assets/icons/bank.png';
      case PaymentMethodType.card:
        return 'assets/icons/card.png';
      case PaymentMethodType.cash:
        return 'assets/icons/cash.png';
      case PaymentMethodType.wallet:
        return 'assets/icons/wallet.png';
    }
  }
}

// ==================== Payment Method ====================

@freezed
class PaymentMethod with _$PaymentMethod {
  const factory PaymentMethod({
    required String id,
    @JsonKey(name: 'method_id') required String methodId,
    required String name,
    @JsonKey(name: 'description') String? description,
    required PaymentMethodType type,
    // @JsonKey(name: 'country_id') required String countryId,
    @JsonKey(name: 'country') Country? country,
    @JsonKey(name: 'icon') String? icon,
    @JsonKey(name: 'logo') String? logoUrl,
    @JsonKey(name: 'min_amount') required double minAmount,
    @JsonKey(name: 'max_amount') required double maxAmount,
    @JsonKey(name: 'processing_time_minutes') int? processingTimeMinutes,
    @JsonKey(name: 'can_send') required bool canSend,
    @JsonKey(name: 'can_receive') required bool canReceive,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'fixed_fee') double? fixedFee,
    @JsonKey(name: 'percentage_fee') double? percentageFee,
    @JsonKey(name: 'instructions') String? instructions,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _PaymentMethod;

  factory PaymentMethod.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodFromJson(json);

  const PaymentMethod._();

  /// Nom à afficher (priorité français)
  String get displayName => name;

  /// Peut être utilisé pour envoyer
  bool get canBeUsedForSending => canSend && isActive;

  /// Peut être utilisé pour recevoir
  bool get canBeUsedForReceiving => canReceive && isActive;

  /// Formater les limites
  String formatLimits() {
    return '${minAmount.toInt()} - ${maxAmount.toInt()} ${country?.currencyCode}';
  }

  /// Raccourci pour obtenir le code pays
  String? get countryCode => country?.code;

  /// Raccourci pour obtenir le nom du pays
  String? get countryName => country?.nameFr ?? country?.name;

  /// Raccourci pour obtenir la devise associée
  String? get currency => country?.currencyCode;

  /// Raccourci pour le code de la devise (XOF, XAF, RUB…)
  String? get currencyCode => country?.currencyCode;

  /// Raccourci pour le drapeau
  String? get countryFlag => country?.flagEmoji;

  String get displayDescription => description ?? '';
}

// ==================== Payment Account ====================

@freezed
class PaymentAccount with _$PaymentAccount {
  const factory PaymentAccount({
    required String id,

    @JsonKey(name: 'account_id') String? accountId,

    @JsonKey(name: 'payment_method_id') String? paymentMethodId,

    @JsonKey(name: 'account_number') required String accountNumber,

    @JsonKey(name: 'account_name') required String accountName,

    @JsonKey(name: 'bank_name') required String bankName,

    @JsonKey(name: 'iban') String? iban,
    @JsonKey(name: 'swift_code') String? swiftCode,

    @JsonKey(name: 'currency_code') required String currencyCode,

    @JsonKey(name: 'min_amount') required double minAmount,

    @JsonKey(name: 'max_amount') required double maxAmount,

    String? instructions,

    int? priority,

    @JsonKey(name: 'expiration_date') DateTime? expirationDate,

    @JsonKey(name: 'available_balance') double? availableBalance,

    @JsonKey(name: 'is_active') bool? isActive,

    // Relations
    @JsonKey(name: 'payment_method') PaymentMethod? paymentMethod,

    // Champs calculés
    @JsonKey(name: 'is_valid') bool? isValid,

    @JsonKey(name: 'masked_account_number') String? maskedAccountNumber,

    // Timestamps
    @JsonKey(name: 'created_at') DateTime? createdAt,

    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _PaymentAccount;

  factory PaymentAccount.fromJson(Map<String, dynamic> json) =>
      _$PaymentAccountFromJson(json);

  const PaymentAccount._();

  /// Vérifier si le compte peut traiter un montant
  bool canHandle(double amount) {
    if (!isActive!) return false;
    if (amount < minAmount || amount > maxAmount) return false;
    if (availableBalance != null && amount > availableBalance!) return false;
    return true;
  }

  /// Formater le numéro de compte (masquer partiellement)
  String get maskAccountNumber {
    if (accountNumber.length <= 4) return accountNumber;
    final last4 = accountNumber.substring(accountNumber.length - 4);
    return '****$last4';
  }
}

// ==================== Payment Account Public (sans infos sensibles) ====================

@freezed
class PaymentAccountPublic with _$PaymentAccountPublic {
  const factory PaymentAccountPublic({
    @JsonKey(name: 'id') required String accountId,
    @JsonKey(name: 'account_name') required String accountName,
    @JsonKey(name: 'account_number') required String accountNumber,
    @JsonKey(name: 'bank_name') required String bankName,
    @JsonKey(name: 'currency_code') required String currencyCode,
    @JsonKey(name: 'min_amount') required double minAmount,
    @JsonKey(name: 'max_amount') required double maxAmount,
    @JsonKey(name: 'instructions') String? instructions,
    @JsonKey(name: 'account_display') String? displayAccount,
  }) = _PaymentAccountPublic;

  factory PaymentAccountPublic.fromJson(Map<String, dynamic> json) =>
      _$PaymentAccountPublicFromJson(json);
}

// ==================== Requests ====================

@freezed
class PaymentMethodFilter with _$PaymentMethodFilter {
  const factory PaymentMethodFilter({
    @JsonKey(name: 'country_code') String? countryCode,
    @JsonKey(name: 'can_receive') bool? canReceive,
    @JsonKey(name: 'can_send') bool? canSend,
    PaymentMethodType? type,
    @JsonKey(name: 'is_active') bool? isActive,
  }) = _PaymentMethodFilter;

  factory PaymentMethodFilter.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodFilterFromJson(json);
}
