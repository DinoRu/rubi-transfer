// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Currency _$CurrencyFromJson(Map<String, dynamic> json) {
  return _Currency.fromJson(json);
}

/// @nodoc
mixin _$Currency {
  String get id => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String get name_fr => throw _privateConstructorUsedError;
  String get symbol => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CurrencyCopyWith<Currency> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CurrencyCopyWith<$Res> {
  factory $CurrencyCopyWith(Currency value, $Res Function(Currency) then) =
      _$CurrencyCopyWithImpl<$Res, Currency>;
  @useResult
  $Res call(
      {String id,
      String code,
      String name_fr,
      String symbol,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class _$CurrencyCopyWithImpl<$Res, $Val extends Currency>
    implements $CurrencyCopyWith<$Res> {
  _$CurrencyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? name_fr = null,
    Object? symbol = null,
    Object? isActive = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name_fr: null == name_fr
          ? _value.name_fr
          : name_fr // ignore: cast_nullable_to_non_nullable
              as String,
      symbol: null == symbol
          ? _value.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CurrencyImplCopyWith<$Res>
    implements $CurrencyCopyWith<$Res> {
  factory _$$CurrencyImplCopyWith(
          _$CurrencyImpl value, $Res Function(_$CurrencyImpl) then) =
      __$$CurrencyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String code,
      String name_fr,
      String symbol,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class __$$CurrencyImplCopyWithImpl<$Res>
    extends _$CurrencyCopyWithImpl<$Res, _$CurrencyImpl>
    implements _$$CurrencyImplCopyWith<$Res> {
  __$$CurrencyImplCopyWithImpl(
      _$CurrencyImpl _value, $Res Function(_$CurrencyImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? name_fr = null,
    Object? symbol = null,
    Object? isActive = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$CurrencyImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name_fr: null == name_fr
          ? _value.name_fr
          : name_fr // ignore: cast_nullable_to_non_nullable
              as String,
      symbol: null == symbol
          ? _value.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CurrencyImpl implements _Currency {
  const _$CurrencyImpl(
      {required this.id,
      required this.code,
      required this.name_fr,
      required this.symbol,
      @JsonKey(name: 'is_active') required this.isActive,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt});

  factory _$CurrencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrencyImplFromJson(json);

  @override
  final String id;
  @override
  final String code;
  @override
  final String name_fr;
  @override
  final String symbol;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Currency(id: $id, code: $code, name_fr: $name_fr, symbol: $symbol, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CurrencyImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name_fr, name_fr) || other.name_fr == name_fr) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, code, name_fr, symbol, isActive, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CurrencyImplCopyWith<_$CurrencyImpl> get copyWith =>
      __$$CurrencyImplCopyWithImpl<_$CurrencyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CurrencyImplToJson(
      this,
    );
  }
}

abstract class _Currency implements Currency {
  const factory _Currency(
      {required final String id,
      required final String code,
      required final String name_fr,
      required final String symbol,
      @JsonKey(name: 'is_active') required final bool isActive,
      @JsonKey(name: 'created_at') final DateTime? createdAt,
      @JsonKey(name: 'updated_at') final DateTime? updatedAt}) = _$CurrencyImpl;

  factory _Currency.fromJson(Map<String, dynamic> json) =
      _$CurrencyImpl.fromJson;

  @override
  String get id;
  @override
  String get code;
  @override
  String get name_fr;
  @override
  String get symbol;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$CurrencyImplCopyWith<_$CurrencyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExchangeRate _$ExchangeRateFromJson(Map<String, dynamic> json) {
  return _ExchangeRate.fromJson(json);
}

/// @nodoc
mixin _$ExchangeRate {
  @JsonKey(name: 'from_currency')
  String get fromCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_currency')
  String get toCurrency => throw _privateConstructorUsedError;
  double get rate => throw _privateConstructorUsedError;
  @JsonKey(name: 'markup_percentage')
  double? get markupPercentage => throw _privateConstructorUsedError; // ← ?
  @JsonKey(name: 'effective_rate')
  double? get effectiveRate => throw _privateConstructorUsedError; // ← ?
  @JsonKey(name: 'is_active')
  bool? get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ExchangeRateCopyWith<ExchangeRate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExchangeRateCopyWith<$Res> {
  factory $ExchangeRateCopyWith(
          ExchangeRate value, $Res Function(ExchangeRate) then) =
      _$ExchangeRateCopyWithImpl<$Res, ExchangeRate>;
  @useResult
  $Res call(
      {@JsonKey(name: 'from_currency') String fromCurrency,
      @JsonKey(name: 'to_currency') String toCurrency,
      double rate,
      @JsonKey(name: 'markup_percentage') double? markupPercentage,
      @JsonKey(name: 'effective_rate') double? effectiveRate,
      @JsonKey(name: 'is_active') bool? isActive,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class _$ExchangeRateCopyWithImpl<$Res, $Val extends ExchangeRate>
    implements $ExchangeRateCopyWith<$Res> {
  _$ExchangeRateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? rate = null,
    Object? markupPercentage = freezed,
    Object? effectiveRate = freezed,
    Object? isActive = freezed,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      fromCurrency: null == fromCurrency
          ? _value.fromCurrency
          : fromCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      toCurrency: null == toCurrency
          ? _value.toCurrency
          : toCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      rate: null == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as double,
      markupPercentage: freezed == markupPercentage
          ? _value.markupPercentage
          : markupPercentage // ignore: cast_nullable_to_non_nullable
              as double?,
      effectiveRate: freezed == effectiveRate
          ? _value.effectiveRate
          : effectiveRate // ignore: cast_nullable_to_non_nullable
              as double?,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool?,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ExchangeRateImplCopyWith<$Res>
    implements $ExchangeRateCopyWith<$Res> {
  factory _$$ExchangeRateImplCopyWith(
          _$ExchangeRateImpl value, $Res Function(_$ExchangeRateImpl) then) =
      __$$ExchangeRateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'from_currency') String fromCurrency,
      @JsonKey(name: 'to_currency') String toCurrency,
      double rate,
      @JsonKey(name: 'markup_percentage') double? markupPercentage,
      @JsonKey(name: 'effective_rate') double? effectiveRate,
      @JsonKey(name: 'is_active') bool? isActive,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class __$$ExchangeRateImplCopyWithImpl<$Res>
    extends _$ExchangeRateCopyWithImpl<$Res, _$ExchangeRateImpl>
    implements _$$ExchangeRateImplCopyWith<$Res> {
  __$$ExchangeRateImplCopyWithImpl(
      _$ExchangeRateImpl _value, $Res Function(_$ExchangeRateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? rate = null,
    Object? markupPercentage = freezed,
    Object? effectiveRate = freezed,
    Object? isActive = freezed,
    Object? updatedAt = null,
  }) {
    return _then(_$ExchangeRateImpl(
      fromCurrency: null == fromCurrency
          ? _value.fromCurrency
          : fromCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      toCurrency: null == toCurrency
          ? _value.toCurrency
          : toCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      rate: null == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as double,
      markupPercentage: freezed == markupPercentage
          ? _value.markupPercentage
          : markupPercentage // ignore: cast_nullable_to_non_nullable
              as double?,
      effectiveRate: freezed == effectiveRate
          ? _value.effectiveRate
          : effectiveRate // ignore: cast_nullable_to_non_nullable
              as double?,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool?,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ExchangeRateImpl extends _ExchangeRate {
  const _$ExchangeRateImpl(
      {@JsonKey(name: 'from_currency') required this.fromCurrency,
      @JsonKey(name: 'to_currency') required this.toCurrency,
      required this.rate,
      @JsonKey(name: 'markup_percentage') this.markupPercentage,
      @JsonKey(name: 'effective_rate') this.effectiveRate,
      @JsonKey(name: 'is_active') this.isActive,
      @JsonKey(name: 'updated_at') required this.updatedAt})
      : super._();

  factory _$ExchangeRateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExchangeRateImplFromJson(json);

  @override
  @JsonKey(name: 'from_currency')
  final String fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  final String toCurrency;
  @override
  final double rate;
  @override
  @JsonKey(name: 'markup_percentage')
  final double? markupPercentage;
// ← ?
  @override
  @JsonKey(name: 'effective_rate')
  final double? effectiveRate;
// ← ?
  @override
  @JsonKey(name: 'is_active')
  final bool? isActive;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @override
  String toString() {
    return 'ExchangeRate(fromCurrency: $fromCurrency, toCurrency: $toCurrency, rate: $rate, markupPercentage: $markupPercentage, effectiveRate: $effectiveRate, isActive: $isActive, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExchangeRateImpl &&
            (identical(other.fromCurrency, fromCurrency) ||
                other.fromCurrency == fromCurrency) &&
            (identical(other.toCurrency, toCurrency) ||
                other.toCurrency == toCurrency) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.markupPercentage, markupPercentage) ||
                other.markupPercentage == markupPercentage) &&
            (identical(other.effectiveRate, effectiveRate) ||
                other.effectiveRate == effectiveRate) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, fromCurrency, toCurrency, rate,
      markupPercentage, effectiveRate, isActive, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ExchangeRateImplCopyWith<_$ExchangeRateImpl> get copyWith =>
      __$$ExchangeRateImplCopyWithImpl<_$ExchangeRateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExchangeRateImplToJson(
      this,
    );
  }
}

abstract class _ExchangeRate extends ExchangeRate {
  const factory _ExchangeRate(
          {@JsonKey(name: 'from_currency') required final String fromCurrency,
          @JsonKey(name: 'to_currency') required final String toCurrency,
          required final double rate,
          @JsonKey(name: 'markup_percentage') final double? markupPercentage,
          @JsonKey(name: 'effective_rate') final double? effectiveRate,
          @JsonKey(name: 'is_active') final bool? isActive,
          @JsonKey(name: 'updated_at') required final DateTime updatedAt}) =
      _$ExchangeRateImpl;
  const _ExchangeRate._() : super._();

  factory _ExchangeRate.fromJson(Map<String, dynamic> json) =
      _$ExchangeRateImpl.fromJson;

  @override
  @JsonKey(name: 'from_currency')
  String get fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  String get toCurrency;
  @override
  double get rate;
  @override
  @JsonKey(name: 'markup_percentage')
  double? get markupPercentage;
  @override // ← ?
  @JsonKey(name: 'effective_rate')
  double? get effectiveRate;
  @override // ← ?
  @JsonKey(name: 'is_active')
  bool? get isActive;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$ExchangeRateImplCopyWith<_$ExchangeRateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExchangeCalculateRequest _$ExchangeCalculateRequestFromJson(
    Map<String, dynamic> json) {
  return _ExchangeCalculateRequest.fromJson(json);
}

/// @nodoc
mixin _$ExchangeCalculateRequest {
  @JsonKey(name: 'from_currency')
  String get fromCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_currency')
  String get toCurrency => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'apply_markup')
  bool get applyMarkup => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ExchangeCalculateRequestCopyWith<ExchangeCalculateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExchangeCalculateRequestCopyWith<$Res> {
  factory $ExchangeCalculateRequestCopyWith(ExchangeCalculateRequest value,
          $Res Function(ExchangeCalculateRequest) then) =
      _$ExchangeCalculateRequestCopyWithImpl<$Res, ExchangeCalculateRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'from_currency') String fromCurrency,
      @JsonKey(name: 'to_currency') String toCurrency,
      double amount,
      @JsonKey(name: 'apply_markup') bool applyMarkup});
}

/// @nodoc
class _$ExchangeCalculateRequestCopyWithImpl<$Res,
        $Val extends ExchangeCalculateRequest>
    implements $ExchangeCalculateRequestCopyWith<$Res> {
  _$ExchangeCalculateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? amount = null,
    Object? applyMarkup = null,
  }) {
    return _then(_value.copyWith(
      fromCurrency: null == fromCurrency
          ? _value.fromCurrency
          : fromCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      toCurrency: null == toCurrency
          ? _value.toCurrency
          : toCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      applyMarkup: null == applyMarkup
          ? _value.applyMarkup
          : applyMarkup // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ExchangeCalculateRequestImplCopyWith<$Res>
    implements $ExchangeCalculateRequestCopyWith<$Res> {
  factory _$$ExchangeCalculateRequestImplCopyWith(
          _$ExchangeCalculateRequestImpl value,
          $Res Function(_$ExchangeCalculateRequestImpl) then) =
      __$$ExchangeCalculateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'from_currency') String fromCurrency,
      @JsonKey(name: 'to_currency') String toCurrency,
      double amount,
      @JsonKey(name: 'apply_markup') bool applyMarkup});
}

/// @nodoc
class __$$ExchangeCalculateRequestImplCopyWithImpl<$Res>
    extends _$ExchangeCalculateRequestCopyWithImpl<$Res,
        _$ExchangeCalculateRequestImpl>
    implements _$$ExchangeCalculateRequestImplCopyWith<$Res> {
  __$$ExchangeCalculateRequestImplCopyWithImpl(
      _$ExchangeCalculateRequestImpl _value,
      $Res Function(_$ExchangeCalculateRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? amount = null,
    Object? applyMarkup = null,
  }) {
    return _then(_$ExchangeCalculateRequestImpl(
      fromCurrency: null == fromCurrency
          ? _value.fromCurrency
          : fromCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      toCurrency: null == toCurrency
          ? _value.toCurrency
          : toCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      applyMarkup: null == applyMarkup
          ? _value.applyMarkup
          : applyMarkup // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ExchangeCalculateRequestImpl implements _ExchangeCalculateRequest {
  const _$ExchangeCalculateRequestImpl(
      {@JsonKey(name: 'from_currency') required this.fromCurrency,
      @JsonKey(name: 'to_currency') required this.toCurrency,
      required this.amount,
      @JsonKey(name: 'apply_markup') this.applyMarkup = true});

  factory _$ExchangeCalculateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExchangeCalculateRequestImplFromJson(json);

  @override
  @JsonKey(name: 'from_currency')
  final String fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  final String toCurrency;
  @override
  final double amount;
  @override
  @JsonKey(name: 'apply_markup')
  final bool applyMarkup;

  @override
  String toString() {
    return 'ExchangeCalculateRequest(fromCurrency: $fromCurrency, toCurrency: $toCurrency, amount: $amount, applyMarkup: $applyMarkup)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExchangeCalculateRequestImpl &&
            (identical(other.fromCurrency, fromCurrency) ||
                other.fromCurrency == fromCurrency) &&
            (identical(other.toCurrency, toCurrency) ||
                other.toCurrency == toCurrency) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.applyMarkup, applyMarkup) ||
                other.applyMarkup == applyMarkup));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, fromCurrency, toCurrency, amount, applyMarkup);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ExchangeCalculateRequestImplCopyWith<_$ExchangeCalculateRequestImpl>
      get copyWith => __$$ExchangeCalculateRequestImplCopyWithImpl<
          _$ExchangeCalculateRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExchangeCalculateRequestImplToJson(
      this,
    );
  }
}

abstract class _ExchangeCalculateRequest implements ExchangeCalculateRequest {
  const factory _ExchangeCalculateRequest(
          {@JsonKey(name: 'from_currency') required final String fromCurrency,
          @JsonKey(name: 'to_currency') required final String toCurrency,
          required final double amount,
          @JsonKey(name: 'apply_markup') final bool applyMarkup}) =
      _$ExchangeCalculateRequestImpl;

  factory _ExchangeCalculateRequest.fromJson(Map<String, dynamic> json) =
      _$ExchangeCalculateRequestImpl.fromJson;

  @override
  @JsonKey(name: 'from_currency')
  String get fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  String get toCurrency;
  @override
  double get amount;
  @override
  @JsonKey(name: 'apply_markup')
  bool get applyMarkup;
  @override
  @JsonKey(ignore: true)
  _$$ExchangeCalculateRequestImplCopyWith<_$ExchangeCalculateRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ExchangeCalculateResponse _$ExchangeCalculateResponseFromJson(
    Map<String, dynamic> json) {
  return _ExchangeCalculateResponse.fromJson(json);
}

/// @nodoc
mixin _$ExchangeCalculateResponse {
  @JsonKey(name: 'from_currency')
  String get fromCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_currency')
  String get toCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'amount_from')
  double get amountSent => throw _privateConstructorUsedError;
  @JsonKey(name: 'amount_to')
  double get amountReceived => throw _privateConstructorUsedError;
  double get rate => throw _privateConstructorUsedError;
  @JsonKey(name: 'markup_percentage')
  double get markupPercentage => throw _privateConstructorUsedError;
  @JsonKey(name: 'calculated_at')
  DateTime get calculatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ExchangeCalculateResponseCopyWith<ExchangeCalculateResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExchangeCalculateResponseCopyWith<$Res> {
  factory $ExchangeCalculateResponseCopyWith(ExchangeCalculateResponse value,
          $Res Function(ExchangeCalculateResponse) then) =
      _$ExchangeCalculateResponseCopyWithImpl<$Res, ExchangeCalculateResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'from_currency') String fromCurrency,
      @JsonKey(name: 'to_currency') String toCurrency,
      @JsonKey(name: 'amount_from') double amountSent,
      @JsonKey(name: 'amount_to') double amountReceived,
      double rate,
      @JsonKey(name: 'markup_percentage') double markupPercentage,
      @JsonKey(name: 'calculated_at') DateTime calculatedAt});
}

/// @nodoc
class _$ExchangeCalculateResponseCopyWithImpl<$Res,
        $Val extends ExchangeCalculateResponse>
    implements $ExchangeCalculateResponseCopyWith<$Res> {
  _$ExchangeCalculateResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? amountSent = null,
    Object? amountReceived = null,
    Object? rate = null,
    Object? markupPercentage = null,
    Object? calculatedAt = null,
  }) {
    return _then(_value.copyWith(
      fromCurrency: null == fromCurrency
          ? _value.fromCurrency
          : fromCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      toCurrency: null == toCurrency
          ? _value.toCurrency
          : toCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      amountSent: null == amountSent
          ? _value.amountSent
          : amountSent // ignore: cast_nullable_to_non_nullable
              as double,
      amountReceived: null == amountReceived
          ? _value.amountReceived
          : amountReceived // ignore: cast_nullable_to_non_nullable
              as double,
      rate: null == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as double,
      markupPercentage: null == markupPercentage
          ? _value.markupPercentage
          : markupPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      calculatedAt: null == calculatedAt
          ? _value.calculatedAt
          : calculatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ExchangeCalculateResponseImplCopyWith<$Res>
    implements $ExchangeCalculateResponseCopyWith<$Res> {
  factory _$$ExchangeCalculateResponseImplCopyWith(
          _$ExchangeCalculateResponseImpl value,
          $Res Function(_$ExchangeCalculateResponseImpl) then) =
      __$$ExchangeCalculateResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'from_currency') String fromCurrency,
      @JsonKey(name: 'to_currency') String toCurrency,
      @JsonKey(name: 'amount_from') double amountSent,
      @JsonKey(name: 'amount_to') double amountReceived,
      double rate,
      @JsonKey(name: 'markup_percentage') double markupPercentage,
      @JsonKey(name: 'calculated_at') DateTime calculatedAt});
}

/// @nodoc
class __$$ExchangeCalculateResponseImplCopyWithImpl<$Res>
    extends _$ExchangeCalculateResponseCopyWithImpl<$Res,
        _$ExchangeCalculateResponseImpl>
    implements _$$ExchangeCalculateResponseImplCopyWith<$Res> {
  __$$ExchangeCalculateResponseImplCopyWithImpl(
      _$ExchangeCalculateResponseImpl _value,
      $Res Function(_$ExchangeCalculateResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? amountSent = null,
    Object? amountReceived = null,
    Object? rate = null,
    Object? markupPercentage = null,
    Object? calculatedAt = null,
  }) {
    return _then(_$ExchangeCalculateResponseImpl(
      fromCurrency: null == fromCurrency
          ? _value.fromCurrency
          : fromCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      toCurrency: null == toCurrency
          ? _value.toCurrency
          : toCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      amountSent: null == amountSent
          ? _value.amountSent
          : amountSent // ignore: cast_nullable_to_non_nullable
              as double,
      amountReceived: null == amountReceived
          ? _value.amountReceived
          : amountReceived // ignore: cast_nullable_to_non_nullable
              as double,
      rate: null == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as double,
      markupPercentage: null == markupPercentage
          ? _value.markupPercentage
          : markupPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      calculatedAt: null == calculatedAt
          ? _value.calculatedAt
          : calculatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ExchangeCalculateResponseImpl implements _ExchangeCalculateResponse {
  const _$ExchangeCalculateResponseImpl(
      {@JsonKey(name: 'from_currency') required this.fromCurrency,
      @JsonKey(name: 'to_currency') required this.toCurrency,
      @JsonKey(name: 'amount_from') required this.amountSent,
      @JsonKey(name: 'amount_to') required this.amountReceived,
      required this.rate,
      @JsonKey(name: 'markup_percentage') required this.markupPercentage,
      @JsonKey(name: 'calculated_at') required this.calculatedAt});

  factory _$ExchangeCalculateResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExchangeCalculateResponseImplFromJson(json);

  @override
  @JsonKey(name: 'from_currency')
  final String fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  final String toCurrency;
  @override
  @JsonKey(name: 'amount_from')
  final double amountSent;
  @override
  @JsonKey(name: 'amount_to')
  final double amountReceived;
  @override
  final double rate;
  @override
  @JsonKey(name: 'markup_percentage')
  final double markupPercentage;
  @override
  @JsonKey(name: 'calculated_at')
  final DateTime calculatedAt;

  @override
  String toString() {
    return 'ExchangeCalculateResponse(fromCurrency: $fromCurrency, toCurrency: $toCurrency, amountSent: $amountSent, amountReceived: $amountReceived, rate: $rate, markupPercentage: $markupPercentage, calculatedAt: $calculatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExchangeCalculateResponseImpl &&
            (identical(other.fromCurrency, fromCurrency) ||
                other.fromCurrency == fromCurrency) &&
            (identical(other.toCurrency, toCurrency) ||
                other.toCurrency == toCurrency) &&
            (identical(other.amountSent, amountSent) ||
                other.amountSent == amountSent) &&
            (identical(other.amountReceived, amountReceived) ||
                other.amountReceived == amountReceived) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.markupPercentage, markupPercentage) ||
                other.markupPercentage == markupPercentage) &&
            (identical(other.calculatedAt, calculatedAt) ||
                other.calculatedAt == calculatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, fromCurrency, toCurrency,
      amountSent, amountReceived, rate, markupPercentage, calculatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ExchangeCalculateResponseImplCopyWith<_$ExchangeCalculateResponseImpl>
      get copyWith => __$$ExchangeCalculateResponseImplCopyWithImpl<
          _$ExchangeCalculateResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExchangeCalculateResponseImplToJson(
      this,
    );
  }
}

abstract class _ExchangeCalculateResponse implements ExchangeCalculateResponse {
  const factory _ExchangeCalculateResponse(
      {@JsonKey(name: 'from_currency') required final String fromCurrency,
      @JsonKey(name: 'to_currency') required final String toCurrency,
      @JsonKey(name: 'amount_from') required final double amountSent,
      @JsonKey(name: 'amount_to') required final double amountReceived,
      required final double rate,
      @JsonKey(name: 'markup_percentage')
      required final double markupPercentage,
      @JsonKey(name: 'calculated_at')
      required final DateTime calculatedAt}) = _$ExchangeCalculateResponseImpl;

  factory _ExchangeCalculateResponse.fromJson(Map<String, dynamic> json) =
      _$ExchangeCalculateResponseImpl.fromJson;

  @override
  @JsonKey(name: 'from_currency')
  String get fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  String get toCurrency;
  @override
  @JsonKey(name: 'amount_from')
  double get amountSent;
  @override
  @JsonKey(name: 'amount_to')
  double get amountReceived;
  @override
  double get rate;
  @override
  @JsonKey(name: 'markup_percentage')
  double get markupPercentage;
  @override
  @JsonKey(name: 'calculated_at')
  DateTime get calculatedAt;
  @override
  @JsonKey(ignore: true)
  _$$ExchangeCalculateResponseImplCopyWith<_$ExchangeCalculateResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ExchangeRateCalculation _$ExchangeRateCalculationFromJson(
    Map<String, dynamic> json) {
  return _ExchangeRateCalculation.fromJson(json);
}

/// @nodoc
mixin _$ExchangeRateCalculation {
  /// Montant à envoyer
  double get amount => throw _privateConstructorUsedError;

  /// Devise d'envoi
  String get fromCurrency => throw _privateConstructorUsedError;

  /// Devise de réception
  String get toCurrency => throw _privateConstructorUsedError;

  /// Taux de change
  double get rate => throw _privateConstructorUsedError;

  /// Markup (commission sur le taux)
// @Default(0.0) double markup,
  /// Pourcentage de markup
// @Default(0.0) double markupPercentage,
  /// Frais de transfert
  double get fees => throw _privateConstructorUsedError;

  /// Montant que le destinataire recevra
  double get amountReceived => throw _privateConstructorUsedError;

  /// Montant total à payer (montant + frais)
  double get totalAmount => throw _privateConstructorUsedError;

  /// Date du calcul
  DateTime get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ExchangeRateCalculationCopyWith<ExchangeRateCalculation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExchangeRateCalculationCopyWith<$Res> {
  factory $ExchangeRateCalculationCopyWith(ExchangeRateCalculation value,
          $Res Function(ExchangeRateCalculation) then) =
      _$ExchangeRateCalculationCopyWithImpl<$Res, ExchangeRateCalculation>;
  @useResult
  $Res call(
      {double amount,
      String fromCurrency,
      String toCurrency,
      double rate,
      double fees,
      double amountReceived,
      double totalAmount,
      DateTime createdAt});
}

/// @nodoc
class _$ExchangeRateCalculationCopyWithImpl<$Res,
        $Val extends ExchangeRateCalculation>
    implements $ExchangeRateCalculationCopyWith<$Res> {
  _$ExchangeRateCalculationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? rate = null,
    Object? fees = null,
    Object? amountReceived = null,
    Object? totalAmount = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      fromCurrency: null == fromCurrency
          ? _value.fromCurrency
          : fromCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      toCurrency: null == toCurrency
          ? _value.toCurrency
          : toCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      rate: null == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as double,
      fees: null == fees
          ? _value.fees
          : fees // ignore: cast_nullable_to_non_nullable
              as double,
      amountReceived: null == amountReceived
          ? _value.amountReceived
          : amountReceived // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ExchangeRateCalculationImplCopyWith<$Res>
    implements $ExchangeRateCalculationCopyWith<$Res> {
  factory _$$ExchangeRateCalculationImplCopyWith(
          _$ExchangeRateCalculationImpl value,
          $Res Function(_$ExchangeRateCalculationImpl) then) =
      __$$ExchangeRateCalculationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double amount,
      String fromCurrency,
      String toCurrency,
      double rate,
      double fees,
      double amountReceived,
      double totalAmount,
      DateTime createdAt});
}

/// @nodoc
class __$$ExchangeRateCalculationImplCopyWithImpl<$Res>
    extends _$ExchangeRateCalculationCopyWithImpl<$Res,
        _$ExchangeRateCalculationImpl>
    implements _$$ExchangeRateCalculationImplCopyWith<$Res> {
  __$$ExchangeRateCalculationImplCopyWithImpl(
      _$ExchangeRateCalculationImpl _value,
      $Res Function(_$ExchangeRateCalculationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? rate = null,
    Object? fees = null,
    Object? amountReceived = null,
    Object? totalAmount = null,
    Object? createdAt = null,
  }) {
    return _then(_$ExchangeRateCalculationImpl(
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      fromCurrency: null == fromCurrency
          ? _value.fromCurrency
          : fromCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      toCurrency: null == toCurrency
          ? _value.toCurrency
          : toCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      rate: null == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as double,
      fees: null == fees
          ? _value.fees
          : fees // ignore: cast_nullable_to_non_nullable
              as double,
      amountReceived: null == amountReceived
          ? _value.amountReceived
          : amountReceived // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ExchangeRateCalculationImpl implements _ExchangeRateCalculation {
  const _$ExchangeRateCalculationImpl(
      {required this.amount,
      required this.fromCurrency,
      required this.toCurrency,
      required this.rate,
      this.fees = 0.0,
      required this.amountReceived,
      required this.totalAmount,
      required this.createdAt});

  factory _$ExchangeRateCalculationImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExchangeRateCalculationImplFromJson(json);

  /// Montant à envoyer
  @override
  final double amount;

  /// Devise d'envoi
  @override
  final String fromCurrency;

  /// Devise de réception
  @override
  final String toCurrency;

  /// Taux de change
  @override
  final double rate;

  /// Markup (commission sur le taux)
// @Default(0.0) double markup,
  /// Pourcentage de markup
// @Default(0.0) double markupPercentage,
  /// Frais de transfert
  @override
  @JsonKey()
  final double fees;

  /// Montant que le destinataire recevra
  @override
  final double amountReceived;

  /// Montant total à payer (montant + frais)
  @override
  final double totalAmount;

  /// Date du calcul
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'ExchangeRateCalculation(amount: $amount, fromCurrency: $fromCurrency, toCurrency: $toCurrency, rate: $rate, fees: $fees, amountReceived: $amountReceived, totalAmount: $totalAmount, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExchangeRateCalculationImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.fromCurrency, fromCurrency) ||
                other.fromCurrency == fromCurrency) &&
            (identical(other.toCurrency, toCurrency) ||
                other.toCurrency == toCurrency) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.fees, fees) || other.fees == fees) &&
            (identical(other.amountReceived, amountReceived) ||
                other.amountReceived == amountReceived) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, amount, fromCurrency, toCurrency,
      rate, fees, amountReceived, totalAmount, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ExchangeRateCalculationImplCopyWith<_$ExchangeRateCalculationImpl>
      get copyWith => __$$ExchangeRateCalculationImplCopyWithImpl<
          _$ExchangeRateCalculationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExchangeRateCalculationImplToJson(
      this,
    );
  }
}

abstract class _ExchangeRateCalculation implements ExchangeRateCalculation {
  const factory _ExchangeRateCalculation(
      {required final double amount,
      required final String fromCurrency,
      required final String toCurrency,
      required final double rate,
      final double fees,
      required final double amountReceived,
      required final double totalAmount,
      required final DateTime createdAt}) = _$ExchangeRateCalculationImpl;

  factory _ExchangeRateCalculation.fromJson(Map<String, dynamic> json) =
      _$ExchangeRateCalculationImpl.fromJson;

  @override

  /// Montant à envoyer
  double get amount;
  @override

  /// Devise d'envoi
  String get fromCurrency;
  @override

  /// Devise de réception
  String get toCurrency;
  @override

  /// Taux de change
  double get rate;
  @override

  /// Markup (commission sur le taux)
// @Default(0.0) double markup,
  /// Pourcentage de markup
// @Default(0.0) double markupPercentage,
  /// Frais de transfert
  double get fees;
  @override

  /// Montant que le destinataire recevra
  double get amountReceived;
  @override

  /// Montant total à payer (montant + frais)
  double get totalAmount;
  @override

  /// Date du calcul
  DateTime get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$ExchangeRateCalculationImplCopyWith<_$ExchangeRateCalculationImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Country _$CountryFromJson(Map<String, dynamic> json) {
  return _Country.fromJson(json);
}

/// @nodoc
mixin _$Country {
  String get id => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'name_fr')
  String? get nameFr => throw _privateConstructorUsedError;
  @JsonKey(name: 'dial_code')
  String get phoneCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'flag')
  String get flagCode => throw _privateConstructorUsedError;
  Currency? get currency => throw _privateConstructorUsedError;
  @JsonKey(name: 'display_order')
  int? get displayOrder => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'can_send_from')
  bool get canSendFrom => throw _privateConstructorUsedError;
  @JsonKey(name: 'can_send_to')
  bool get canSendTo => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'phone_number_length')
  int get phoneNumberLength => throw _privateConstructorUsedError;
  @JsonKey(name: 'phone_format_example')
  String get phoneFormatter => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CountryCopyWith<Country> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CountryCopyWith<$Res> {
  factory $CountryCopyWith(Country value, $Res Function(Country) then) =
      _$CountryCopyWithImpl<$Res, Country>;
  @useResult
  $Res call(
      {String id,
      String code,
      String name,
      @JsonKey(name: 'name_fr') String? nameFr,
      @JsonKey(name: 'dial_code') String phoneCode,
      @JsonKey(name: 'flag') String flagCode,
      Currency? currency,
      @JsonKey(name: 'display_order') int? displayOrder,
      String? description,
      @JsonKey(name: 'can_send_from') bool canSendFrom,
      @JsonKey(name: 'can_send_to') bool canSendTo,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'phone_number_length') int phoneNumberLength,
      @JsonKey(name: 'phone_format_example') String phoneFormatter});

  $CurrencyCopyWith<$Res>? get currency;
}

/// @nodoc
class _$CountryCopyWithImpl<$Res, $Val extends Country>
    implements $CountryCopyWith<$Res> {
  _$CountryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? name = null,
    Object? nameFr = freezed,
    Object? phoneCode = null,
    Object? flagCode = null,
    Object? currency = freezed,
    Object? displayOrder = freezed,
    Object? description = freezed,
    Object? canSendFrom = null,
    Object? canSendTo = null,
    Object? isActive = null,
    Object? phoneNumberLength = null,
    Object? phoneFormatter = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      nameFr: freezed == nameFr
          ? _value.nameFr
          : nameFr // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneCode: null == phoneCode
          ? _value.phoneCode
          : phoneCode // ignore: cast_nullable_to_non_nullable
              as String,
      flagCode: null == flagCode
          ? _value.flagCode
          : flagCode // ignore: cast_nullable_to_non_nullable
              as String,
      currency: freezed == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as Currency?,
      displayOrder: freezed == displayOrder
          ? _value.displayOrder
          : displayOrder // ignore: cast_nullable_to_non_nullable
              as int?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      canSendFrom: null == canSendFrom
          ? _value.canSendFrom
          : canSendFrom // ignore: cast_nullable_to_non_nullable
              as bool,
      canSendTo: null == canSendTo
          ? _value.canSendTo
          : canSendTo // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      phoneNumberLength: null == phoneNumberLength
          ? _value.phoneNumberLength
          : phoneNumberLength // ignore: cast_nullable_to_non_nullable
              as int,
      phoneFormatter: null == phoneFormatter
          ? _value.phoneFormatter
          : phoneFormatter // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CurrencyCopyWith<$Res>? get currency {
    if (_value.currency == null) {
      return null;
    }

    return $CurrencyCopyWith<$Res>(_value.currency!, (value) {
      return _then(_value.copyWith(currency: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CountryImplCopyWith<$Res> implements $CountryCopyWith<$Res> {
  factory _$$CountryImplCopyWith(
          _$CountryImpl value, $Res Function(_$CountryImpl) then) =
      __$$CountryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String code,
      String name,
      @JsonKey(name: 'name_fr') String? nameFr,
      @JsonKey(name: 'dial_code') String phoneCode,
      @JsonKey(name: 'flag') String flagCode,
      Currency? currency,
      @JsonKey(name: 'display_order') int? displayOrder,
      String? description,
      @JsonKey(name: 'can_send_from') bool canSendFrom,
      @JsonKey(name: 'can_send_to') bool canSendTo,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'phone_number_length') int phoneNumberLength,
      @JsonKey(name: 'phone_format_example') String phoneFormatter});

  @override
  $CurrencyCopyWith<$Res>? get currency;
}

/// @nodoc
class __$$CountryImplCopyWithImpl<$Res>
    extends _$CountryCopyWithImpl<$Res, _$CountryImpl>
    implements _$$CountryImplCopyWith<$Res> {
  __$$CountryImplCopyWithImpl(
      _$CountryImpl _value, $Res Function(_$CountryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? name = null,
    Object? nameFr = freezed,
    Object? phoneCode = null,
    Object? flagCode = null,
    Object? currency = freezed,
    Object? displayOrder = freezed,
    Object? description = freezed,
    Object? canSendFrom = null,
    Object? canSendTo = null,
    Object? isActive = null,
    Object? phoneNumberLength = null,
    Object? phoneFormatter = null,
  }) {
    return _then(_$CountryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      nameFr: freezed == nameFr
          ? _value.nameFr
          : nameFr // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneCode: null == phoneCode
          ? _value.phoneCode
          : phoneCode // ignore: cast_nullable_to_non_nullable
              as String,
      flagCode: null == flagCode
          ? _value.flagCode
          : flagCode // ignore: cast_nullable_to_non_nullable
              as String,
      currency: freezed == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as Currency?,
      displayOrder: freezed == displayOrder
          ? _value.displayOrder
          : displayOrder // ignore: cast_nullable_to_non_nullable
              as int?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      canSendFrom: null == canSendFrom
          ? _value.canSendFrom
          : canSendFrom // ignore: cast_nullable_to_non_nullable
              as bool,
      canSendTo: null == canSendTo
          ? _value.canSendTo
          : canSendTo // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      phoneNumberLength: null == phoneNumberLength
          ? _value.phoneNumberLength
          : phoneNumberLength // ignore: cast_nullable_to_non_nullable
              as int,
      phoneFormatter: null == phoneFormatter
          ? _value.phoneFormatter
          : phoneFormatter // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CountryImpl extends _Country {
  const _$CountryImpl(
      {required this.id,
      required this.code,
      required this.name,
      @JsonKey(name: 'name_fr') this.nameFr,
      @JsonKey(name: 'dial_code') required this.phoneCode,
      @JsonKey(name: 'flag') required this.flagCode,
      this.currency,
      @JsonKey(name: 'display_order') this.displayOrder,
      this.description,
      @JsonKey(name: 'can_send_from') required this.canSendFrom,
      @JsonKey(name: 'can_send_to') required this.canSendTo,
      @JsonKey(name: 'is_active') required this.isActive,
      @JsonKey(name: 'phone_number_length') required this.phoneNumberLength,
      @JsonKey(name: 'phone_format_example') required this.phoneFormatter})
      : super._();

  factory _$CountryImpl.fromJson(Map<String, dynamic> json) =>
      _$$CountryImplFromJson(json);

  @override
  final String id;
  @override
  final String code;
  @override
  final String name;
  @override
  @JsonKey(name: 'name_fr')
  final String? nameFr;
  @override
  @JsonKey(name: 'dial_code')
  final String phoneCode;
  @override
  @JsonKey(name: 'flag')
  final String flagCode;
  @override
  final Currency? currency;
  @override
  @JsonKey(name: 'display_order')
  final int? displayOrder;
  @override
  final String? description;
  @override
  @JsonKey(name: 'can_send_from')
  final bool canSendFrom;
  @override
  @JsonKey(name: 'can_send_to')
  final bool canSendTo;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'phone_number_length')
  final int phoneNumberLength;
  @override
  @JsonKey(name: 'phone_format_example')
  final String phoneFormatter;

  @override
  String toString() {
    return 'Country(id: $id, code: $code, name: $name, nameFr: $nameFr, phoneCode: $phoneCode, flagCode: $flagCode, currency: $currency, displayOrder: $displayOrder, description: $description, canSendFrom: $canSendFrom, canSendTo: $canSendTo, isActive: $isActive, phoneNumberLength: $phoneNumberLength, phoneFormatter: $phoneFormatter)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CountryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.nameFr, nameFr) || other.nameFr == nameFr) &&
            (identical(other.phoneCode, phoneCode) ||
                other.phoneCode == phoneCode) &&
            (identical(other.flagCode, flagCode) ||
                other.flagCode == flagCode) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.displayOrder, displayOrder) ||
                other.displayOrder == displayOrder) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.canSendFrom, canSendFrom) ||
                other.canSendFrom == canSendFrom) &&
            (identical(other.canSendTo, canSendTo) ||
                other.canSendTo == canSendTo) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.phoneNumberLength, phoneNumberLength) ||
                other.phoneNumberLength == phoneNumberLength) &&
            (identical(other.phoneFormatter, phoneFormatter) ||
                other.phoneFormatter == phoneFormatter));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      code,
      name,
      nameFr,
      phoneCode,
      flagCode,
      currency,
      displayOrder,
      description,
      canSendFrom,
      canSendTo,
      isActive,
      phoneNumberLength,
      phoneFormatter);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CountryImplCopyWith<_$CountryImpl> get copyWith =>
      __$$CountryImplCopyWithImpl<_$CountryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CountryImplToJson(
      this,
    );
  }
}

abstract class _Country extends Country {
  const factory _Country(
      {required final String id,
      required final String code,
      required final String name,
      @JsonKey(name: 'name_fr') final String? nameFr,
      @JsonKey(name: 'dial_code') required final String phoneCode,
      @JsonKey(name: 'flag') required final String flagCode,
      final Currency? currency,
      @JsonKey(name: 'display_order') final int? displayOrder,
      final String? description,
      @JsonKey(name: 'can_send_from') required final bool canSendFrom,
      @JsonKey(name: 'can_send_to') required final bool canSendTo,
      @JsonKey(name: 'is_active') required final bool isActive,
      @JsonKey(name: 'phone_number_length')
      required final int phoneNumberLength,
      @JsonKey(name: 'phone_format_example')
      required final String phoneFormatter}) = _$CountryImpl;
  const _Country._() : super._();

  factory _Country.fromJson(Map<String, dynamic> json) = _$CountryImpl.fromJson;

  @override
  String get id;
  @override
  String get code;
  @override
  String get name;
  @override
  @JsonKey(name: 'name_fr')
  String? get nameFr;
  @override
  @JsonKey(name: 'dial_code')
  String get phoneCode;
  @override
  @JsonKey(name: 'flag')
  String get flagCode;
  @override
  Currency? get currency;
  @override
  @JsonKey(name: 'display_order')
  int? get displayOrder;
  @override
  String? get description;
  @override
  @JsonKey(name: 'can_send_from')
  bool get canSendFrom;
  @override
  @JsonKey(name: 'can_send_to')
  bool get canSendTo;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;
  @override
  @JsonKey(name: 'phone_number_length')
  int get phoneNumberLength;
  @override
  @JsonKey(name: 'phone_format_example')
  String get phoneFormatter;
  @override
  @JsonKey(ignore: true)
  _$$CountryImplCopyWith<_$CountryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransferRecipient _$TransferRecipientFromJson(Map<String, dynamic> json) {
  return _TransferRecipient.fromJson(json);
}

/// @nodoc
mixin _$TransferRecipient {
  String get name => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'country_code')
  String get countryCode => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransferRecipientCopyWith<TransferRecipient> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferRecipientCopyWith<$Res> {
  factory $TransferRecipientCopyWith(
          TransferRecipient value, $Res Function(TransferRecipient) then) =
      _$TransferRecipientCopyWithImpl<$Res, TransferRecipient>;
  @useResult
  $Res call(
      {String name,
      String phone,
      String? email,
      @JsonKey(name: 'country_code') String countryCode});
}

/// @nodoc
class _$TransferRecipientCopyWithImpl<$Res, $Val extends TransferRecipient>
    implements $TransferRecipientCopyWith<$Res> {
  _$TransferRecipientCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? phone = null,
    Object? email = freezed,
    Object? countryCode = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransferRecipientImplCopyWith<$Res>
    implements $TransferRecipientCopyWith<$Res> {
  factory _$$TransferRecipientImplCopyWith(_$TransferRecipientImpl value,
          $Res Function(_$TransferRecipientImpl) then) =
      __$$TransferRecipientImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      String phone,
      String? email,
      @JsonKey(name: 'country_code') String countryCode});
}

/// @nodoc
class __$$TransferRecipientImplCopyWithImpl<$Res>
    extends _$TransferRecipientCopyWithImpl<$Res, _$TransferRecipientImpl>
    implements _$$TransferRecipientImplCopyWith<$Res> {
  __$$TransferRecipientImplCopyWithImpl(_$TransferRecipientImpl _value,
      $Res Function(_$TransferRecipientImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? phone = null,
    Object? email = freezed,
    Object? countryCode = null,
  }) {
    return _then(_$TransferRecipientImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferRecipientImpl implements _TransferRecipient {
  const _$TransferRecipientImpl(
      {required this.name,
      required this.phone,
      this.email,
      @JsonKey(name: 'country_code') required this.countryCode});

  factory _$TransferRecipientImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferRecipientImplFromJson(json);

  @override
  final String name;
  @override
  final String phone;
  @override
  final String? email;
  @override
  @JsonKey(name: 'country_code')
  final String countryCode;

  @override
  String toString() {
    return 'TransferRecipient(name: $name, phone: $phone, email: $email, countryCode: $countryCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferRecipientImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name, phone, email, countryCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferRecipientImplCopyWith<_$TransferRecipientImpl> get copyWith =>
      __$$TransferRecipientImplCopyWithImpl<_$TransferRecipientImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferRecipientImplToJson(
      this,
    );
  }
}

abstract class _TransferRecipient implements TransferRecipient {
  const factory _TransferRecipient(
          {required final String name,
          required final String phone,
          final String? email,
          @JsonKey(name: 'country_code') required final String countryCode}) =
      _$TransferRecipientImpl;

  factory _TransferRecipient.fromJson(Map<String, dynamic> json) =
      _$TransferRecipientImpl.fromJson;

  @override
  String get name;
  @override
  String get phone;
  @override
  String? get email;
  @override
  @JsonKey(name: 'country_code')
  String get countryCode;
  @override
  @JsonKey(ignore: true)
  _$$TransferRecipientImplCopyWith<_$TransferRecipientImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Transfer _$TransferFromJson(Map<String, dynamic> json) {
  return _Transfer.fromJson(json);
}

/// @nodoc
mixin _$Transfer {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'transfer_id')
  String get transferId => throw _privateConstructorUsedError;
  @JsonKey(name: 'sender_id')
  String get senderId => throw _privateConstructorUsedError;
  @JsonKey(name: 'send_amount')
  double get sendAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'send_currency_code')
  String get sendCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'receive_amount')
  double get receiveAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'receive_currency_code')
  String get receiveCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'exchange_rate')
  double get exchangeRate => throw _privateConstructorUsedError;
  double get fees => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_amount')
  double get totalAmount => throw _privateConstructorUsedError;
  TransferStatus get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_name')
  String get recipientName => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_phone')
  String get recipientPhone => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_email')
  String? get recipientEmail => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_country_code')
  String get recipientCountryCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'sender_payment_method_id')
  String get senderPaymentMethodId => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_payment_method_id')
  String get recipientPaymentMethodId => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_account_id')
  String? get paymentAccountId =>
      throw _privateConstructorUsedError; // NOUVEAUX CHAMPS - Relations avec les méthodes de paiement
  @JsonKey(name: 'sender_payment_method')
  PaymentMethod? get senderPaymentMethod => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_payment_method')
  PaymentMethod? get recipientPaymentMethod =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_account')
  PaymentAccountPublic? get paymentMethod => throw _privateConstructorUsedError;
  @JsonKey(name: 'transaction_id')
  String? get transactionId => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_reference')
  String? get paymentReference => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_at')
  DateTime? get expiresAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_received_at')
  DateTime? get paymentReceivedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'processing_started_at')
  DateTime? get processingStartedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'completed_at')
  DateTime? get completedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'cancelled_at')
  DateTime? get cancelledAt => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(name: 'cancellation_reason')
  String? get cancellationReason => throw _privateConstructorUsedError;
  @JsonKey(name: 'failure_reason')
  String? get failureReason => throw _privateConstructorUsedError;
  @JsonKey(name: 'ip_address')
  String? get ipAddress => throw _privateConstructorUsedError;
  @JsonKey(name: 'processed_by_user_id')
  int? get processedByUserId => throw _privateConstructorUsedError;
  @JsonKey(name: 'can_be_cancelled')
  bool? get canBeCancelled => throw _privateConstructorUsedError;
  @JsonKey(name: 'can_be_resumed')
  bool? get canBeResumed => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_label_fr')
  String? get statusLabelFr => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransferCopyWith<Transfer> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferCopyWith<$Res> {
  factory $TransferCopyWith(Transfer value, $Res Function(Transfer) then) =
      _$TransferCopyWithImpl<$Res, Transfer>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'transfer_id') String transferId,
      @JsonKey(name: 'sender_id') String senderId,
      @JsonKey(name: 'send_amount') double sendAmount,
      @JsonKey(name: 'send_currency_code') String sendCurrency,
      @JsonKey(name: 'receive_amount') double receiveAmount,
      @JsonKey(name: 'receive_currency_code') String receiveCurrency,
      @JsonKey(name: 'exchange_rate') double exchangeRate,
      double fees,
      @JsonKey(name: 'total_amount') double totalAmount,
      TransferStatus status,
      @JsonKey(name: 'recipient_name') String recipientName,
      @JsonKey(name: 'recipient_phone') String recipientPhone,
      @JsonKey(name: 'recipient_email') String? recipientEmail,
      @JsonKey(name: 'recipient_country_code') String recipientCountryCode,
      @JsonKey(name: 'sender_payment_method_id') String senderPaymentMethodId,
      @JsonKey(name: 'recipient_payment_method_id')
      String recipientPaymentMethodId,
      @JsonKey(name: 'payment_account_id') String? paymentAccountId,
      @JsonKey(name: 'sender_payment_method')
      PaymentMethod? senderPaymentMethod,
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
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});

  $PaymentMethodCopyWith<$Res>? get senderPaymentMethod;
  $PaymentMethodCopyWith<$Res>? get recipientPaymentMethod;
  $PaymentAccountPublicCopyWith<$Res>? get paymentMethod;
}

