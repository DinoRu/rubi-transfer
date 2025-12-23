// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaymentMethodImpl _$$PaymentMethodImplFromJson(Map<String, dynamic> json) =>
    _$PaymentMethodImpl(
      id: json['id'] as String,
      methodId: json['method_id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      type: $enumDecode(_$PaymentMethodTypeEnumMap, json['type']),
      country: json['country'] == null
          ? null
          : Country.fromJson(json['country'] as Map<String, dynamic>),
      icon: json['icon'] as String?,
      logoUrl: json['logo'] as String?,
      minAmount: (json['min_amount'] as num).toDouble(),
      maxAmount: (json['max_amount'] as num).toDouble(),
      processingTimeMinutes: (json['processing_time_minutes'] as num?)?.toInt(),
      canSend: json['can_send'] as bool,
      canReceive: json['can_receive'] as bool,
      isActive: json['is_active'] as bool,
      fixedFee: (json['fixed_fee'] as num?)?.toDouble(),
      percentageFee: (json['percentage_fee'] as num?)?.toDouble(),
      instructions: json['instructions'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$PaymentMethodImplToJson(_$PaymentMethodImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'method_id': instance.methodId,
      'name': instance.name,
      'description': instance.description,
      'type': _$PaymentMethodTypeEnumMap[instance.type]!,
      'country': instance.country,
      'icon': instance.icon,
      'logo': instance.logoUrl,
      'min_amount': instance.minAmount,
      'max_amount': instance.maxAmount,
      'processing_time_minutes': instance.processingTimeMinutes,
      'can_send': instance.canSend,
      'can_receive': instance.canReceive,
      'is_active': instance.isActive,
      'fixed_fee': instance.fixedFee,
      'percentage_fee': instance.percentageFee,
      'instructions': instance.instructions,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

const _$PaymentMethodTypeEnumMap = {
  PaymentMethodType.mobileMoney: 'mobile_money',
  PaymentMethodType.bankTransfer: 'bank_transfer',
  PaymentMethodType.card: 'card',
  PaymentMethodType.cash: 'cash',
  PaymentMethodType.wallet: 'wallet',
};

_$PaymentAccountImpl _$$PaymentAccountImplFromJson(Map<String, dynamic> json) =>
    _$PaymentAccountImpl(
      id: json['id'] as String,
      accountId: json['account_id'] as String?,
      paymentMethodId: json['payment_method_id'] as String?,
      accountNumber: json['account_number'] as String,
      accountName: json['account_name'] as String,
      bankName: json['bank_name'] as String,
      iban: json['iban'] as String?,
      swiftCode: json['swift_code'] as String?,
      currencyCode: json['currency_code'] as String,
      minAmount: (json['min_amount'] as num).toDouble(),
      maxAmount: (json['max_amount'] as num).toDouble(),
      instructions: json['instructions'] as String?,
      priority: (json['priority'] as num?)?.toInt(),
      expirationDate: json['expiration_date'] == null
          ? null
          : DateTime.parse(json['expiration_date'] as String),
      availableBalance: (json['available_balance'] as num?)?.toDouble(),
      isActive: json['is_active'] as bool?,
      paymentMethod: json['payment_method'] == null
          ? null
          : PaymentMethod.fromJson(
              json['payment_method'] as Map<String, dynamic>),
      isValid: json['is_valid'] as bool?,
      maskedAccountNumber: json['masked_account_number'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$PaymentAccountImplToJson(
        _$PaymentAccountImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'account_id': instance.accountId,
      'payment_method_id': instance.paymentMethodId,
      'account_number': instance.accountNumber,
      'account_name': instance.accountName,
      'bank_name': instance.bankName,
      'iban': instance.iban,
      'swift_code': instance.swiftCode,
      'currency_code': instance.currencyCode,
      'min_amount': instance.minAmount,
      'max_amount': instance.maxAmount,
      'instructions': instance.instructions,
      'priority': instance.priority,
      'expiration_date': instance.expirationDate?.toIso8601String(),
      'available_balance': instance.availableBalance,
      'is_active': instance.isActive,
      'payment_method': instance.paymentMethod,
      'is_valid': instance.isValid,
      'masked_account_number': instance.maskedAccountNumber,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

_$PaymentAccountPublicImpl _$$PaymentAccountPublicImplFromJson(
        Map<String, dynamic> json) =>
    _$PaymentAccountPublicImpl(
      accountId: json['id'] as String,
      accountName: json['account_name'] as String,
      accountNumber: json['account_number'] as String,
      bankName: json['bank_name'] as String,
      currencyCode: json['currency_code'] as String,
      minAmount: (json['min_amount'] as num).toDouble(),
      maxAmount: (json['max_amount'] as num).toDouble(),
      instructions: json['instructions'] as String?,
      displayAccount: json['account_display'] as String?,
    );

Map<String, dynamic> _$$PaymentAccountPublicImplToJson(
        _$PaymentAccountPublicImpl instance) =>
    <String, dynamic>{
      'id': instance.accountId,
      'account_name': instance.accountName,
      'account_number': instance.accountNumber,
      'bank_name': instance.bankName,
      'currency_code': instance.currencyCode,
      'min_amount': instance.minAmount,
      'max_amount': instance.maxAmount,
      'instructions': instance.instructions,
      'account_display': instance.displayAccount,
    };

_$PaymentMethodFilterImpl _$$PaymentMethodFilterImplFromJson(
        Map<String, dynamic> json) =>
    _$PaymentMethodFilterImpl(
      countryCode: json['country_code'] as String?,
      canReceive: json['can_receive'] as bool?,
      canSend: json['can_send'] as bool?,
      type: $enumDecodeNullable(_$PaymentMethodTypeEnumMap, json['type']),
      isActive: json['is_active'] as bool?,
    );

Map<String, dynamic> _$$PaymentMethodFilterImplToJson(
        _$PaymentMethodFilterImpl instance) =>
    <String, dynamic>{
      'country_code': instance.countryCode,
      'can_receive': instance.canReceive,
      'can_send': instance.canSend,
      'type': _$PaymentMethodTypeEnumMap[instance.type],
      'is_active': instance.isActive,
    };
