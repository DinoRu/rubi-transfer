// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CurrencyImpl _$$CurrencyImplFromJson(Map<String, dynamic> json) =>
    _$CurrencyImpl(
      id: json['id'] as String,
      code: json['code'] as String,
      name_fr: json['name_fr'] as String,
      symbol: json['symbol'] as String,
      isActive: json['is_active'] as bool,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$CurrencyImplToJson(_$CurrencyImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name_fr': instance.name_fr,
      'symbol': instance.symbol,
      'is_active': instance.isActive,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

_$ExchangeRateImpl _$$ExchangeRateImplFromJson(Map<String, dynamic> json) =>
    _$ExchangeRateImpl(
      fromCurrency: json['from_currency'] as String,
      toCurrency: json['to_currency'] as String,
      rate: (json['rate'] as num).toDouble(),
      markupPercentage: (json['markup_percentage'] as num?)?.toDouble(),
      effectiveRate: (json['effective_rate'] as num?)?.toDouble(),
      isActive: json['is_active'] as bool?,
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$ExchangeRateImplToJson(_$ExchangeRateImpl instance) =>
    <String, dynamic>{
      'from_currency': instance.fromCurrency,
      'to_currency': instance.toCurrency,
      'rate': instance.rate,
      'markup_percentage': instance.markupPercentage,
      'effective_rate': instance.effectiveRate,
      'is_active': instance.isActive,
      'updated_at': instance.updatedAt.toIso8601String(),
    };

_$ExchangeCalculateRequestImpl _$$ExchangeCalculateRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$ExchangeCalculateRequestImpl(
      fromCurrency: json['from_currency'] as String,
      toCurrency: json['to_currency'] as String,
      amount: (json['amount'] as num).toDouble(),
      applyMarkup: json['apply_markup'] as bool? ?? true,
    );

Map<String, dynamic> _$$ExchangeCalculateRequestImplToJson(
        _$ExchangeCalculateRequestImpl instance) =>
    <String, dynamic>{
      'from_currency': instance.fromCurrency,
      'to_currency': instance.toCurrency,
      'amount': instance.amount,
      'apply_markup': instance.applyMarkup,
    };

_$ExchangeCalculateResponseImpl _$$ExchangeCalculateResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$ExchangeCalculateResponseImpl(
      fromCurrency: json['from_currency'] as String,
      toCurrency: json['to_currency'] as String,
      amountSent: (json['amount_from'] as num).toDouble(),
      amountReceived: (json['amount_to'] as num).toDouble(),
      rate: (json['rate'] as num).toDouble(),
      markupPercentage: (json['markup_percentage'] as num).toDouble(),
      calculatedAt: DateTime.parse(json['calculated_at'] as String),
    );

Map<String, dynamic> _$$ExchangeCalculateResponseImplToJson(
        _$ExchangeCalculateResponseImpl instance) =>
    <String, dynamic>{
      'from_currency': instance.fromCurrency,
      'to_currency': instance.toCurrency,
      'amount_from': instance.amountSent,
      'amount_to': instance.amountReceived,
      'rate': instance.rate,
      'markup_percentage': instance.markupPercentage,
      'calculated_at': instance.calculatedAt.toIso8601String(),
    };

_$ExchangeRateCalculationImpl _$$ExchangeRateCalculationImplFromJson(
        Map<String, dynamic> json) =>
    _$ExchangeRateCalculationImpl(
      amount: (json['amount'] as num).toDouble(),
      fromCurrency: json['fromCurrency'] as String,
      toCurrency: json['toCurrency'] as String,
      rate: (json['rate'] as num).toDouble(),
      fees: (json['fees'] as num?)?.toDouble() ?? 0.0,
      amountReceived: (json['amountReceived'] as num).toDouble(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$ExchangeRateCalculationImplToJson(
        _$ExchangeRateCalculationImpl instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'fromCurrency': instance.fromCurrency,
      'toCurrency': instance.toCurrency,
      'rate': instance.rate,
      'fees': instance.fees,
      'amountReceived': instance.amountReceived,
      'totalAmount': instance.totalAmount,
      'createdAt': instance.createdAt.toIso8601String(),
    };

_$CountryImpl _$$CountryImplFromJson(Map<String, dynamic> json) =>
    _$CountryImpl(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      nameFr: json['name_fr'] as String?,
      phoneCode: json['dial_code'] as String,
      flagCode: json['flag'] as String,
      currency: json['currency'] == null
          ? null
          : Currency.fromJson(json['currency'] as Map<String, dynamic>),
      displayOrder: (json['display_order'] as num?)?.toInt(),
      description: json['description'] as String?,
      canSendFrom: json['can_send_from'] as bool,
      canSendTo: json['can_send_to'] as bool,
      isActive: json['is_active'] as bool,
      phoneNumberLength: (json['phone_number_length'] as num).toInt(),
      phoneFormatter: json['phone_format_example'] as String,
    );

Map<String, dynamic> _$$CountryImplToJson(_$CountryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'name_fr': instance.nameFr,
      'dial_code': instance.phoneCode,
      'flag': instance.flagCode,
      'currency': instance.currency,
      'display_order': instance.displayOrder,
      'description': instance.description,
      'can_send_from': instance.canSendFrom,
      'can_send_to': instance.canSendTo,
      'is_active': instance.isActive,
      'phone_number_length': instance.phoneNumberLength,
      'phone_format_example': instance.phoneFormatter,
    };

_$TransferRecipientImpl _$$TransferRecipientImplFromJson(
        Map<String, dynamic> json) =>
    _$TransferRecipientImpl(
      name: json['name'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String?,
      countryCode: json['country_code'] as String,
    );

Map<String, dynamic> _$$TransferRecipientImplToJson(
        _$TransferRecipientImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'phone': instance.phone,
      'email': instance.email,
      'country_code': instance.countryCode,
    };

_$TransferImpl _$$TransferImplFromJson(Map<String, dynamic> json) =>
    _$TransferImpl(
      id: json['id'] as String,
      transferId: json['transfer_id'] as String,
      senderId: json['sender_id'] as String,
      sendAmount: (json['send_amount'] as num).toDouble(),
      sendCurrency: json['send_currency_code'] as String,
      receiveAmount: (json['receive_amount'] as num).toDouble(),
      receiveCurrency: json['receive_currency_code'] as String,
      exchangeRate: (json['exchange_rate'] as num).toDouble(),
      fees: (json['fees'] as num).toDouble(),
      totalAmount: (json['total_amount'] as num).toDouble(),
      status: $enumDecode(_$TransferStatusEnumMap, json['status']),
      recipientName: json['recipient_name'] as String,
      recipientPhone: json['recipient_phone'] as String,
      recipientEmail: json['recipient_email'] as String?,
      recipientCountryCode: json['recipient_country_code'] as String,
      senderPaymentMethodId: json['sender_payment_method_id'] as String,
      recipientPaymentMethodId: json['recipient_payment_method_id'] as String,
      paymentAccountId: json['payment_account_id'] as String?,
      senderPaymentMethod: json['sender_payment_method'] == null
          ? null
          : PaymentMethod.fromJson(
              json['sender_payment_method'] as Map<String, dynamic>),
      recipientPaymentMethod: json['recipient_payment_method'] == null
          ? null
          : PaymentMethod.fromJson(
              json['recipient_payment_method'] as Map<String, dynamic>),
      paymentMethod: json['payment_account'] == null
          ? null
          : PaymentAccountPublic.fromJson(
              json['payment_account'] as Map<String, dynamic>),
      transactionId: json['transaction_id'] as String?,
      paymentReference: json['payment_reference'] as String?,
      expiresAt: json['expires_at'] == null
          ? null
          : DateTime.parse(json['expires_at'] as String),
      paymentReceivedAt: json['payment_received_at'] == null
          ? null
          : DateTime.parse(json['payment_received_at'] as String),
      processingStartedAt: json['processing_started_at'] == null
          ? null
          : DateTime.parse(json['processing_started_at'] as String),
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
      cancelledAt: json['cancelled_at'] == null
          ? null
          : DateTime.parse(json['cancelled_at'] as String),
      notes: json['notes'] as String?,
      cancellationReason: json['cancellation_reason'] as String?,
      failureReason: json['failure_reason'] as String?,
      ipAddress: json['ip_address'] as String?,
      processedByUserId: (json['processed_by_user_id'] as num?)?.toInt(),
      canBeCancelled: json['can_be_cancelled'] as bool?,
      canBeResumed: json['can_be_resumed'] as bool?,
      statusLabelFr: json['status_label_fr'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$TransferImplToJson(_$TransferImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'transfer_id': instance.transferId,
      'sender_id': instance.senderId,
      'send_amount': instance.sendAmount,
      'send_currency_code': instance.sendCurrency,
      'receive_amount': instance.receiveAmount,
      'receive_currency_code': instance.receiveCurrency,
      'exchange_rate': instance.exchangeRate,
      'fees': instance.fees,
      'total_amount': instance.totalAmount,
      'status': _$TransferStatusEnumMap[instance.status]!,
      'recipient_name': instance.recipientName,
      'recipient_phone': instance.recipientPhone,
      'recipient_email': instance.recipientEmail,
      'recipient_country_code': instance.recipientCountryCode,
      'sender_payment_method_id': instance.senderPaymentMethodId,
      'recipient_payment_method_id': instance.recipientPaymentMethodId,
      'payment_account_id': instance.paymentAccountId,
      'sender_payment_method': instance.senderPaymentMethod,
      'recipient_payment_method': instance.recipientPaymentMethod,
      'payment_account': instance.paymentMethod,
      'transaction_id': instance.transactionId,
      'payment_reference': instance.paymentReference,
      'expires_at': instance.expiresAt?.toIso8601String(),
      'payment_received_at': instance.paymentReceivedAt?.toIso8601String(),
      'processing_started_at': instance.processingStartedAt?.toIso8601String(),
      'completed_at': instance.completedAt?.toIso8601String(),
      'cancelled_at': instance.cancelledAt?.toIso8601String(),
      'notes': instance.notes,
      'cancellation_reason': instance.cancellationReason,
      'failure_reason': instance.failureReason,
      'ip_address': instance.ipAddress,
      'processed_by_user_id': instance.processedByUserId,
      'can_be_cancelled': instance.canBeCancelled,
      'can_be_resumed': instance.canBeResumed,
      'status_label_fr': instance.statusLabelFr,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

const _$TransferStatusEnumMap = {
  TransferStatus.awaitingPayment: 'awaiting_payment',
  TransferStatus.paymentReceived: 'payment_received',
  TransferStatus.processing: 'processing',
  TransferStatus.completed: 'completed',
  TransferStatus.failed: 'failed',
  TransferStatus.cancelled: 'cancelled',
  TransferStatus.refunded: 'refunded',
};

_$TransferQuoteRequestImpl _$$TransferQuoteRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$TransferQuoteRequestImpl(
      sendAmount: (json['send_amount'] as num).toDouble(),
      sendCurrency: json['send_currency'] as String,
      receiveCurrency: json['receive_currency'] as String,
      recipientPaymentMethodId: json['recipientPaymentMethodId'] as String?,
    );

Map<String, dynamic> _$$TransferQuoteRequestImplToJson(
        _$TransferQuoteRequestImpl instance) =>
    <String, dynamic>{
      'send_amount': instance.sendAmount,
      'send_currency': instance.sendCurrency,
      'receive_currency': instance.receiveCurrency,
      'recipientPaymentMethodId': instance.recipientPaymentMethodId,
    };

_$TransferQuoteResponseImpl _$$TransferQuoteResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$TransferQuoteResponseImpl(
      sendAmount: (json['send_amount'] as num).toDouble(),
      sendCurrency: json['send_currency'] as String,
      receiveAmount: (json['receive_amount'] as num).toDouble(),
      receiveCurrency: json['receive_currency'] as String,
      exchangeRate: (json['exchange_rate'] as num).toDouble(),
      fees: (json['fees'] as num).toDouble(),
      totalAmount: (json['total_amount'] as num).toDouble(),
      estimatedDeliveryMinutes:
          (json['estimated_delivery_minutes'] as num?)?.toInt(),
      expiresAt: DateTime.parse(json['expires_at'] as String),
    );

Map<String, dynamic> _$$TransferQuoteResponseImplToJson(
        _$TransferQuoteResponseImpl instance) =>
    <String, dynamic>{
      'send_amount': instance.sendAmount,
      'send_currency': instance.sendCurrency,
      'receive_amount': instance.receiveAmount,
      'receive_currency': instance.receiveCurrency,
      'exchange_rate': instance.exchangeRate,
      'fees': instance.fees,
      'total_amount': instance.totalAmount,
      'estimated_delivery_minutes': instance.estimatedDeliveryMinutes,
      'expires_at': instance.expiresAt.toIso8601String(),
    };

_$TransferCreateRequestImpl _$$TransferCreateRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$TransferCreateRequestImpl(
      sendAmount: (json['send_amount'] as num).toDouble(),
      sendCurrencyCode: json['send_currency_code'] as String,
      receiveAmount: (json['receive_amount'] as num).toDouble(),
      receiveCurrencyCode: json['receive_currency_code'] as String,
      exchangeRate: (json['exchange_rate'] as num).toDouble(),
      fees: (json['fees'] as num).toDouble(),
      recipientName: json['recipient_name'] as String,
      recipientPhone: json['recipient_phone'] as String,
      recipientCountryCode: json['recipient_country_code'] as String,
      recipientEmail: json['recipient_email'] as String?,
      senderPaymentMethodId: json['sender_payment_method_id'] as String,
      recipientPaymentMethodId: json['recipient_payment_method_id'] as String,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$TransferCreateRequestImplToJson(
        _$TransferCreateRequestImpl instance) =>
    <String, dynamic>{
      'send_amount': instance.sendAmount,
      'send_currency_code': instance.sendCurrencyCode,
      'receive_amount': instance.receiveAmount,
      'receive_currency_code': instance.receiveCurrencyCode,
      'exchange_rate': instance.exchangeRate,
      'fees': instance.fees,
      'recipient_name': instance.recipientName,
      'recipient_phone': instance.recipientPhone,
      'recipient_country_code': instance.recipientCountryCode,
      'recipient_email': instance.recipientEmail,
      'sender_payment_method_id': instance.senderPaymentMethodId,
      'recipient_payment_method_id': instance.recipientPaymentMethodId,
      'notes': instance.notes,
    };

_$TransferStatsImpl _$$TransferStatsImplFromJson(Map<String, dynamic> json) =>
    _$TransferStatsImpl(
      totalCount: (json['total_count'] as num).toInt(),
      completedCount: (json['completed_count'] as num).toInt(),
      pendingCount: (json['pending_count'] as num).toInt(),
      failedCount: (json['failed_count'] as num).toInt(),
      cancelledCount: (json['cancelled_count'] as num).toInt(),
      totalVolume: (json['total_volume'] as num).toDouble(),
      totalFees: (json['total_fees'] as num).toDouble(),
      averageAmount: (json['average_amount'] as num).toDouble(),
      currency: json['currency'] as String,
    );

Map<String, dynamic> _$$TransferStatsImplToJson(_$TransferStatsImpl instance) =>
    <String, dynamic>{
      'total_count': instance.totalCount,
      'completed_count': instance.completedCount,
      'pending_count': instance.pendingCount,
      'failed_count': instance.failedCount,
      'cancelled_count': instance.cancelledCount,
      'total_volume': instance.totalVolume,
      'total_fees': instance.totalFees,
      'average_amount': instance.averageAmount,
      'currency': instance.currency,
    };