/// @nodoc
class _$TransferCopyWithImpl<$Res, $Val extends Transfer>
    implements $TransferCopyWith<$Res> {
  _$TransferCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transferId = null,
    Object? senderId = null,
    Object? sendAmount = null,
    Object? sendCurrency = null,
    Object? receiveAmount = null,
    Object? receiveCurrency = null,
    Object? exchangeRate = null,
    Object? fees = null,
    Object? totalAmount = null,
    Object? status = null,
    Object? recipientName = null,
    Object? recipientPhone = null,
    Object? recipientEmail = freezed,
    Object? recipientCountryCode = null,
    Object? senderPaymentMethodId = null,
    Object? recipientPaymentMethodId = null,
    Object? paymentAccountId = freezed,
    Object? senderPaymentMethod = freezed,
    Object? recipientPaymentMethod = freezed,
    Object? paymentMethod = freezed,
    Object? transactionId = freezed,
    Object? paymentReference = freezed,
    Object? expiresAt = freezed,
    Object? paymentReceivedAt = freezed,
    Object? processingStartedAt = freezed,
    Object? completedAt = freezed,
    Object? cancelledAt = freezed,
    Object? notes = freezed,
    Object? cancellationReason = freezed,
    Object? failureReason = freezed,
    Object? ipAddress = freezed,
    Object? processedByUserId = freezed,
    Object? canBeCancelled = freezed,
    Object? canBeResumed = freezed,
    Object? statusLabelFr = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      transferId: null == transferId
          ? _value.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as String,
      senderId: null == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as String,
      sendAmount: null == sendAmount
          ? _value.sendAmount
          : sendAmount // ignore: cast_nullable_to_non_nullable
              as double,
      sendCurrency: null == sendCurrency
          ? _value.sendCurrency
          : sendCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      receiveAmount: null == receiveAmount
          ? _value.receiveAmount
          : receiveAmount // ignore: cast_nullable_to_non_nullable
              as double,
      receiveCurrency: null == receiveCurrency
          ? _value.receiveCurrency
          : receiveCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      exchangeRate: null == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as double,
      fees: null == fees
          ? _value.fees
          : fees // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TransferStatus,
      recipientName: null == recipientName
          ? _value.recipientName
          : recipientName // ignore: cast_nullable_to_non_nullable
              as String,
      recipientPhone: null == recipientPhone
          ? _value.recipientPhone
          : recipientPhone // ignore: cast_nullable_to_non_nullable
              as String,
      recipientEmail: freezed == recipientEmail
          ? _value.recipientEmail
          : recipientEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      recipientCountryCode: null == recipientCountryCode
          ? _value.recipientCountryCode
          : recipientCountryCode // ignore: cast_nullable_to_non_nullable
              as String,
      senderPaymentMethodId: null == senderPaymentMethodId
          ? _value.senderPaymentMethodId
          : senderPaymentMethodId // ignore: cast_nullable_to_non_nullable
              as String,
      recipientPaymentMethodId: null == recipientPaymentMethodId
          ? _value.recipientPaymentMethodId
          : recipientPaymentMethodId // ignore: cast_nullable_to_non_nullable
              as String,
      paymentAccountId: freezed == paymentAccountId
          ? _value.paymentAccountId
          : paymentAccountId // ignore: cast_nullable_to_non_nullable
              as String?,
      senderPaymentMethod: freezed == senderPaymentMethod
          ? _value.senderPaymentMethod
          : senderPaymentMethod // ignore: cast_nullable_to_non_nullable
              as PaymentMethod?,
      recipientPaymentMethod: freezed == recipientPaymentMethod
          ? _value.recipientPaymentMethod
          : recipientPaymentMethod // ignore: cast_nullable_to_non_nullable
              as PaymentMethod?,
      paymentMethod: freezed == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as PaymentAccountPublic?,
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentReference: freezed == paymentReference
          ? _value.paymentReference
          : paymentReference // ignore: cast_nullable_to_non_nullable
              as String?,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      paymentReceivedAt: freezed == paymentReceivedAt
          ? _value.paymentReceivedAt
          : paymentReceivedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      processingStartedAt: freezed == processingStartedAt
          ? _value.processingStartedAt
          : processingStartedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      cancelledAt: freezed == cancelledAt
          ? _value.cancelledAt
          : cancelledAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      cancellationReason: freezed == cancellationReason
          ? _value.cancellationReason
          : cancellationReason // ignore: cast_nullable_to_non_nullable
              as String?,
      failureReason: freezed == failureReason
          ? _value.failureReason
          : failureReason // ignore: cast_nullable_to_non_nullable
              as String?,
      ipAddress: freezed == ipAddress
          ? _value.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      processedByUserId: freezed == processedByUserId
          ? _value.processedByUserId
          : processedByUserId // ignore: cast_nullable_to_non_nullable
              as int?,
      canBeCancelled: freezed == canBeCancelled
          ? _value.canBeCancelled
          : canBeCancelled // ignore: cast_nullable_to_non_nullable
              as bool?,
      canBeResumed: freezed == canBeResumed
          ? _value.canBeResumed
          : canBeResumed // ignore: cast_nullable_to_non_nullable
              as bool?,
      statusLabelFr: freezed == statusLabelFr
          ? _value.statusLabelFr
          : statusLabelFr // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PaymentMethodCopyWith<$Res>? get senderPaymentMethod {
    if (_value.senderPaymentMethod == null) {
      return null;
    }

    return $PaymentMethodCopyWith<$Res>(_value.senderPaymentMethod!, (value) {
      return _then(_value.copyWith(senderPaymentMethod: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PaymentMethodCopyWith<$Res>? get recipientPaymentMethod {
    if (_value.recipientPaymentMethod == null) {
      return null;
    }

    return $PaymentMethodCopyWith<$Res>(_value.recipientPaymentMethod!,
        (value) {
      return _then(_value.copyWith(recipientPaymentMethod: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PaymentAccountPublicCopyWith<$Res>? get paymentMethod {
    if (_value.paymentMethod == null) {
      return null;
    }

    return $PaymentAccountPublicCopyWith<$Res>(_value.paymentMethod!, (value) {
      return _then(_value.copyWith(paymentMethod: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TransferImplCopyWith<$Res>
    implements $TransferCopyWith<$Res> {
  factory _$$TransferImplCopyWith(
          _$TransferImpl value, $Res Function(_$TransferImpl) then) =
      __$$TransferImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'transfer_id') String transferId,
      @JsonKey(name: 'sender_id') String senderId,
      @JsonKey(name: 'send_amount') double sendAmount,
      @JsonKey(name: 'send_currency_code') String sendCurrency,
      @JsonKey(name: 'receive_amount') double receiveAmount,
      @JsonKey(name: 'receive_currency_code') String receiveCurrency,
      @JsonKey(name: 'exchange_rate') double exchangeRate,
      double fees,
      @JsonKey(name: 'total_amount') double totalAmount,
      TransferStatus status,
      @JsonKey(name: 'recipient_name') String recipientName,
      @JsonKey(name: 'recipient_phone') String recipientPhone,
      @JsonKey(name: 'recipient_email') String? recipientEmail,
      @JsonKey(name: 'recipient_country_code') String recipientCountryCode,
      @JsonKey(name: 'sender_payment_method_id') String senderPaymentMethodId,
      @JsonKey(name: 'recipient_payment_method_id')
      String recipientPaymentMethodId,
      @JsonKey(name: 'payment_account_id') String? paymentAccountId,
      @JsonKey(name: 'sender_payment_method')
      PaymentMethod? senderPaymentMethod,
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
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});

  @override
  $PaymentMethodCopyWith<$Res>? get senderPaymentMethod;
  @override
  $PaymentMethodCopyWith<$Res>? get recipientPaymentMethod;
  @override
  $PaymentAccountPublicCopyWith<$Res>? get paymentMethod;
}

/// @nodoc
class __$$TransferImplCopyWithImpl<$Res>
    extends _$TransferCopyWithImpl<$Res, _$TransferImpl>
    implements _$$TransferImplCopyWith<$Res> {
  __$$TransferImplCopyWithImpl(
      _$TransferImpl _value, $Res Function(_$TransferImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transferId = null,
    Object? senderId = null,
    Object? sendAmount = null,
    Object? sendCurrency = null,
    Object? receiveAmount = null,
    Object? receiveCurrency = null,
    Object? exchangeRate = null,
    Object? fees = null,
    Object? totalAmount = null,
    Object? status = null,
    Object? recipientName = null,
    Object? recipientPhone = null,
    Object? recipientEmail = freezed,
    Object? recipientCountryCode = null,
    Object? senderPaymentMethodId = null,
    Object? recipientPaymentMethodId = null,
    Object? paymentAccountId = freezed,
    Object? senderPaymentMethod = freezed,
    Object? recipientPaymentMethod = freezed,
    Object? paymentMethod = freezed,
    Object? transactionId = freezed,
    Object? paymentReference = freezed,
    Object? expiresAt = freezed,
    Object? paymentReceivedAt = freezed,
    Object? processingStartedAt = freezed,
    Object? completedAt = freezed,
    Object? cancelledAt = freezed,
    Object? notes = freezed,
    Object? cancellationReason = freezed,
    Object? failureReason = freezed,
    Object? ipAddress = freezed,
    Object? processedByUserId = freezed,
    Object? canBeCancelled = freezed,
    Object? canBeResumed = freezed,
    Object? statusLabelFr = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$TransferImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      transferId: null == transferId
          ? _value.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as String,
      senderId: null == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as String,
      sendAmount: null == sendAmount
          ? _value.sendAmount
          : sendAmount // ignore: cast_nullable_to_non_nullable
              as double,
      sendCurrency: null == sendCurrency
          ? _value.sendCurrency
          : sendCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      receiveAmount: null == receiveAmount
          ? _value.receiveAmount
          : receiveAmount // ignore: cast_nullable_to_non_nullable
              as double,
      receiveCurrency: null == receiveCurrency
          ? _value.receiveCurrency
          : receiveCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      exchangeRate: null == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as double,
      fees: null == fees
          ? _value.fees
          : fees // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TransferStatus,
      recipientName: null == recipientName
          ? _value.recipientName
          : recipientName // ignore: cast_nullable_to_non_nullable
              as String,
      recipientPhone: null == recipientPhone
          ? _value.recipientPhone
          : recipientPhone // ignore: cast_nullable_to_non_nullable
              as String,
      recipientEmail: freezed == recipientEmail
          ? _value.recipientEmail
          : recipientEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      recipientCountryCode: null == recipientCountryCode
          ? _value.recipientCountryCode
          : recipientCountryCode // ignore: cast_nullable_to_non_nullable
              as String,
      senderPaymentMethodId: null == senderPaymentMethodId
          ? _value.senderPaymentMethodId
          : senderPaymentMethodId // ignore: cast_nullable_to_non_nullable
              as String,
      recipientPaymentMethodId: null == recipientPaymentMethodId
          ? _value.recipientPaymentMethodId
          : recipientPaymentMethodId // ignore: cast_nullable_to_non_nullable
              as String,
      paymentAccountId: freezed == paymentAccountId
          ? _value.paymentAccountId
          : paymentAccountId // ignore: cast_nullable_to_non_nullable
              as String?,
      senderPaymentMethod: freezed == senderPaymentMethod
          ? _value.senderPaymentMethod
          : senderPaymentMethod // ignore: cast_nullable_to_non_nullable
              as PaymentMethod?,
      recipientPaymentMethod: freezed == recipientPaymentMethod
          ? _value.recipientPaymentMethod
          : recipientPaymentMethod // ignore: cast_nullable_to_non_nullable
              as PaymentMethod?,
      paymentMethod: freezed == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as PaymentAccountPublic?,
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentReference: freezed == paymentReference
          ? _value.paymentReference
          : paymentReference // ignore: cast_nullable_to_non_nullable
              as String?,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      paymentReceivedAt: freezed == paymentReceivedAt
          ? _value.paymentReceivedAt
          : paymentReceivedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      processingStartedAt: freezed == processingStartedAt
          ? _value.processingStartedAt
          : processingStartedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      cancelledAt: freezed == cancelledAt
          ? _value.cancelledAt
          : cancelledAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      cancellationReason: freezed == cancellationReason
          ? _value.cancellationReason
          : cancellationReason // ignore: cast_nullable_to_non_nullable
              as String?,
      failureReason: freezed == failureReason
          ? _value.failureReason
          : failureReason // ignore: cast_nullable_to_non_nullable
              as String?,
      ipAddress: freezed == ipAddress
          ? _value.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      processedByUserId: freezed == processedByUserId
          ? _value.processedByUserId
          : processedByUserId // ignore: cast_nullable_to_non_nullable
              as int?,
      canBeCancelled: freezed == canBeCancelled
          ? _value.canBeCancelled
          : canBeCancelled // ignore: cast_nullable_to_non_nullable
              as bool?,
      canBeResumed: freezed == canBeResumed
          ? _value.canBeResumed
          : canBeResumed // ignore: cast_nullable_to_non_nullable
              as bool?,
      statusLabelFr: freezed == statusLabelFr
          ? _value.statusLabelFr
          : statusLabelFr // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferImpl extends _Transfer {
  const _$TransferImpl(
      {required this.id,
      @JsonKey(name: 'transfer_id') required this.transferId,
      @JsonKey(name: 'sender_id') required this.senderId,
      @JsonKey(name: 'send_amount') required this.sendAmount,
      @JsonKey(name: 'send_currency_code') required this.sendCurrency,
      @JsonKey(name: 'receive_amount') required this.receiveAmount,
      @JsonKey(name: 'receive_currency_code') required this.receiveCurrency,
      @JsonKey(name: 'exchange_rate') required this.exchangeRate,
      required this.fees,
      @JsonKey(name: 'total_amount') required this.totalAmount,
      required this.status,
      @JsonKey(name: 'recipient_name') required this.recipientName,
      @JsonKey(name: 'recipient_phone') required this.recipientPhone,
      @JsonKey(name: 'recipient_email') this.recipientEmail,
      @JsonKey(name: 'recipient_country_code')
      required this.recipientCountryCode,
      @JsonKey(name: 'sender_payment_method_id')
      required this.senderPaymentMethodId,
      @JsonKey(name: 'recipient_payment_method_id')
      required this.recipientPaymentMethodId,
      @JsonKey(name: 'payment_account_id') this.paymentAccountId,
      @JsonKey(name: 'sender_payment_method') this.senderPaymentMethod,
      @JsonKey(name: 'recipient_payment_method') this.recipientPaymentMethod,
      @JsonKey(name: 'payment_account') this.paymentMethod,
      @JsonKey(name: 'transaction_id') this.transactionId,
      @JsonKey(name: 'payment_reference') this.paymentReference,
      @JsonKey(name: 'expires_at') this.expiresAt,
      @JsonKey(name: 'payment_received_at') this.paymentReceivedAt,
      @JsonKey(name: 'processing_started_at') this.processingStartedAt,
      @JsonKey(name: 'completed_at') this.completedAt,
      @JsonKey(name: 'cancelled_at') this.cancelledAt,
      this.notes,
      @JsonKey(name: 'cancellation_reason') this.cancellationReason,
      @JsonKey(name: 'failure_reason') this.failureReason,
      @JsonKey(name: 'ip_address') this.ipAddress,
      @JsonKey(name: 'processed_by_user_id') this.processedByUserId,
      @JsonKey(name: 'can_be_cancelled') this.canBeCancelled,
      @JsonKey(name: 'can_be_resumed') this.canBeResumed,
      @JsonKey(name: 'status_label_fr') this.statusLabelFr,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt})
      : super._();

  factory _$TransferImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'transfer_id')
  final String transferId;
  @override
  @JsonKey(name: 'sender_id')
  final String senderId;
  @override
  @JsonKey(name: 'send_amount')
  final double sendAmount;
  @override
  @JsonKey(name: 'send_currency_code')
  final String sendCurrency;
  @override
  @JsonKey(name: 'receive_amount')
  final double receiveAmount;
  @override
  @JsonKey(name: 'receive_currency_code')
  final String receiveCurrency;
  @override
  @JsonKey(name: 'exchange_rate')
  final double exchangeRate;
  @override
  final double fees;
  @override
  @JsonKey(name: 'total_amount')
  final double totalAmount;
  @override
  final TransferStatus status;
  @override
  @JsonKey(name: 'recipient_name')
  final String recipientName;
  @override
  @JsonKey(name: 'recipient_phone')
  final String recipientPhone;
  @override
  @JsonKey(name: 'recipient_email')
  final String? recipientEmail;
  @override
  @JsonKey(name: 'recipient_country_code')
  final String recipientCountryCode;
  @override
  @JsonKey(name: 'sender_payment_method_id')
  final String senderPaymentMethodId;
  @override
  @JsonKey(name: 'recipient_payment_method_id')
  final String recipientPaymentMethodId;
  @override
  @JsonKey(name: 'payment_account_id')
  final String? paymentAccountId;
// NOUVEAUX CHAMPS - Relations avec les méthodes de paiement
  @override
  @JsonKey(name: 'sender_payment_method')
  final PaymentMethod? senderPaymentMethod;
  @override
  @JsonKey(name: 'recipient_payment_method')
  final PaymentMethod? recipientPaymentMethod;
  @override
  @JsonKey(name: 'payment_account')
  final PaymentAccountPublic? paymentMethod;
  @override
  @JsonKey(name: 'transaction_id')
  final String? transactionId;
  @override
  @JsonKey(name: 'payment_reference')
  final String? paymentReference;
  @override
  @JsonKey(name: 'expires_at')
  final DateTime? expiresAt;
  @override
  @JsonKey(name: 'payment_received_at')
  final DateTime? paymentReceivedAt;
  @override
  @JsonKey(name: 'processing_started_at')
  final DateTime? processingStartedAt;
  @override
  @JsonKey(name: 'completed_at')
  final DateTime? completedAt;
  @override
  @JsonKey(name: 'cancelled_at')
  final DateTime? cancelledAt;
  @override
  final String? notes;
  @override
  @JsonKey(name: 'cancellation_reason')
  final String? cancellationReason;
  @override
  @JsonKey(name: 'failure_reason')
  final String? failureReason;
  @override
  @JsonKey(name: 'ip_address')
  final String? ipAddress;
  @override
  @JsonKey(name: 'processed_by_user_id')
  final int? processedByUserId;
  @override
  @JsonKey(name: 'can_be_cancelled')
  final bool? canBeCancelled;
  @override
  @JsonKey(name: 'can_be_resumed')
  final bool? canBeResumed;
  @override
  @JsonKey(name: 'status_label_fr')
  final String? statusLabelFr;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @override
  String toString() {
    return 'Transfer(id: $id, transferId: $transferId, senderId: $senderId, sendAmount: $sendAmount, sendCurrency: $sendCurrency, receiveAmount: $receiveAmount, receiveCurrency: $receiveCurrency, exchangeRate: $exchangeRate, fees: $fees, totalAmount: $totalAmount, status: $status, recipientName: $recipientName, recipientPhone: $recipientPhone, recipientEmail: $recipientEmail, recipientCountryCode: $recipientCountryCode, senderPaymentMethodId: $senderPaymentMethodId, recipientPaymentMethodId: $recipientPaymentMethodId, paymentAccountId: $paymentAccountId, senderPaymentMethod: $senderPaymentMethod, recipientPaymentMethod: $recipientPaymentMethod, paymentMethod: $paymentMethod, transactionId: $transactionId, paymentReference: $paymentReference, expiresAt: $expiresAt, paymentReceivedAt: $paymentReceivedAt, processingStartedAt: $processingStartedAt, completedAt: $completedAt, cancelledAt: $cancelledAt, notes: $notes, cancellationReason: $cancellationReason, failureReason: $failureReason, ipAddress: $ipAddress, processedByUserId: $processedByUserId, canBeCancelled: $canBeCancelled, canBeResumed: $canBeResumed, statusLabelFr: $statusLabelFr, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.transferId, transferId) ||
                other.transferId == transferId) &&
            (identical(other.senderId, senderId) ||
                other.senderId == senderId) &&
            (identical(other.sendAmount, sendAmount) ||
                other.sendAmount == sendAmount) &&
            (identical(other.sendCurrency, sendCurrency) ||
                other.sendCurrency == sendCurrency) &&
            (identical(other.receiveAmount, receiveAmount) ||
                other.receiveAmount == receiveAmount) &&
            (identical(other.receiveCurrency, receiveCurrency) ||
                other.receiveCurrency == receiveCurrency) &&
            (identical(other.exchangeRate, exchangeRate) ||
                other.exchangeRate == exchangeRate) &&
            (identical(other.fees, fees) || other.fees == fees) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.recipientName, recipientName) ||
                other.recipientName == recipientName) &&
            (identical(other.recipientPhone, recipientPhone) ||
                other.recipientPhone == recipientPhone) &&
            (identical(other.recipientEmail, recipientEmail) ||
                other.recipientEmail == recipientEmail) &&
            (identical(other.recipientCountryCode, recipientCountryCode) ||
                other.recipientCountryCode == recipientCountryCode) &&
            (identical(other.senderPaymentMethodId, senderPaymentMethodId) ||
                other.senderPaymentMethodId == senderPaymentMethodId) &&
            (identical(
                    other.recipientPaymentMethodId, recipientPaymentMethodId) ||
                other.recipientPaymentMethodId == recipientPaymentMethodId) &&
            (identical(other.paymentAccountId, paymentAccountId) ||
                other.paymentAccountId == paymentAccountId) &&
            (identical(other.senderPaymentMethod, senderPaymentMethod) ||
                other.senderPaymentMethod == senderPaymentMethod) &&
            (identical(other.recipientPaymentMethod, recipientPaymentMethod) ||
                other.recipientPaymentMethod == recipientPaymentMethod) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.paymentReference, paymentReference) ||
                other.paymentReference == paymentReference) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.paymentReceivedAt, paymentReceivedAt) ||
                other.paymentReceivedAt == paymentReceivedAt) &&
            (identical(other.processingStartedAt, processingStartedAt) ||
                other.processingStartedAt == processingStartedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.cancellationReason, cancellationReason) ||
                other.cancellationReason == cancellationReason) &&
            (identical(other.failureReason, failureReason) ||
                other.failureReason == failureReason) &&
            (identical(other.ipAddress, ipAddress) ||
                other.ipAddress == ipAddress) &&
            (identical(other.processedByUserId, processedByUserId) ||
                other.processedByUserId == processedByUserId) &&
            (identical(other.canBeCancelled, canBeCancelled) ||
                other.canBeCancelled == canBeCancelled) &&
            (identical(other.canBeResumed, canBeResumed) ||
                other.canBeResumed == canBeResumed) &&
            (identical(other.statusLabelFr, statusLabelFr) ||
                other.statusLabelFr == statusLabelFr) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        transferId,
        senderId,
        sendAmount,
        sendCurrency,
        receiveAmount,
        receiveCurrency,
        exchangeRate,
        fees,
        totalAmount,
        status,
        recipientName,
        recipientPhone,
        recipientEmail,
        recipientCountryCode,
        senderPaymentMethodId,
        recipientPaymentMethodId,
        paymentAccountId,
        senderPaymentMethod,
        recipientPaymentMethod,
        paymentMethod,
        transactionId,
        paymentReference,
        expiresAt,
        paymentReceivedAt,
        processingStartedAt,
        completedAt,
        cancelledAt,
        notes,
        cancellationReason,
        failureReason,
        ipAddress,
        processedByUserId,
        canBeCancelled,
        canBeResumed,
        statusLabelFr,
        createdAt,
        updatedAt
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferImplCopyWith<_$TransferImpl> get copyWith =>
      __$$TransferImplCopyWithImpl<_$TransferImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferImplToJson(
      this,
    );
  }
}

abstract class _Transfer extends Transfer {
  const factory _Transfer(
      {required final String id,
      @JsonKey(name: 'transfer_id') required final String transferId,
      @JsonKey(name: 'sender_id') required final String senderId,
      @JsonKey(name: 'send_amount') required final double sendAmount,
      @JsonKey(name: 'send_currency_code') required final String sendCurrency,
      @JsonKey(name: 'receive_amount') required final double receiveAmount,
      @JsonKey(name: 'receive_currency_code')
      required final String receiveCurrency,
      @JsonKey(name: 'exchange_rate') required final double exchangeRate,
      required final double fees,
      @JsonKey(name: 'total_amount') required final double totalAmount,
      required final TransferStatus status,
      @JsonKey(name: 'recipient_name') required final String recipientName,
      @JsonKey(name: 'recipient_phone') required final String recipientPhone,
      @JsonKey(name: 'recipient_email') final String? recipientEmail,
      @JsonKey(name: 'recipient_country_code')
      required final String recipientCountryCode,
      @JsonKey(name: 'sender_payment_method_id')
      required final String senderPaymentMethodId,
      @JsonKey(name: 'recipient_payment_method_id')
      required final String recipientPaymentMethodId,
      @JsonKey(name: 'payment_account_id') final String? paymentAccountId,
      @JsonKey(name: 'sender_payment_method')
      final PaymentMethod? senderPaymentMethod,
      @JsonKey(name: 'recipient_payment_method')
      final PaymentMethod? recipientPaymentMethod,
      @JsonKey(name: 'payment_account')
      final PaymentAccountPublic? paymentMethod,
      @JsonKey(name: 'transaction_id') final String? transactionId,
      @JsonKey(name: 'payment_reference') final String? paymentReference,
      @JsonKey(name: 'expires_at') final DateTime? expiresAt,
      @JsonKey(name: 'payment_received_at') final DateTime? paymentReceivedAt,
      @JsonKey(name: 'processing_started_at')
      final DateTime? processingStartedAt,
      @JsonKey(name: 'completed_at') final DateTime? completedAt,
      @JsonKey(name: 'cancelled_at') final DateTime? cancelledAt,
      final String? notes,
      @JsonKey(name: 'cancellation_reason') final String? cancellationReason,
      @JsonKey(name: 'failure_reason') final String? failureReason,
      @JsonKey(name: 'ip_address') final String? ipAddress,
      @JsonKey(name: 'processed_by_user_id') final int? processedByUserId,
      @JsonKey(name: 'can_be_cancelled') final bool? canBeCancelled,
      @JsonKey(name: 'can_be_resumed') final bool? canBeResumed,
      @JsonKey(name: 'status_label_fr') final String? statusLabelFr,
      @JsonKey(name: 'created_at') required final DateTime createdAt,
      @JsonKey(name: 'updated_at')
      required final DateTime updatedAt}) = _$TransferImpl;
  const _Transfer._() : super._();

  factory _Transfer.fromJson(Map<String, dynamic> json) =
      _$TransferImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'transfer_id')
  String get transferId;
  @override
  @JsonKey(name: 'sender_id')
  String get senderId;
  @override
  @JsonKey(name: 'send_amount')
  double get sendAmount;
  @override
  @JsonKey(name: 'send_currency_code')
  String get sendCurrency;
  @override
  @JsonKey(name: 'receive_amount')
  double get receiveAmount;
  @override
  @JsonKey(name: 'receive_currency_code')
  String get receiveCurrency;
  @override
  @JsonKey(name: 'exchange_rate')
  double get exchangeRate;
  @override
  double get fees;
  @override
  @JsonKey(name: 'total_amount')
  double get totalAmount;
  @override
  TransferStatus get status;
  @override
  @JsonKey(name: 'recipient_name')
  String get recipientName;
  @override
  @JsonKey(name: 'recipient_phone')
  String get recipientPhone;
  @override
  @JsonKey(name: 'recipient_email')
  String? get recipientEmail;
  @override
  @JsonKey(name: 'recipient_country_code')
  String get recipientCountryCode;
  @override
  @JsonKey(name: 'sender_payment_method_id')
  String get senderPaymentMethodId;
  @override
  @JsonKey(name: 'recipient_payment_method_id')
  String get recipientPaymentMethodId;
  @override
  @JsonKey(name: 'payment_account_id')
  String? get paymentAccountId;
  @override // NOUVEAUX CHAMPS - Relations avec les méthodes de paiement
  @JsonKey(name: 'sender_payment_method')
  PaymentMethod? get senderPaymentMethod;
  @override
  @JsonKey(name: 'recipient_payment_method')
  PaymentMethod? get recipientPaymentMethod;
  @override
  @JsonKey(name: 'payment_account')
  PaymentAccountPublic? get paymentMethod;
  @override
  @JsonKey(name: 'transaction_id')
  String? get transactionId;
  @override
  @JsonKey(name: 'payment_reference')
  String? get paymentReference;
  @override
  @JsonKey(name: 'expires_at')
  DateTime? get expiresAt;
  @override
  @JsonKey(name: 'payment_received_at')
  DateTime? get paymentReceivedAt;
  @override
  @JsonKey(name: 'processing_started_at')
  DateTime? get processingStartedAt;
  @override
  @JsonKey(name: 'completed_at')
  DateTime? get completedAt;
  @override
  @JsonKey(name: 'cancelled_at')
  DateTime? get cancelledAt;
  @override
  String? get notes;
  @override
  @JsonKey(name: 'cancellation_reason')
  String? get cancellationReason;
  @override
  @JsonKey(name: 'failure_reason')
  String? get failureReason;
  @override
  @JsonKey(name: 'ip_address')
  String? get ipAddress;
  @override
  @JsonKey(name: 'processed_by_user_id')
  int? get processedByUserId;
  @override
  @JsonKey(name: 'can_be_cancelled')
  bool? get canBeCancelled;
  @override
  @JsonKey(name: 'can_be_resumed')
  bool? get canBeResumed;
  @override
  @JsonKey(name: 'status_label_fr')
  String? get statusLabelFr;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$TransferImplCopyWith<_$TransferImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransferQuoteRequest _$TransferQuoteRequestFromJson(Map<String, dynamic> json) {
  return _TransferQuoteRequest.fromJson(json);
}

/// @nodoc
mixin _$TransferQuoteRequest {
  @JsonKey(name: 'send_amount')
  double get sendAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'send_currency')
  String get sendCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'receive_currency')
  String get receiveCurrency => throw _privateConstructorUsedError;
  String? get recipientPaymentMethodId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransferQuoteRequestCopyWith<TransferQuoteRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferQuoteRequestCopyWith<$Res> {
  factory $TransferQuoteRequestCopyWith(TransferQuoteRequest value,
          $Res Function(TransferQuoteRequest) then) =
      _$TransferQuoteRequestCopyWithImpl<$Res, TransferQuoteRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'send_amount') double sendAmount,
      @JsonKey(name: 'send_currency') String sendCurrency,
      @JsonKey(name: 'receive_currency') String receiveCurrency,
      String? recipientPaymentMethodId});
}

/// @nodoc
class _$TransferQuoteRequestCopyWithImpl<$Res,
        $Val extends TransferQuoteRequest>
    implements $TransferQuoteRequestCopyWith<$Res> {
  _$TransferQuoteRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sendAmount = null,
    Object? sendCurrency = null,
    Object? receiveCurrency = null,
    Object? recipientPaymentMethodId = freezed,
  }) {
    return _then(_value.copyWith(
      sendAmount: null == sendAmount
          ? _value.sendAmount
          : sendAmount // ignore: cast_nullable_to_non_nullable
              as double,
      sendCurrency: null == sendCurrency
          ? _value.sendCurrency
          : sendCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      receiveCurrency: null == receiveCurrency
          ? _value.receiveCurrency
          : receiveCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      recipientPaymentMethodId: freezed == recipientPaymentMethodId
          ? _value.recipientPaymentMethodId
          : recipientPaymentMethodId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransferQuoteRequestImplCopyWith<$Res>
    implements $TransferQuoteRequestCopyWith<$Res> {
  factory _$$TransferQuoteRequestImplCopyWith(_$TransferQuoteRequestImpl value,
          $Res Function(_$TransferQuoteRequestImpl) then) =
      __$$TransferQuoteRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'send_amount') double sendAmount,
      @JsonKey(name: 'send_currency') String sendCurrency,
      @JsonKey(name: 'receive_currency') String receiveCurrency,
      String? recipientPaymentMethodId});
}

/// @nodoc
class __$$TransferQuoteRequestImplCopyWithImpl<$Res>
    extends _$TransferQuoteRequestCopyWithImpl<$Res, _$TransferQuoteRequestImpl>
    implements _$$TransferQuoteRequestImplCopyWith<$Res> {
  __$$TransferQuoteRequestImplCopyWithImpl(_$TransferQuoteRequestImpl _value,
      $Res Function(_$TransferQuoteRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sendAmount = null,
    Object? sendCurrency = null,
    Object? receiveCurrency = null,
    Object? recipientPaymentMethodId = freezed,
  }) {
    return _then(_$TransferQuoteRequestImpl(
      sendAmount: null == sendAmount
          ? _value.sendAmount
          : sendAmount // ignore: cast_nullable_to_non_nullable
              as double,
      sendCurrency: null == sendCurrency
          ? _value.sendCurrency
          : sendCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      receiveCurrency: null == receiveCurrency
          ? _value.receiveCurrency
          : receiveCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      recipientPaymentMethodId: freezed == recipientPaymentMethodId
          ? _value.recipientPaymentMethodId
          : recipientPaymentMethodId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferQuoteRequestImpl implements _TransferQuoteRequest {
  const _$TransferQuoteRequestImpl(
      {@JsonKey(name: 'send_amount') required this.sendAmount,
      @JsonKey(name: 'send_currency') required this.sendCurrency,
      @JsonKey(name: 'receive_currency') required this.receiveCurrency,
      this.recipientPaymentMethodId});

  factory _$TransferQuoteRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferQuoteRequestImplFromJson(json);

  @override
  @JsonKey(name: 'send_amount')
  final double sendAmount;
  @override
  @JsonKey(name: 'send_currency')
  final String sendCurrency;
  @override
  @JsonKey(name: 'receive_currency')
  final String receiveCurrency;
  @override
  final String? recipientPaymentMethodId;

  @override
  String toString() {
    return 'TransferQuoteRequest(sendAmount: $sendAmount, sendCurrency: $sendCurrency, receiveCurrency: $receiveCurrency, recipientPaymentMethodId: $recipientPaymentMethodId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferQuoteRequestImpl &&
            (identical(other.sendAmount, sendAmount) ||
                other.sendAmount == sendAmount) &&
            (identical(other.sendCurrency, sendCurrency) ||
                other.sendCurrency == sendCurrency) &&
            (identical(other.receiveCurrency, receiveCurrency) ||
                other.receiveCurrency == receiveCurrency) &&
            (identical(
                    other.recipientPaymentMethodId, recipientPaymentMethodId) ||
                other.recipientPaymentMethodId == recipientPaymentMethodId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, sendAmount, sendCurrency,
      receiveCurrency, recipientPaymentMethodId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferQuoteRequestImplCopyWith<_$TransferQuoteRequestImpl>
      get copyWith =>
          __$$TransferQuoteRequestImplCopyWithImpl<_$TransferQuoteRequestImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferQuoteRequestImplToJson(
      this,
    );
  }
}

abstract class _TransferQuoteRequest implements TransferQuoteRequest {
  const factory _TransferQuoteRequest(
      {@JsonKey(name: 'send_amount') required final double sendAmount,
      @JsonKey(name: 'send_currency') required final String sendCurrency,
      @JsonKey(name: 'receive_currency') required final String receiveCurrency,
      final String? recipientPaymentMethodId}) = _$TransferQuoteRequestImpl;

  factory _TransferQuoteRequest.fromJson(Map<String, dynamic> json) =
      _$TransferQuoteRequestImpl.fromJson;

  @override
  @JsonKey(name: 'send_amount')
  double get sendAmount;
  @override
  @JsonKey(name: 'send_currency')
  String get sendCurrency;
  @override
  @JsonKey(name: 'receive_currency')
  String get receiveCurrency;
  @override
  String? get recipientPaymentMethodId;
  @override
  @JsonKey(ignore: true)
  _$$TransferQuoteRequestImplCopyWith<_$TransferQuoteRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TransferQuoteResponse _$TransferQuoteResponseFromJson(
    Map<String, dynamic> json) {
  return _TransferQuoteResponse.fromJson(json);
}

/// @nodoc
mixin _$TransferQuoteResponse {
  @JsonKey(name: 'send_amount')
  double get sendAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'send_currency')
  String get sendCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'receive_amount')
  double get receiveAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'receive_currency')
  String get receiveCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'exchange_rate')
  double get exchangeRate => throw _privateConstructorUsedError;
  double get fees => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_amount')
  double get totalAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'estimated_delivery_minutes')
  int? get estimatedDeliveryMinutes => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_at')
  DateTime get expiresAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransferQuoteResponseCopyWith<TransferQuoteResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferQuoteResponseCopyWith<$Res> {
  factory $TransferQuoteResponseCopyWith(TransferQuoteResponse value,
          $Res Function(TransferQuoteResponse) then) =
      _$TransferQuoteResponseCopyWithImpl<$Res, TransferQuoteResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'send_amount') double sendAmount,
      @JsonKey(name: 'send_currency') String sendCurrency,
      @JsonKey(name: 'receive_amount') double receiveAmount,
      @JsonKey(name: 'receive_currency') String receiveCurrency,
      @JsonKey(name: 'exchange_rate') double exchangeRate,
      double fees,
      @JsonKey(name: 'total_amount') double totalAmount,
      @JsonKey(name: 'estimated_delivery_minutes')
      int? estimatedDeliveryMinutes,
      @JsonKey(name: 'expires_at') DateTime expiresAt});
}

/// @nodoc
class _$TransferQuoteResponseCopyWithImpl<$Res,
        $Val extends TransferQuoteResponse>
    implements $TransferQuoteResponseCopyWith<$Res> {
  _$TransferQuoteResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sendAmount = null,
    Object? sendCurrency = null,
    Object? receiveAmount = null,
    Object? receiveCurrency = null,
    Object? exchangeRate = null,
    Object? fees = null,
    Object? totalAmount = null,
    Object? estimatedDeliveryMinutes = freezed,
    Object? expiresAt = null,
  }) {
    return _then(_value.copyWith(
      sendAmount: null == sendAmount
          ? _value.sendAmount
          : sendAmount // ignore: cast_nullable_to_non_nullable
              as double,
      sendCurrency: null == sendCurrency
          ? _value.sendCurrency
          : sendCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      receiveAmount: null == receiveAmount
          ? _value.receiveAmount
          : receiveAmount // ignore: cast_nullable_to_non_nullable
              as double,
      receiveCurrency: null == receiveCurrency
          ? _value.receiveCurrency
          : receiveCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      exchangeRate: null == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as double,
      fees: null == fees
          ? _value.fees
          : fees // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      estimatedDeliveryMinutes: freezed == estimatedDeliveryMinutes
          ? _value.estimatedDeliveryMinutes
          : estimatedDeliveryMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransferQuoteResponseImplCopyWith<$Res>
    implements $TransferQuoteResponseCopyWith<$Res> {
  factory _$$TransferQuoteResponseImplCopyWith(
          _$TransferQuoteResponseImpl value,
          $Res Function(_$TransferQuoteResponseImpl) then) =
      __$$TransferQuoteResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'send_amount') double sendAmount,
      @JsonKey(name: 'send_currency') String sendCurrency,
      @JsonKey(name: 'receive_amount') double receiveAmount,
      @JsonKey(name: 'receive_currency') String receiveCurrency,
      @JsonKey(name: 'exchange_rate') double exchangeRate,
      double fees,
      @JsonKey(name: 'total_amount') double totalAmount,
      @JsonKey(name: 'estimated_delivery_minutes')
      int? estimatedDeliveryMinutes,
      @JsonKey(name: 'expires_at') DateTime expiresAt});
}

/// @nodoc
class __$$TransferQuoteResponseImplCopyWithImpl<$Res>
    extends _$TransferQuoteResponseCopyWithImpl<$Res,
        _$TransferQuoteResponseImpl>
    implements _$$TransferQuoteResponseImplCopyWith<$Res> {
  __$$TransferQuoteResponseImplCopyWithImpl(_$TransferQuoteResponseImpl _value,
      $Res Function(_$TransferQuoteResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sendAmount = null,
    Object? sendCurrency = null,
    Object? receiveAmount = null,
    Object? receiveCurrency = null,
    Object? exchangeRate = null,
    Object? fees = null,
    Object? totalAmount = null,
    Object? estimatedDeliveryMinutes = freezed,
    Object? expiresAt = null,
  }) {
    return _then(_$TransferQuoteResponseImpl(
      sendAmount: null == sendAmount
          ? _value.sendAmount
          : sendAmount // ignore: cast_nullable_to_non_nullable
              as double,
      sendCurrency: null == sendCurrency
          ? _value.sendCurrency
          : sendCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      receiveAmount: null == receiveAmount
          ? _value.receiveAmount
          : receiveAmount // ignore: cast_nullable_to_non_nullable
              as double,
      receiveCurrency: null == receiveCurrency
          ? _value.receiveCurrency
          : receiveCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      exchangeRate: null == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as double,
      fees: null == fees
          ? _value.fees
          : fees // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      estimatedDeliveryMinutes: freezed == estimatedDeliveryMinutes
          ? _value.estimatedDeliveryMinutes
          : estimatedDeliveryMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferQuoteResponseImpl extends _TransferQuoteResponse {
  const _$TransferQuoteResponseImpl(
      {@JsonKey(name: 'send_amount') required this.sendAmount,
      @JsonKey(name: 'send_currency') required this.sendCurrency,
      @JsonKey(name: 'receive_amount') required this.receiveAmount,
      @JsonKey(name: 'receive_currency') required this.receiveCurrency,
      @JsonKey(name: 'exchange_rate') required this.exchangeRate,
      required this.fees,
      @JsonKey(name: 'total_amount') required this.totalAmount,
      @JsonKey(name: 'estimated_delivery_minutes')
      this.estimatedDeliveryMinutes,
      @JsonKey(name: 'expires_at') required this.expiresAt})
      : super._();

  factory _$TransferQuoteResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferQuoteResponseImplFromJson(json);

  @override
  @JsonKey(name: 'send_amount')
  final double sendAmount;
  @override
  @JsonKey(name: 'send_currency')
  final String sendCurrency;
  @override
  @JsonKey(name: 'receive_amount')
  final double receiveAmount;
  @override
  @JsonKey(name: 'receive_currency')
  final String receiveCurrency;
  @override
  @JsonKey(name: 'exchange_rate')
  final double exchangeRate;
  @override
  final double fees;
  @override
  @JsonKey(name: 'total_amount')
  final double totalAmount;
  @override
  @JsonKey(name: 'estimated_delivery_minutes')
  final int? estimatedDeliveryMinutes;
  @override
  @JsonKey(name: 'expires_at')
  final DateTime expiresAt;

  @override
  String toString() {
    return 'TransferQuoteResponse(sendAmount: $sendAmount, sendCurrency: $sendCurrency, receiveAmount: $receiveAmount, receiveCurrency: $receiveCurrency, exchangeRate: $exchangeRate, fees: $fees, totalAmount: $totalAmount, estimatedDeliveryMinutes: $estimatedDeliveryMinutes, expiresAt: $expiresAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferQuoteResponseImpl &&
            (identical(other.sendAmount, sendAmount) ||
                other.sendAmount == sendAmount) &&
            (identical(other.sendCurrency, sendCurrency) ||
                other.sendCurrency == sendCurrency) &&
            (identical(other.receiveAmount, receiveAmount) ||
                other.receiveAmount == receiveAmount) &&
            (identical(other.receiveCurrency, receiveCurrency) ||
                other.receiveCurrency == receiveCurrency) &&
            (identical(other.exchangeRate, exchangeRate) ||
                other.exchangeRate == exchangeRate) &&
            (identical(other.fees, fees) || other.fees == fees) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(
                    other.estimatedDeliveryMinutes, estimatedDeliveryMinutes) ||
                other.estimatedDeliveryMinutes == estimatedDeliveryMinutes) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      sendAmount,
      sendCurrency,
      receiveAmount,
      receiveCurrency,
      exchangeRate,
      fees,
      totalAmount,
      estimatedDeliveryMinutes,
      expiresAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferQuoteResponseImplCopyWith<_$TransferQuoteResponseImpl>
      get copyWith => __$$TransferQuoteResponseImplCopyWithImpl<
          _$TransferQuoteResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferQuoteResponseImplToJson(
      this,
    );
  }
}

abstract class _TransferQuoteResponse extends TransferQuoteResponse {
  const factory _TransferQuoteResponse(
      {@JsonKey(name: 'send_amount') required final double sendAmount,
      @JsonKey(name: 'send_currency') required final String sendCurrency,
      @JsonKey(name: 'receive_amount') required final double receiveAmount,
      @JsonKey(name: 'receive_currency') required final String receiveCurrency,
      @JsonKey(name: 'exchange_rate') required final double exchangeRate,
      required final double fees,
      @JsonKey(name: 'total_amount') required final double totalAmount,
      @JsonKey(name: 'estimated_delivery_minutes')
      final int? estimatedDeliveryMinutes,
      @JsonKey(name: 'expires_at')
      required final DateTime expiresAt}) = _$TransferQuoteResponseImpl;
  const _TransferQuoteResponse._() : super._();

  factory _TransferQuoteResponse.fromJson(Map<String, dynamic> json) =
      _$TransferQuoteResponseImpl.fromJson;

  @override
  @JsonKey(name: 'send_amount')
  double get sendAmount;
  @override
  @JsonKey(name: 'send_currency')
  String get sendCurrency;
  @override
  @JsonKey(name: 'receive_amount')
  double get receiveAmount;
  @override
  @JsonKey(name: 'receive_currency')
  String get receiveCurrency;
  @override
  @JsonKey(name: 'exchange_rate')
  double get exchangeRate;
  @override
  double get fees;
  @override
  @JsonKey(name: 'total_amount')
  double get totalAmount;
  @override
  @JsonKey(name: 'estimated_delivery_minutes')
  int? get estimatedDeliveryMinutes;
  @override
  @JsonKey(name: 'expires_at')
  DateTime get expiresAt;
  @override
  @JsonKey(ignore: true)
  _$$TransferQuoteResponseImplCopyWith<_$TransferQuoteResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TransferCreateRequest _$TransferCreateRequestFromJson(
    Map<String, dynamic> json) {
  return _TransferCreateRequest.fromJson(json);
}

/// @nodoc
mixin _$TransferCreateRequest {
  @JsonKey(name: 'send_amount')
  double get sendAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'send_currency_code')
  String get sendCurrencyCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'receive_amount')
  double get receiveAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'receive_currency_code')
  String get receiveCurrencyCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'exchange_rate')
  double get exchangeRate => throw _privateConstructorUsedError;
  double get fees => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_name')
  String get recipientName => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_phone')
  String get recipientPhone => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_country_code')
  String get recipientCountryCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_email')
  String? get recipientEmail => throw _privateConstructorUsedError;
  @JsonKey(name: 'sender_payment_method_id')
  String get senderPaymentMethodId => throw _privateConstructorUsedError;
  @JsonKey(name: 'recipient_payment_method_id')
  String get recipientPaymentMethodId => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransferCreateRequestCopyWith<TransferCreateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferCreateRequestCopyWith<$Res> {
  factory $TransferCreateRequestCopyWith(TransferCreateRequest value,
          $Res Function(TransferCreateRequest) then) =
      _$TransferCreateRequestCopyWithImpl<$Res, TransferCreateRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'send_amount') double sendAmount,
      @JsonKey(name: 'send_currency_code') String sendCurrencyCode,
      @JsonKey(name: 'receive_amount') double receiveAmount,
      @JsonKey(name: 'receive_currency_code') String receiveCurrencyCode,
      @JsonKey(name: 'exchange_rate') double exchangeRate,
      double fees,
      @JsonKey(name: 'recipient_name') String recipientName,
      @JsonKey(name: 'recipient_phone') String recipientPhone,
      @JsonKey(name: 'recipient_country_code') String recipientCountryCode,
      @JsonKey(name: 'recipient_email') String? recipientEmail,
      @JsonKey(name: 'sender_payment_method_id') String senderPaymentMethodId,
      @JsonKey(name: 'recipient_payment_method_id')
      String recipientPaymentMethodId,
      String? notes});
}

/// @nodoc
class _$TransferCreateRequestCopyWithImpl<$Res,
        $Val extends TransferCreateRequest>
    implements $TransferCreateRequestCopyWith<$Res> {
  _$TransferCreateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sendAmount = null,
    Object? sendCurrencyCode = null,
    Object? receiveAmount = null,
    Object? receiveCurrencyCode = null,
    Object? exchangeRate = null,
    Object? fees = null,
    Object? recipientName = null,
    Object? recipientPhone = null,
    Object? recipientCountryCode = null,
    Object? recipientEmail = freezed,
    Object? senderPaymentMethodId = null,
    Object? recipientPaymentMethodId = null,
    Object? notes = freezed,
  }) {
    return _then(_value.copyWith(
      sendAmount: null == sendAmount
          ? _value.sendAmount
          : sendAmount // ignore: cast_nullable_to_non_nullable
              as double,
      sendCurrencyCode: null == sendCurrencyCode
          ? _value.sendCurrencyCode
          : sendCurrencyCode // ignore: cast_nullable_to_non_nullable
              as String,
      receiveAmount: null == receiveAmount
          ? _value.receiveAmount
          : receiveAmount // ignore: cast_nullable_to_non_nullable
              as double,
      receiveCurrencyCode: null == receiveCurrencyCode
          ? _value.receiveCurrencyCode
          : receiveCurrencyCode // ignore: cast_nullable_to_non_nullable
              as String,
      exchangeRate: null == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as double,
      fees: null == fees
          ? _value.fees
          : fees // ignore: cast_nullable_to_non_nullable
              as double,
      recipientName: null == recipientName
          ? _value.recipientName
          : recipientName // ignore: cast_nullable_to_non_nullable
              as String,
      recipientPhone: null == recipientPhone
          ? _value.recipientPhone
          : recipientPhone // ignore: cast_nullable_to_non_nullable
              as String,
      recipientCountryCode: null == recipientCountryCode
          ? _value.recipientCountryCode
          : recipientCountryCode // ignore: cast_nullable_to_non_nullable
              as String,
      recipientEmail: freezed == recipientEmail
          ? _value.recipientEmail
          : recipientEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      senderPaymentMethodId: null == senderPaymentMethodId
          ? _value.senderPaymentMethodId
          : senderPaymentMethodId // ignore: cast_nullable_to_non_nullable
              as String,
      recipientPaymentMethodId: null == recipientPaymentMethodId
          ? _value.recipientPaymentMethodId
          : recipientPaymentMethodId // ignore: cast_nullable_to_non_nullable
              as String,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransferCreateRequestImplCopyWith<$Res>
    implements $TransferCreateRequestCopyWith<$Res> {
  factory _$$TransferCreateRequestImplCopyWith(
          _$TransferCreateRequestImpl value,
          $Res Function(_$TransferCreateRequestImpl) then) =
      __$$TransferCreateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'send_amount') double sendAmount,
      @JsonKey(name: 'send_currency_code') String sendCurrencyCode,
      @JsonKey(name: 'receive_amount') double receiveAmount,
      @JsonKey(name: 'receive_currency_code') String receiveCurrencyCode,
      @JsonKey(name: 'exchange_rate') double exchangeRate,
      double fees,
      @JsonKey(name: 'recipient_name') String recipientName,
      @JsonKey(name: 'recipient_phone') String recipientPhone,
      @JsonKey(name: 'recipient_country_code') String recipientCountryCode,
      @JsonKey(name: 'recipient_email') String? recipientEmail,
      @JsonKey(name: 'sender_payment_method_id') String senderPaymentMethodId,
      @JsonKey(name: 'recipient_payment_method_id')
      String recipientPaymentMethodId,
      String? notes});
}

/// @nodoc
class __$$TransferCreateRequestImplCopyWithImpl<$Res>
    extends _$TransferCreateRequestCopyWithImpl<$Res,
        _$TransferCreateRequestImpl>
    implements _$$TransferCreateRequestImplCopyWith<$Res> {
  __$$TransferCreateRequestImplCopyWithImpl(_$TransferCreateRequestImpl _value,
      $Res Function(_$TransferCreateRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sendAmount = null,
    Object? sendCurrencyCode = null,
    Object? receiveAmount = null,
    Object? receiveCurrencyCode = null,
    Object? exchangeRate = null,
    Object? fees = null,
    Object? recipientName = null,
    Object? recipientPhone = null,
    Object? recipientCountryCode = null,
    Object? recipientEmail = freezed,
    Object? senderPaymentMethodId = null,
    Object? recipientPaymentMethodId = null,
    Object? notes = freezed,
  }) {
    return _then(_$TransferCreateRequestImpl(
      sendAmount: null == sendAmount
          ? _value.sendAmount
          : sendAmount // ignore: cast_nullable_to_non_nullable
              as double,
      sendCurrencyCode: null == sendCurrencyCode
          ? _value.sendCurrencyCode
          : sendCurrencyCode // ignore: cast_nullable_to_non_nullable
              as String,
      receiveAmount: null == receiveAmount
          ? _value.receiveAmount
          : receiveAmount // ignore: cast_nullable_to_non_nullable
              as double,
      receiveCurrencyCode: null == receiveCurrencyCode
          ? _value.receiveCurrencyCode
          : receiveCurrencyCode // ignore: cast_nullable_to_non_nullable
              as String,
      exchangeRate: null == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as double,
      fees: null == fees
          ? _value.fees
          : fees // ignore: cast_nullable_to_non_nullable
              as double,
      recipientName: null == recipientName
          ? _value.recipientName
          : recipientName // ignore: cast_nullable_to_non_nullable
              as String,
      recipientPhone: null == recipientPhone
          ? _value.recipientPhone
          : recipientPhone // ignore: cast_nullable_to_non_nullable
              as String,
      recipientCountryCode: null == recipientCountryCode
          ? _value.recipientCountryCode
          : recipientCountryCode // ignore: cast_nullable_to_non_nullable
              as String,
      recipientEmail: freezed == recipientEmail
          ? _value.recipientEmail
          : recipientEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      senderPaymentMethodId: null == senderPaymentMethodId
          ? _value.senderPaymentMethodId
          : senderPaymentMethodId // ignore: cast_nullable_to_non_nullable
              as String,
      recipientPaymentMethodId: null == recipientPaymentMethodId
          ? _value.recipientPaymentMethodId
          : recipientPaymentMethodId // ignore: cast_nullable_to_non_nullable
              as String,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferCreateRequestImpl implements _TransferCreateRequest {
  const _$TransferCreateRequestImpl(
      {@JsonKey(name: 'send_amount') required this.sendAmount,
      @JsonKey(name: 'send_currency_code') required this.sendCurrencyCode,
      @JsonKey(name: 'receive_amount') required this.receiveAmount,
      @JsonKey(name: 'receive_currency_code') required this.receiveCurrencyCode,
      @JsonKey(name: 'exchange_rate') required this.exchangeRate,
      required this.fees,
      @JsonKey(name: 'recipient_name') required this.recipientName,
      @JsonKey(name: 'recipient_phone') required this.recipientPhone,
      @JsonKey(name: 'recipient_country_code')
      required this.recipientCountryCode,
      @JsonKey(name: 'recipient_email') this.recipientEmail,
      @JsonKey(name: 'sender_payment_method_id')
      required this.senderPaymentMethodId,
      @JsonKey(name: 'recipient_payment_method_id')
      required this.recipientPaymentMethodId,
      this.notes});

  factory _$TransferCreateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferCreateRequestImplFromJson(json);

  @override
  @JsonKey(name: 'send_amount')
  final double sendAmount;
  @override
  @JsonKey(name: 'send_currency_code')
  final String sendCurrencyCode;
  @override
  @JsonKey(name: 'receive_amount')
  final double receiveAmount;
  @override
  @JsonKey(name: 'receive_currency_code')
  final String receiveCurrencyCode;
  @override
  @JsonKey(name: 'exchange_rate')
  final double exchangeRate;
  @override
  final double fees;
  @override
  @JsonKey(name: 'recipient_name')
  final String recipientName;
  @override
  @JsonKey(name: 'recipient_phone')
  final String recipientPhone;
  @override
  @JsonKey(name: 'recipient_country_code')
  final String recipientCountryCode;
  @override
  @JsonKey(name: 'recipient_email')
  final String? recipientEmail;
  @override
  @JsonKey(name: 'sender_payment_method_id')
  final String senderPaymentMethodId;
  @override
  @JsonKey(name: 'recipient_payment_method_id')
  final String recipientPaymentMethodId;
  @override
  final String? notes;

  @override
  String toString() {
    return 'TransferCreateRequest(sendAmount: $sendAmount, sendCurrencyCode: $sendCurrencyCode, receiveAmount: $receiveAmount, receiveCurrencyCode: $receiveCurrencyCode, exchangeRate: $exchangeRate, fees: $fees, recipientName: $recipientName, recipientPhone: $recipientPhone, recipientCountryCode: $recipientCountryCode, recipientEmail: $recipientEmail, senderPaymentMethodId: $senderPaymentMethodId, recipientPaymentMethodId: $recipientPaymentMethodId, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferCreateRequestImpl &&
            (identical(other.sendAmount, sendAmount) ||
                other.sendAmount == sendAmount) &&
            (identical(other.sendCurrencyCode, sendCurrencyCode) ||
                other.sendCurrencyCode == sendCurrencyCode) &&
            (identical(other.receiveAmount, receiveAmount) ||
                other.receiveAmount == receiveAmount) &&
            (identical(other.receiveCurrencyCode, receiveCurrencyCode) ||
                other.receiveCurrencyCode == receiveCurrencyCode) &&
            (identical(other.exchangeRate, exchangeRate) ||
                other.exchangeRate == exchangeRate) &&
            (identical(other.fees, fees) || other.fees == fees) &&
            (identical(other.recipientName, recipientName) ||
                other.recipientName == recipientName) &&
            (identical(other.recipientPhone, recipientPhone) ||
                other.recipientPhone == recipientPhone) &&
            (identical(other.recipientCountryCode, recipientCountryCode) ||
                other.recipientCountryCode == recipientCountryCode) &&
            (identical(other.recipientEmail, recipientEmail) ||
                other.recipientEmail == recipientEmail) &&
            (identical(other.senderPaymentMethodId, senderPaymentMethodId) ||
                other.senderPaymentMethodId == senderPaymentMethodId) &&
            (identical(
                    other.recipientPaymentMethodId, recipientPaymentMethodId) ||
                other.recipientPaymentMethodId == recipientPaymentMethodId) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      sendAmount,
      sendCurrencyCode,
      receiveAmount,
      receiveCurrencyCode,
      exchangeRate,
      fees,
      recipientName,
      recipientPhone,
      recipientCountryCode,
      recipientEmail,
      senderPaymentMethodId,
      recipientPaymentMethodId,
      notes);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferCreateRequestImplCopyWith<_$TransferCreateRequestImpl>
      get copyWith => __$$TransferCreateRequestImplCopyWithImpl<
          _$TransferCreateRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferCreateRequestImplToJson(
      this,
    );
  }
}

abstract class _TransferCreateRequest implements TransferCreateRequest {
  const factory _TransferCreateRequest(
      {@JsonKey(name: 'send_amount') required final double sendAmount,
      @JsonKey(name: 'send_currency_code')
      required final String sendCurrencyCode,
      @JsonKey(name: 'receive_amount') required final double receiveAmount,
      @JsonKey(name: 'receive_currency_code')
      required final String receiveCurrencyCode,
      @JsonKey(name: 'exchange_rate') required final double exchangeRate,
      required final double fees,
      @JsonKey(name: 'recipient_name') required final String recipientName,
      @JsonKey(name: 'recipient_phone') required final String recipientPhone,
      @JsonKey(name: 'recipient_country_code')
      required final String recipientCountryCode,
      @JsonKey(name: 'recipient_email') final String? recipientEmail,
      @JsonKey(name: 'sender_payment_method_id')
      required final String senderPaymentMethodId,
      @JsonKey(name: 'recipient_payment_method_id')
      required final String recipientPaymentMethodId,
      final String? notes}) = _$TransferCreateRequestImpl;

  factory _TransferCreateRequest.fromJson(Map<String, dynamic> json) =
      _$TransferCreateRequestImpl.fromJson;

  @override
  @JsonKey(name: 'send_amount')
  double get sendAmount;
  @override
  @JsonKey(name: 'send_currency_code')
  String get sendCurrencyCode;
  @override
  @JsonKey(name: 'receive_amount')
  double get receiveAmount;
  @override
  @JsonKey(name: 'receive_currency_code')
  String get receiveCurrencyCode;
  @override
  @JsonKey(name: 'exchange_rate')
  double get exchangeRate;
  @override
  double get fees;
  @override
  @JsonKey(name: 'recipient_name')
  String get recipientName;
  @override
  @JsonKey(name: 'recipient_phone')
  String get recipientPhone;
  @override
  @JsonKey(name: 'recipient_country_code')
  String get recipientCountryCode;
  @override
  @JsonKey(name: 'recipient_email')
  String? get recipientEmail;
  @override
  @JsonKey(name: 'sender_payment_method_id')
  String get senderPaymentMethodId;
  @override
  @JsonKey(name: 'recipient_payment_method_id')
  String get recipientPaymentMethodId;
  @override
  String? get notes;
  @override
  @JsonKey(ignore: true)
  _$$TransferCreateRequestImplCopyWith<_$TransferCreateRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TransferStats _$TransferStatsFromJson(Map<String, dynamic> json) {
  return _TransferStats.fromJson(json);
}

/// @nodoc
mixin _$TransferStats {
  @JsonKey(name: 'total_count')
  int get totalCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'completed_count')
  int get completedCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'pending_count')
  int get pendingCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'failed_count')
  int get failedCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'cancelled_count')
  int get cancelledCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_volume')
  double get totalVolume => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_fees')
  double get totalFees => throw _privateConstructorUsedError;
  @JsonKey(name: 'average_amount')
  double get averageAmount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransferStatsCopyWith<TransferStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferStatsCopyWith<$Res> {
  factory $TransferStatsCopyWith(
          TransferStats value, $Res Function(TransferStats) then) =
      _$TransferStatsCopyWithImpl<$Res, TransferStats>;
  @useResult
  $Res call(
      {@JsonKey(name: 'total_count') int totalCount,
      @JsonKey(name: 'completed_count') int completedCount,
      @JsonKey(name: 'pending_count') int pendingCount,
      @JsonKey(name: 'failed_count') int failedCount,
      @JsonKey(name: 'cancelled_count') int cancelledCount,
      @JsonKey(name: 'total_volume') double totalVolume,
      @JsonKey(name: 'total_fees') double totalFees,
      @JsonKey(name: 'average_amount') double averageAmount,
      String currency});
}

/// @nodoc
class _$TransferStatsCopyWithImpl<$Res, $Val extends TransferStats>
    implements $TransferStatsCopyWith<$Res> {
  _$TransferStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalCount = null,
    Object? completedCount = null,
    Object? pendingCount = null,
    Object? failedCount = null,
    Object? cancelledCount = null,
    Object? totalVolume = null,
    Object? totalFees = null,
    Object? averageAmount = null,
    Object? currency = null,
  }) {
    return _then(_value.copyWith(
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      completedCount: null == completedCount
          ? _value.completedCount
          : completedCount // ignore: cast_nullable_to_non_nullable
              as int,
      pendingCount: null == pendingCount
          ? _value.pendingCount
          : pendingCount // ignore: cast_nullable_to_non_nullable
              as int,
      failedCount: null == failedCount
          ? _value.failedCount
          : failedCount // ignore: cast_nullable_to_non_nullable
              as int,
      cancelledCount: null == cancelledCount
          ? _value.cancelledCount
          : cancelledCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalVolume: null == totalVolume
          ? _value.totalVolume
          : totalVolume // ignore: cast_nullable_to_non_nullable
              as double,
      totalFees: null == totalFees
          ? _value.totalFees
          : totalFees // ignore: cast_nullable_to_non_nullable
              as double,
      averageAmount: null == averageAmount
          ? _value.averageAmount
          : averageAmount // ignore: cast_nullable_to_non_nullable
              as double,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransferStatsImplCopyWith<$Res>
    implements $TransferStatsCopyWith<$Res> {
  factory _$$TransferStatsImplCopyWith(
          _$TransferStatsImpl value, $Res Function(_$TransferStatsImpl) then) =
      __$$TransferStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'total_count') int totalCount,
      @JsonKey(name: 'completed_count') int completedCount,
      @JsonKey(name: 'pending_count') int pendingCount,
      @JsonKey(name: 'failed_count') int failedCount,
      @JsonKey(name: 'cancelled_count') int cancelledCount,
      @JsonKey(name: 'total_volume') double totalVolume,
      @JsonKey(name: 'total_fees') double totalFees,
      @JsonKey(name: 'average_amount') double averageAmount,
      String currency});
}

/// @nodoc
class __$$TransferStatsImplCopyWithImpl<$Res>
    extends _$TransferStatsCopyWithImpl<$Res, _$TransferStatsImpl>
    implements _$$TransferStatsImplCopyWith<$Res> {
  __$$TransferStatsImplCopyWithImpl(
      _$TransferStatsImpl _value, $Res Function(_$TransferStatsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalCount = null,
    Object? completedCount = null,
    Object? pendingCount = null,
    Object? failedCount = null,
    Object? cancelledCount = null,
    Object? totalVolume = null,
    Object? totalFees = null,
    Object? averageAmount = null,
    Object? currency = null,
  }) {
    return _then(_$TransferStatsImpl(
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      completedCount: null == completedCount
          ? _value.completedCount
          : completedCount // ignore: cast_nullable_to_non_nullable
              as int,
      pendingCount: null == pendingCount
          ? _value.pendingCount
          : pendingCount // ignore: cast_nullable_to_non_nullable
              as int,
      failedCount: null == failedCount
          ? _value.failedCount
          : failedCount // ignore: cast_nullable_to_non_nullable
              as int,
      cancelledCount: null == cancelledCount
          ? _value.cancelledCount
          : cancelledCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalVolume: null == totalVolume
          ? _value.totalVolume
          : totalVolume // ignore: cast_nullable_to_non_nullable
              as double,
      totalFees: null == totalFees
          ? _value.totalFees
          : totalFees // ignore: cast_nullable_to_non_nullable
              as double,
      averageAmount: null == averageAmount
          ? _value.averageAmount
          : averageAmount // ignore: cast_nullable_to_non_nullable
              as double,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferStatsImpl extends _TransferStats {
  const _$TransferStatsImpl(
      {@JsonKey(name: 'total_count') required this.totalCount,
      @JsonKey(name: 'completed_count') required this.completedCount,
      @JsonKey(name: 'pending_count') required this.pendingCount,
      @JsonKey(name: 'failed_count') required this.failedCount,
      @JsonKey(name: 'cancelled_count') required this.cancelledCount,
      @JsonKey(name: 'total_volume') required this.totalVolume,
      @JsonKey(name: 'total_fees') required this.totalFees,
      @JsonKey(name: 'average_amount') required this.averageAmount,
      required this.currency})
      : super._();

  factory _$TransferStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferStatsImplFromJson(json);

  @override
  @JsonKey(name: 'total_count')
  final int totalCount;
  @override
  @JsonKey(name: 'completed_count')
  final int completedCount;
  @override
  @JsonKey(name: 'pending_count')
  final int pendingCount;
  @override
  @JsonKey(name: 'failed_count')
  final int failedCount;
  @override
  @JsonKey(name: 'cancelled_count')
  final int cancelledCount;
  @override
  @JsonKey(name: 'total_volume')
  final double totalVolume;
  @override
  @JsonKey(name: 'total_fees')
  final double totalFees;
  @override
  @JsonKey(name: 'average_amount')
  final double averageAmount;
  @override
  final String currency;

  @override
  String toString() {
    return 'TransferStats(totalCount: $totalCount, completedCount: $completedCount, pendingCount: $pendingCount, failedCount: $failedCount, cancelledCount: $cancelledCount, totalVolume: $totalVolume, totalFees: $totalFees, averageAmount: $averageAmount, currency: $currency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferStatsImpl &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.completedCount, completedCount) ||
                other.completedCount == completedCount) &&
            (identical(other.pendingCount, pendingCount) ||
                other.pendingCount == pendingCount) &&
            (identical(other.failedCount, failedCount) ||
                other.failedCount == failedCount) &&
            (identical(other.cancelledCount, cancelledCount) ||
                other.cancelledCount == cancelledCount) &&
            (identical(other.totalVolume, totalVolume) ||
                other.totalVolume == totalVolume) &&
            (identical(other.totalFees, totalFees) ||
                other.totalFees == totalFees) &&
            (identical(other.averageAmount, averageAmount) ||
                other.averageAmount == averageAmount) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalCount,
      completedCount,
      pendingCount,
      failedCount,
      cancelledCount,
      totalVolume,
      totalFees,
      averageAmount,
      currency);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferStatsImplCopyWith<_$TransferStatsImpl> get copyWith =>
      __$$TransferStatsImplCopyWithImpl<_$TransferStatsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferStatsImplToJson(
      this,
    );
  }
}

abstract class _TransferStats extends TransferStats {
  const factory _TransferStats(
      {@JsonKey(name: 'total_count') required final int totalCount,
      @JsonKey(name: 'completed_count') required final int completedCount,
      @JsonKey(name: 'pending_count') required final int pendingCount,
      @JsonKey(name: 'failed_count') required final int failedCount,
      @JsonKey(name: 'cancelled_count') required final int cancelledCount,
      @JsonKey(name: 'total_volume') required final double totalVolume,
      @JsonKey(name: 'total_fees') required final double totalFees,
      @JsonKey(name: 'average_amount') required final double averageAmount,
      required final String currency}) = _$TransferStatsImpl;
  const _TransferStats._() : super._();

  factory _TransferStats.fromJson(Map<String, dynamic> json) =
      _$TransferStatsImpl.fromJson;

  @override
  @JsonKey(name: 'total_count')
  int get totalCount;
  @override
  @JsonKey(name: 'completed_count')
  int get completedCount;
  @override
  @JsonKey(name: 'pending_count')
  int get pendingCount;
  @override
  @JsonKey(name: 'failed_count')
  int get failedCount;
  @override
  @JsonKey(name: 'cancelled_count')
  int get cancelledCount;
  @override
  @JsonKey(name: 'total_volume')
  double get totalVolume;
  @override
  @JsonKey(name: 'total_fees')
  double get totalFees;
  @override
  @JsonKey(name: 'average_amount')
  double get averageAmount;
  @override
  String get currency;
  @override
  @JsonKey(ignore: true)
  _$$TransferStatsImplCopyWith<_$TransferStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
