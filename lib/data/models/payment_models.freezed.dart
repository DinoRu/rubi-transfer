// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PaymentMethod _$PaymentMethodFromJson(Map<String, dynamic> json) {
  return _PaymentMethod.fromJson(json);
}

/// @nodoc
mixin _$PaymentMethod {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'method_id')
  String get methodId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'description')
  String? get description => throw _privateConstructorUsedError;
  PaymentMethodType get type =>
      throw _privateConstructorUsedError; // @JsonKey(name: 'country_id') required String countryId,
  @JsonKey(name: 'country')
  Country? get country => throw _privateConstructorUsedError;
  @JsonKey(name: 'icon')
  String? get icon => throw _privateConstructorUsedError;
  @JsonKey(name: 'logo')
  String? get logoUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'min_amount')
  double get minAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'max_amount')
  double get maxAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'processing_time_minutes')
  int? get processingTimeMinutes => throw _privateConstructorUsedError;
  @JsonKey(name: 'can_send')
  bool get canSend => throw _privateConstructorUsedError;
  @JsonKey(name: 'can_receive')
  bool get canReceive => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'fixed_fee')
  double? get fixedFee => throw _privateConstructorUsedError;
  @JsonKey(name: 'percentage_fee')
  double? get percentageFee => throw _privateConstructorUsedError;
  @JsonKey(name: 'instructions')
  String? get instructions => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PaymentMethodCopyWith<PaymentMethod> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentMethodCopyWith<$Res> {
  factory $PaymentMethodCopyWith(
          PaymentMethod value, $Res Function(PaymentMethod) then) =
      _$PaymentMethodCopyWithImpl<$Res, PaymentMethod>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'method_id') String methodId,
      String name,
      @JsonKey(name: 'description') String? description,
      PaymentMethodType type,
      @JsonKey(name: 'country') Country? country,
      @JsonKey(name: 'icon') String? icon,
      @JsonKey(name: 'logo') String? logoUrl,
      @JsonKey(name: 'min_amount') double minAmount,
      @JsonKey(name: 'max_amount') double maxAmount,
      @JsonKey(name: 'processing_time_minutes') int? processingTimeMinutes,
      @JsonKey(name: 'can_send') bool canSend,
      @JsonKey(name: 'can_receive') bool canReceive,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'fixed_fee') double? fixedFee,
      @JsonKey(name: 'percentage_fee') double? percentageFee,
      @JsonKey(name: 'instructions') String? instructions,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});

  $CountryCopyWith<$Res>? get country;
}

/// @nodoc
class _$PaymentMethodCopyWithImpl<$Res, $Val extends PaymentMethod>
    implements $PaymentMethodCopyWith<$Res> {
  _$PaymentMethodCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? methodId = null,
    Object? name = null,
    Object? description = freezed,
    Object? type = null,
    Object? country = freezed,
    Object? icon = freezed,
    Object? logoUrl = freezed,
    Object? minAmount = null,
    Object? maxAmount = null,
    Object? processingTimeMinutes = freezed,
    Object? canSend = null,
    Object? canReceive = null,
    Object? isActive = null,
    Object? fixedFee = freezed,
    Object? percentageFee = freezed,
    Object? instructions = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      methodId: null == methodId
          ? _value.methodId
          : methodId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as PaymentMethodType,
      country: freezed == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as Country?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      logoUrl: freezed == logoUrl
          ? _value.logoUrl
          : logoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      minAmount: null == minAmount
          ? _value.minAmount
          : minAmount // ignore: cast_nullable_to_non_nullable
              as double,
      maxAmount: null == maxAmount
          ? _value.maxAmount
          : maxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      processingTimeMinutes: freezed == processingTimeMinutes
          ? _value.processingTimeMinutes
          : processingTimeMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      canSend: null == canSend
          ? _value.canSend
          : canSend // ignore: cast_nullable_to_non_nullable
              as bool,
      canReceive: null == canReceive
          ? _value.canReceive
          : canReceive // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      fixedFee: freezed == fixedFee
          ? _value.fixedFee
          : fixedFee // ignore: cast_nullable_to_non_nullable
              as double?,
      percentageFee: freezed == percentageFee
          ? _value.percentageFee
          : percentageFee // ignore: cast_nullable_to_non_nullable
              as double?,
      instructions: freezed == instructions
          ? _value.instructions
          : instructions // ignore: cast_nullable_to_non_nullable
              as String?,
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

  @override
  @pragma('vm:prefer-inline')
  $CountryCopyWith<$Res>? get country {
    if (_value.country == null) {
      return null;
    }

    return $CountryCopyWith<$Res>(_value.country!, (value) {
      return _then(_value.copyWith(country: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PaymentMethodImplCopyWith<$Res>
    implements $PaymentMethodCopyWith<$Res> {
  factory _$$PaymentMethodImplCopyWith(
          _$PaymentMethodImpl value, $Res Function(_$PaymentMethodImpl) then) =
      __$$PaymentMethodImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'method_id') String methodId,
      String name,
      @JsonKey(name: 'description') String? description,
      PaymentMethodType type,
      @JsonKey(name: 'country') Country? country,
      @JsonKey(name: 'icon') String? icon,
      @JsonKey(name: 'logo') String? logoUrl,
      @JsonKey(name: 'min_amount') double minAmount,
      @JsonKey(name: 'max_amount') double maxAmount,
      @JsonKey(name: 'processing_time_minutes') int? processingTimeMinutes,
      @JsonKey(name: 'can_send') bool canSend,
      @JsonKey(name: 'can_receive') bool canReceive,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'fixed_fee') double? fixedFee,
      @JsonKey(name: 'percentage_fee') double? percentageFee,
      @JsonKey(name: 'instructions') String? instructions,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});

  @override
  $CountryCopyWith<$Res>? get country;
}

/// @nodoc
class __$$PaymentMethodImplCopyWithImpl<$Res>
    extends _$PaymentMethodCopyWithImpl<$Res, _$PaymentMethodImpl>
    implements _$$PaymentMethodImplCopyWith<$Res> {
  __$$PaymentMethodImplCopyWithImpl(
      _$PaymentMethodImpl _value, $Res Function(_$PaymentMethodImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? methodId = null,
    Object? name = null,
    Object? description = freezed,
    Object? type = null,
    Object? country = freezed,
    Object? icon = freezed,
    Object? logoUrl = freezed,
    Object? minAmount = null,
    Object? maxAmount = null,
    Object? processingTimeMinutes = freezed,
    Object? canSend = null,
    Object? canReceive = null,
    Object? isActive = null,
    Object? fixedFee = freezed,
    Object? percentageFee = freezed,
    Object? instructions = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$PaymentMethodImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      methodId: null == methodId
          ? _value.methodId
          : methodId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as PaymentMethodType,
      country: freezed == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as Country?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      logoUrl: freezed == logoUrl
          ? _value.logoUrl
          : logoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      minAmount: null == minAmount
          ? _value.minAmount
          : minAmount // ignore: cast_nullable_to_non_nullable
              as double,
      maxAmount: null == maxAmount
          ? _value.maxAmount
          : maxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      processingTimeMinutes: freezed == processingTimeMinutes
          ? _value.processingTimeMinutes
          : processingTimeMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      canSend: null == canSend
          ? _value.canSend
          : canSend // ignore: cast_nullable_to_non_nullable
              as bool,
      canReceive: null == canReceive
          ? _value.canReceive
          : canReceive // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      fixedFee: freezed == fixedFee
          ? _value.fixedFee
          : fixedFee // ignore: cast_nullable_to_non_nullable
              as double?,
      percentageFee: freezed == percentageFee
          ? _value.percentageFee
          : percentageFee // ignore: cast_nullable_to_non_nullable
              as double?,
      instructions: freezed == instructions
          ? _value.instructions
          : instructions // ignore: cast_nullable_to_non_nullable
              as String?,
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
class _$PaymentMethodImpl extends _PaymentMethod {
  const _$PaymentMethodImpl(
      {required this.id,
      @JsonKey(name: 'method_id') required this.methodId,
      required this.name,
      @JsonKey(name: 'description') this.description,
      required this.type,
      @JsonKey(name: 'country') this.country,
      @JsonKey(name: 'icon') this.icon,
      @JsonKey(name: 'logo') this.logoUrl,
      @JsonKey(name: 'min_amount') required this.minAmount,
      @JsonKey(name: 'max_amount') required this.maxAmount,
      @JsonKey(name: 'processing_time_minutes') this.processingTimeMinutes,
      @JsonKey(name: 'can_send') required this.canSend,
      @JsonKey(name: 'can_receive') required this.canReceive,
      @JsonKey(name: 'is_active') required this.isActive,
      @JsonKey(name: 'fixed_fee') this.fixedFee,
      @JsonKey(name: 'percentage_fee') this.percentageFee,
      @JsonKey(name: 'instructions') this.instructions,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt})
      : super._();

  factory _$PaymentMethodImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentMethodImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'method_id')
  final String methodId;
  @override
  final String name;
  @override
  @JsonKey(name: 'description')
  final String? description;
  @override
  final PaymentMethodType type;
// @JsonKey(name: 'country_id') required String countryId,
  @override
  @JsonKey(name: 'country')
  final Country? country;
  @override
  @JsonKey(name: 'icon')
  final String? icon;
  @override
  @JsonKey(name: 'logo')
  final String? logoUrl;
  @override
  @JsonKey(name: 'min_amount')
  final double minAmount;
  @override
  @JsonKey(name: 'max_amount')
  final double maxAmount;
  @override
  @JsonKey(name: 'processing_time_minutes')
  final int? processingTimeMinutes;
  @override
  @JsonKey(name: 'can_send')
  final bool canSend;
  @override
  @JsonKey(name: 'can_receive')
  final bool canReceive;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'fixed_fee')
  final double? fixedFee;
  @override
  @JsonKey(name: 'percentage_fee')
  final double? percentageFee;
  @override
  @JsonKey(name: 'instructions')
  final String? instructions;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'PaymentMethod(id: $id, methodId: $methodId, name: $name, description: $description, type: $type, country: $country, icon: $icon, logoUrl: $logoUrl, minAmount: $minAmount, maxAmount: $maxAmount, processingTimeMinutes: $processingTimeMinutes, canSend: $canSend, canReceive: $canReceive, isActive: $isActive, fixedFee: $fixedFee, percentageFee: $percentageFee, instructions: $instructions, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentMethodImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.methodId, methodId) ||
                other.methodId == methodId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl) &&
            (identical(other.minAmount, minAmount) ||
                other.minAmount == minAmount) &&
            (identical(other.maxAmount, maxAmount) ||
                other.maxAmount == maxAmount) &&
            (identical(other.processingTimeMinutes, processingTimeMinutes) ||
                other.processingTimeMinutes == processingTimeMinutes) &&
            (identical(other.canSend, canSend) || other.canSend == canSend) &&
            (identical(other.canReceive, canReceive) ||
                other.canReceive == canReceive) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.fixedFee, fixedFee) ||
                other.fixedFee == fixedFee) &&
            (identical(other.percentageFee, percentageFee) ||
                other.percentageFee == percentageFee) &&
            (identical(other.instructions, instructions) ||
                other.instructions == instructions) &&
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
        methodId,
        name,
        description,
        type,
        country,
        icon,
        logoUrl,
        minAmount,
        maxAmount,
        processingTimeMinutes,
        canSend,
        canReceive,
        isActive,
        fixedFee,
        percentageFee,
        instructions,
        createdAt,
        updatedAt
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentMethodImplCopyWith<_$PaymentMethodImpl> get copyWith =>
      __$$PaymentMethodImplCopyWithImpl<_$PaymentMethodImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentMethodImplToJson(
      this,
    );
  }
}

abstract class _PaymentMethod extends PaymentMethod {
  const factory _PaymentMethod(
          {required final String id,
          @JsonKey(name: 'method_id') required final String methodId,
          required final String name,
          @JsonKey(name: 'description') final String? description,
          required final PaymentMethodType type,
          @JsonKey(name: 'country') final Country? country,
          @JsonKey(name: 'icon') final String? icon,
          @JsonKey(name: 'logo') final String? logoUrl,
          @JsonKey(name: 'min_amount') required final double minAmount,
          @JsonKey(name: 'max_amount') required final double maxAmount,
          @JsonKey(name: 'processing_time_minutes')
          final int? processingTimeMinutes,
          @JsonKey(name: 'can_send') required final bool canSend,
          @JsonKey(name: 'can_receive') required final bool canReceive,
          @JsonKey(name: 'is_active') required final bool isActive,
          @JsonKey(name: 'fixed_fee') final double? fixedFee,
          @JsonKey(name: 'percentage_fee') final double? percentageFee,
          @JsonKey(name: 'instructions') final String? instructions,
          @JsonKey(name: 'created_at') final DateTime? createdAt,
          @JsonKey(name: 'updated_at') final DateTime? updatedAt}) =
      _$PaymentMethodImpl;
  const _PaymentMethod._() : super._();

  factory _PaymentMethod.fromJson(Map<String, dynamic> json) =
      _$PaymentMethodImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'method_id')
  String get methodId;
  @override
  String get name;
  @override
  @JsonKey(name: 'description')
  String? get description;
  @override
  PaymentMethodType get type;
  @override // @JsonKey(name: 'country_id') required String countryId,
  @JsonKey(name: 'country')
  Country? get country;
  @override
  @JsonKey(name: 'icon')
  String? get icon;
  @override
  @JsonKey(name: 'logo')
  String? get logoUrl;
  @override
  @JsonKey(name: 'min_amount')
  double get minAmount;
  @override
  @JsonKey(name: 'max_amount')
  double get maxAmount;
  @override
  @JsonKey(name: 'processing_time_minutes')
  int? get processingTimeMinutes;
  @override
  @JsonKey(name: 'can_send')
  bool get canSend;
  @override
  @JsonKey(name: 'can_receive')
  bool get canReceive;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;
  @override
  @JsonKey(name: 'fixed_fee')
  double? get fixedFee;
  @override
  @JsonKey(name: 'percentage_fee')
  double? get percentageFee;
  @override
  @JsonKey(name: 'instructions')
  String? get instructions;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$PaymentMethodImplCopyWith<_$PaymentMethodImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaymentAccount _$PaymentAccountFromJson(Map<String, dynamic> json) {
  return _PaymentAccount.fromJson(json);
}

/// @nodoc
mixin _$PaymentAccount {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'account_id')
  String? get accountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_method_id')
  String? get paymentMethodId => throw _privateConstructorUsedError;
  @JsonKey(name: 'account_number')
  String get accountNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'account_name')
  String get accountName => throw _privateConstructorUsedError;
  @JsonKey(name: 'bank_name')
  String get bankName => throw _privateConstructorUsedError;
  @JsonKey(name: 'iban')
  String? get iban => throw _privateConstructorUsedError;
  @JsonKey(name: 'swift_code')
  String? get swiftCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'currency_code')
  String get currencyCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'min_amount')
  double get minAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'max_amount')
  double get maxAmount => throw _privateConstructorUsedError;
  String? get instructions => throw _privateConstructorUsedError;
  int? get priority => throw _privateConstructorUsedError;
  @JsonKey(name: 'expiration_date')
  DateTime? get expirationDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'available_balance')
  double? get availableBalance => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool? get isActive => throw _privateConstructorUsedError; // Relations
  @JsonKey(name: 'payment_method')
  PaymentMethod? get paymentMethod =>
      throw _privateConstructorUsedError; // Champs calculés
  @JsonKey(name: 'is_valid')
  bool? get isValid => throw _privateConstructorUsedError;
  @JsonKey(name: 'masked_account_number')
  String? get maskedAccountNumber =>
      throw _privateConstructorUsedError; // Timestamps
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PaymentAccountCopyWith<PaymentAccount> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentAccountCopyWith<$Res> {
  factory $PaymentAccountCopyWith(
          PaymentAccount value, $Res Function(PaymentAccount) then) =
      _$PaymentAccountCopyWithImpl<$Res, PaymentAccount>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'payment_method_id') String? paymentMethodId,
      @JsonKey(name: 'account_number') String accountNumber,
      @JsonKey(name: 'account_name') String accountName,
      @JsonKey(name: 'bank_name') String bankName,
      @JsonKey(name: 'iban') String? iban,
      @JsonKey(name: 'swift_code') String? swiftCode,
      @JsonKey(name: 'currency_code') String currencyCode,
      @JsonKey(name: 'min_amount') double minAmount,
      @JsonKey(name: 'max_amount') double maxAmount,
      String? instructions,
      int? priority,
      @JsonKey(name: 'expiration_date') DateTime? expirationDate,
      @JsonKey(name: 'available_balance') double? availableBalance,
      @JsonKey(name: 'is_active') bool? isActive,
      @JsonKey(name: 'payment_method') PaymentMethod? paymentMethod,
      @JsonKey(name: 'is_valid') bool? isValid,
      @JsonKey(name: 'masked_account_number') String? maskedAccountNumber,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});

  $PaymentMethodCopyWith<$Res>? get paymentMethod;
}

/// @nodoc
class _$PaymentAccountCopyWithImpl<$Res, $Val extends PaymentAccount>
    implements $PaymentAccountCopyWith<$Res> {
  _$PaymentAccountCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? accountId = freezed,
    Object? paymentMethodId = freezed,
    Object? accountNumber = null,
    Object? accountName = null,
    Object? bankName = null,
    Object? iban = freezed,
    Object? swiftCode = freezed,
    Object? currencyCode = null,
    Object? minAmount = null,
    Object? maxAmount = null,
    Object? instructions = freezed,
    Object? priority = freezed,
    Object? expirationDate = freezed,
    Object? availableBalance = freezed,
    Object? isActive = freezed,
    Object? paymentMethod = freezed,
    Object? isValid = freezed,
    Object? maskedAccountNumber = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      accountId: freezed == accountId
          ? _value.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentMethodId: freezed == paymentMethodId
          ? _value.paymentMethodId
          : paymentMethodId // ignore: cast_nullable_to_non_nullable
              as String?,
      accountNumber: null == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String,
      accountName: null == accountName
          ? _value.accountName
          : accountName // ignore: cast_nullable_to_non_nullable
              as String,
      bankName: null == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String,
      iban: freezed == iban
          ? _value.iban
          : iban // ignore: cast_nullable_to_non_nullable
              as String?,
      swiftCode: freezed == swiftCode
          ? _value.swiftCode
          : swiftCode // ignore: cast_nullable_to_non_nullable
              as String?,
      currencyCode: null == currencyCode
          ? _value.currencyCode
          : currencyCode // ignore: cast_nullable_to_non_nullable
              as String,
      minAmount: null == minAmount
          ? _value.minAmount
          : minAmount // ignore: cast_nullable_to_non_nullable
              as double,
      maxAmount: null == maxAmount
          ? _value.maxAmount
          : maxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      instructions: freezed == instructions
          ? _value.instructions
          : instructions // ignore: cast_nullable_to_non_nullable
              as String?,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as int?,
      expirationDate: freezed == expirationDate
          ? _value.expirationDate
          : expirationDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      availableBalance: freezed == availableBalance
          ? _value.availableBalance
          : availableBalance // ignore: cast_nullable_to_non_nullable
              as double?,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool?,
      paymentMethod: freezed == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as PaymentMethod?,
      isValid: freezed == isValid
          ? _value.isValid
          : isValid // ignore: cast_nullable_to_non_nullable
              as bool?,
      maskedAccountNumber: freezed == maskedAccountNumber
          ? _value.maskedAccountNumber
          : maskedAccountNumber // ignore: cast_nullable_to_non_nullable
              as String?,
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

  @override
  @pragma('vm:prefer-inline')
  $PaymentMethodCopyWith<$Res>? get paymentMethod {
    if (_value.paymentMethod == null) {
      return null;
    }

    return $PaymentMethodCopyWith<$Res>(_value.paymentMethod!, (value) {
      return _then(_value.copyWith(paymentMethod: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PaymentAccountImplCopyWith<$Res>
    implements $PaymentAccountCopyWith<$Res> {
  factory _$$PaymentAccountImplCopyWith(_$PaymentAccountImpl value,
          $Res Function(_$PaymentAccountImpl) then) =
      __$$PaymentAccountImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'payment_method_id') String? paymentMethodId,
      @JsonKey(name: 'account_number') String accountNumber,
      @JsonKey(name: 'account_name') String accountName,
      @JsonKey(name: 'bank_name') String bankName,
      @JsonKey(name: 'iban') String? iban,
      @JsonKey(name: 'swift_code') String? swiftCode,
      @JsonKey(name: 'currency_code') String currencyCode,
      @JsonKey(name: 'min_amount') double minAmount,
      @JsonKey(name: 'max_amount') double maxAmount,
      String? instructions,
      int? priority,
      @JsonKey(name: 'expiration_date') DateTime? expirationDate,
      @JsonKey(name: 'available_balance') double? availableBalance,
      @JsonKey(name: 'is_active') bool? isActive,
      @JsonKey(name: 'payment_method') PaymentMethod? paymentMethod,
      @JsonKey(name: 'is_valid') bool? isValid,
      @JsonKey(name: 'masked_account_number') String? maskedAccountNumber,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});

  @override
  $PaymentMethodCopyWith<$Res>? get paymentMethod;
}

/// @nodoc
class __$$PaymentAccountImplCopyWithImpl<$Res>
    extends _$PaymentAccountCopyWithImpl<$Res, _$PaymentAccountImpl>
    implements _$$PaymentAccountImplCopyWith<$Res> {
  __$$PaymentAccountImplCopyWithImpl(
      _$PaymentAccountImpl _value, $Res Function(_$PaymentAccountImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? accountId = freezed,
    Object? paymentMethodId = freezed,
    Object? accountNumber = null,
    Object? accountName = null,
    Object? bankName = null,
    Object? iban = freezed,
    Object? swiftCode = freezed,
    Object? currencyCode = null,
    Object? minAmount = null,
    Object? maxAmount = null,
    Object? instructions = freezed,
    Object? priority = freezed,
    Object? expirationDate = freezed,
    Object? availableBalance = freezed,
    Object? isActive = freezed,
    Object? paymentMethod = freezed,
    Object? isValid = freezed,
    Object? maskedAccountNumber = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$PaymentAccountImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      accountId: freezed == accountId
          ? _value.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentMethodId: freezed == paymentMethodId
          ? _value.paymentMethodId
          : paymentMethodId // ignore: cast_nullable_to_non_nullable
              as String?,
      accountNumber: null == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String,
      accountName: null == accountName
          ? _value.accountName
          : accountName // ignore: cast_nullable_to_non_nullable
              as String,
      bankName: null == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String,
      iban: freezed == iban
          ? _value.iban
          : iban // ignore: cast_nullable_to_non_nullable
              as String?,
      swiftCode: freezed == swiftCode
          ? _value.swiftCode
          : swiftCode // ignore: cast_nullable_to_non_nullable
              as String?,
      currencyCode: null == currencyCode
          ? _value.currencyCode
          : currencyCode // ignore: cast_nullable_to_non_nullable
              as String,
      minAmount: null == minAmount
          ? _value.minAmount
          : minAmount // ignore: cast_nullable_to_non_nullable
              as double,
      maxAmount: null == maxAmount
          ? _value.maxAmount
          : maxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      instructions: freezed == instructions
          ? _value.instructions
          : instructions // ignore: cast_nullable_to_non_nullable
              as String?,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as int?,
      expirationDate: freezed == expirationDate
          ? _value.expirationDate
          : expirationDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      availableBalance: freezed == availableBalance
          ? _value.availableBalance
          : availableBalance // ignore: cast_nullable_to_non_nullable
              as double?,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool?,
      paymentMethod: freezed == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as PaymentMethod?,
      isValid: freezed == isValid
          ? _value.isValid
          : isValid // ignore: cast_nullable_to_non_nullable
              as bool?,
      maskedAccountNumber: freezed == maskedAccountNumber
          ? _value.maskedAccountNumber
          : maskedAccountNumber // ignore: cast_nullable_to_non_nullable
              as String?,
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
class _$PaymentAccountImpl extends _PaymentAccount {
  const _$PaymentAccountImpl(
      {required this.id,
      @JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'payment_method_id') this.paymentMethodId,
      @JsonKey(name: 'account_number') required this.accountNumber,
      @JsonKey(name: 'account_name') required this.accountName,
      @JsonKey(name: 'bank_name') required this.bankName,
      @JsonKey(name: 'iban') this.iban,
      @JsonKey(name: 'swift_code') this.swiftCode,
      @JsonKey(name: 'currency_code') required this.currencyCode,
      @JsonKey(name: 'min_amount') required this.minAmount,
      @JsonKey(name: 'max_amount') required this.maxAmount,
      this.instructions,
      this.priority,
      @JsonKey(name: 'expiration_date') this.expirationDate,
      @JsonKey(name: 'available_balance') this.availableBalance,
      @JsonKey(name: 'is_active') this.isActive,
      @JsonKey(name: 'payment_method') this.paymentMethod,
      @JsonKey(name: 'is_valid') this.isValid,
      @JsonKey(name: 'masked_account_number') this.maskedAccountNumber,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt})
      : super._();

  factory _$PaymentAccountImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentAccountImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'payment_method_id')
  final String? paymentMethodId;
  @override
  @JsonKey(name: 'account_number')
  final String accountNumber;
  @override
  @JsonKey(name: 'account_name')
  final String accountName;
  @override
  @JsonKey(name: 'bank_name')
  final String bankName;
  @override
  @JsonKey(name: 'iban')
  final String? iban;
  @override
  @JsonKey(name: 'swift_code')
  final String? swiftCode;
  @override
  @JsonKey(name: 'currency_code')
  final String currencyCode;
  @override
  @JsonKey(name: 'min_amount')
  final double minAmount;
  @override
  @JsonKey(name: 'max_amount')
  final double maxAmount;
  @override
  final String? instructions;
  @override
  final int? priority;
  @override
  @JsonKey(name: 'expiration_date')
  final DateTime? expirationDate;
  @override
  @JsonKey(name: 'available_balance')
  final double? availableBalance;
  @override
  @JsonKey(name: 'is_active')
  final bool? isActive;
// Relations
  @override
  @JsonKey(name: 'payment_method')
  final PaymentMethod? paymentMethod;
// Champs calculés
  @override
  @JsonKey(name: 'is_valid')
  final bool? isValid;
  @override
  @JsonKey(name: 'masked_account_number')
  final String? maskedAccountNumber;
// Timestamps
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'PaymentAccount(id: $id, accountId: $accountId, paymentMethodId: $paymentMethodId, accountNumber: $accountNumber, accountName: $accountName, bankName: $bankName, iban: $iban, swiftCode: $swiftCode, currencyCode: $currencyCode, minAmount: $minAmount, maxAmount: $maxAmount, instructions: $instructions, priority: $priority, expirationDate: $expirationDate, availableBalance: $availableBalance, isActive: $isActive, paymentMethod: $paymentMethod, isValid: $isValid, maskedAccountNumber: $maskedAccountNumber, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentAccountImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.paymentMethodId, paymentMethodId) ||
                other.paymentMethodId == paymentMethodId) &&
            (identical(other.accountNumber, accountNumber) ||
                other.accountNumber == accountNumber) &&
            (identical(other.accountName, accountName) ||
                other.accountName == accountName) &&
            (identical(other.bankName, bankName) ||
                other.bankName == bankName) &&
            (identical(other.iban, iban) || other.iban == iban) &&
            (identical(other.swiftCode, swiftCode) ||
                other.swiftCode == swiftCode) &&
            (identical(other.currencyCode, currencyCode) ||
                other.currencyCode == currencyCode) &&
            (identical(other.minAmount, minAmount) ||
                other.minAmount == minAmount) &&
            (identical(other.maxAmount, maxAmount) ||
                other.maxAmount == maxAmount) &&
            (identical(other.instructions, instructions) ||
                other.instructions == instructions) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.expirationDate, expirationDate) ||
                other.expirationDate == expirationDate) &&
            (identical(other.availableBalance, availableBalance) ||
                other.availableBalance == availableBalance) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.isValid, isValid) || other.isValid == isValid) &&
            (identical(other.maskedAccountNumber, maskedAccountNumber) ||
                other.maskedAccountNumber == maskedAccountNumber) &&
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
        accountId,
        paymentMethodId,
        accountNumber,
        accountName,
        bankName,
        iban,
        swiftCode,
        currencyCode,
        minAmount,
        maxAmount,
        instructions,
        priority,
        expirationDate,
        availableBalance,
        isActive,
        paymentMethod,
        isValid,
        maskedAccountNumber,
        createdAt,
        updatedAt
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentAccountImplCopyWith<_$PaymentAccountImpl> get copyWith =>
      __$$PaymentAccountImplCopyWithImpl<_$PaymentAccountImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentAccountImplToJson(
      this,
    );
  }
}

abstract class _PaymentAccount extends PaymentAccount {
  const factory _PaymentAccount(
      {required final String id,
      @JsonKey(name: 'account_id') final String? accountId,
      @JsonKey(name: 'payment_method_id') final String? paymentMethodId,
      @JsonKey(name: 'account_number') required final String accountNumber,
      @JsonKey(name: 'account_name') required final String accountName,
      @JsonKey(name: 'bank_name') required final String bankName,
      @JsonKey(name: 'iban') final String? iban,
      @JsonKey(name: 'swift_code') final String? swiftCode,
      @JsonKey(name: 'currency_code') required final String currencyCode,
      @JsonKey(name: 'min_amount') required final double minAmount,
      @JsonKey(name: 'max_amount') required final double maxAmount,
      final String? instructions,
      final int? priority,
      @JsonKey(name: 'expiration_date') final DateTime? expirationDate,
      @JsonKey(name: 'available_balance') final double? availableBalance,
      @JsonKey(name: 'is_active') final bool? isActive,
      @JsonKey(name: 'payment_method') final PaymentMethod? paymentMethod,
      @JsonKey(name: 'is_valid') final bool? isValid,
      @JsonKey(name: 'masked_account_number') final String? maskedAccountNumber,
      @JsonKey(name: 'created_at') final DateTime? createdAt,
      @JsonKey(name: 'updated_at')
      final DateTime? updatedAt}) = _$PaymentAccountImpl;
  const _PaymentAccount._() : super._();

  factory _PaymentAccount.fromJson(Map<String, dynamic> json) =
      _$PaymentAccountImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'account_id')
  String? get accountId;
  @override
  @JsonKey(name: 'payment_method_id')
  String? get paymentMethodId;
  @override
  @JsonKey(name: 'account_number')
  String get accountNumber;
  @override
  @JsonKey(name: 'account_name')
  String get accountName;
  @override
  @JsonKey(name: 'bank_name')
  String get bankName;
  @override
  @JsonKey(name: 'iban')
  String? get iban;
  @override
  @JsonKey(name: 'swift_code')
  String? get swiftCode;
  @override
  @JsonKey(name: 'currency_code')
  String get currencyCode;
  @override
  @JsonKey(name: 'min_amount')
  double get minAmount;
  @override
  @JsonKey(name: 'max_amount')
  double get maxAmount;
  @override
  String? get instructions;
  @override
  int? get priority;
  @override
  @JsonKey(name: 'expiration_date')
  DateTime? get expirationDate;
  @override
  @JsonKey(name: 'available_balance')
  double? get availableBalance;
  @override
  @JsonKey(name: 'is_active')
  bool? get isActive;
  @override // Relations
  @JsonKey(name: 'payment_method')
  PaymentMethod? get paymentMethod;
  @override // Champs calculés
  @JsonKey(name: 'is_valid')
  bool? get isValid;
  @override
  @JsonKey(name: 'masked_account_number')
  String? get maskedAccountNumber;
  @override // Timestamps
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$PaymentAccountImplCopyWith<_$PaymentAccountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaymentAccountPublic _$PaymentAccountPublicFromJson(Map<String, dynamic> json) {
  return _PaymentAccountPublic.fromJson(json);
}

/// @nodoc
mixin _$PaymentAccountPublic {
  @JsonKey(name: 'id')
  String get accountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'account_name')
  String get accountName => throw _privateConstructorUsedError;
  @JsonKey(name: 'account_number')
  String get accountNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'bank_name')
  String get bankName => throw _privateConstructorUsedError;
  @JsonKey(name: 'currency_code')
  String get currencyCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'min_amount')
  double get minAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'max_amount')
  double get maxAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'instructions')
  String? get instructions => throw _privateConstructorUsedError;
  @JsonKey(name: 'account_display')
  String? get displayAccount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PaymentAccountPublicCopyWith<PaymentAccountPublic> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentAccountPublicCopyWith<$Res> {
  factory $PaymentAccountPublicCopyWith(PaymentAccountPublic value,
          $Res Function(PaymentAccountPublic) then) =
      _$PaymentAccountPublicCopyWithImpl<$Res, PaymentAccountPublic>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String accountId,
      @JsonKey(name: 'account_name') String accountName,
      @JsonKey(name: 'account_number') String accountNumber,
      @JsonKey(name: 'bank_name') String bankName,
      @JsonKey(name: 'currency_code') String currencyCode,
      @JsonKey(name: 'min_amount') double minAmount,
      @JsonKey(name: 'max_amount') double maxAmount,
      @JsonKey(name: 'instructions') String? instructions,
      @JsonKey(name: 'account_display') String? displayAccount});
}

/// @nodoc
class _$PaymentAccountPublicCopyWithImpl<$Res,
        $Val extends PaymentAccountPublic>
    implements $PaymentAccountPublicCopyWith<$Res> {
  _$PaymentAccountPublicCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = null,
    Object? accountName = null,
    Object? accountNumber = null,
    Object? bankName = null,
    Object? currencyCode = null,
    Object? minAmount = null,
    Object? maxAmount = null,
    Object? instructions = freezed,
    Object? displayAccount = freezed,
  }) {
    return _then(_value.copyWith(
      accountId: null == accountId
          ? _value.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String,
      accountName: null == accountName
          ? _value.accountName
          : accountName // ignore: cast_nullable_to_non_nullable
              as String,
      accountNumber: null == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String,
      bankName: null == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String,
      currencyCode: null == currencyCode
          ? _value.currencyCode
          : currencyCode // ignore: cast_nullable_to_non_nullable
              as String,
      minAmount: null == minAmount
          ? _value.minAmount
          : minAmount // ignore: cast_nullable_to_non_nullable
              as double,
      maxAmount: null == maxAmount
          ? _value.maxAmount
          : maxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      instructions: freezed == instructions
          ? _value.instructions
          : instructions // ignore: cast_nullable_to_non_nullable
              as String?,
      displayAccount: freezed == displayAccount
          ? _value.displayAccount
          : displayAccount // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaymentAccountPublicImplCopyWith<$Res>
    implements $PaymentAccountPublicCopyWith<$Res> {
  factory _$$PaymentAccountPublicImplCopyWith(_$PaymentAccountPublicImpl value,
          $Res Function(_$PaymentAccountPublicImpl) then) =
      __$$PaymentAccountPublicImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String accountId,
      @JsonKey(name: 'account_name') String accountName,
      @JsonKey(name: 'account_number') String accountNumber,
      @JsonKey(name: 'bank_name') String bankName,
      @JsonKey(name: 'currency_code') String currencyCode,
      @JsonKey(name: 'min_amount') double minAmount,
      @JsonKey(name: 'max_amount') double maxAmount,
      @JsonKey(name: 'instructions') String? instructions,
      @JsonKey(name: 'account_display') String? displayAccount});
}

/// @nodoc
class __$$PaymentAccountPublicImplCopyWithImpl<$Res>
    extends _$PaymentAccountPublicCopyWithImpl<$Res, _$PaymentAccountPublicImpl>
    implements _$$PaymentAccountPublicImplCopyWith<$Res> {
  __$$PaymentAccountPublicImplCopyWithImpl(_$PaymentAccountPublicImpl _value,
      $Res Function(_$PaymentAccountPublicImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = null,
    Object? accountName = null,
    Object? accountNumber = null,
    Object? bankName = null,
    Object? currencyCode = null,
    Object? minAmount = null,
    Object? maxAmount = null,
    Object? instructions = freezed,
    Object? displayAccount = freezed,
  }) {
    return _then(_$PaymentAccountPublicImpl(
      accountId: null == accountId
          ? _value.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String,
      accountName: null == accountName
          ? _value.accountName
          : accountName // ignore: cast_nullable_to_non_nullable
              as String,
      accountNumber: null == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String,
      bankName: null == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String,
      currencyCode: null == currencyCode
          ? _value.currencyCode
          : currencyCode // ignore: cast_nullable_to_non_nullable
              as String,
      minAmount: null == minAmount
          ? _value.minAmount
          : minAmount // ignore: cast_nullable_to_non_nullable
              as double,
      maxAmount: null == maxAmount
          ? _value.maxAmount
          : maxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      instructions: freezed == instructions
          ? _value.instructions
          : instructions // ignore: cast_nullable_to_non_nullable
              as String?,
      displayAccount: freezed == displayAccount
          ? _value.displayAccount
          : displayAccount // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentAccountPublicImpl implements _PaymentAccountPublic {
  const _$PaymentAccountPublicImpl(
      {@JsonKey(name: 'id') required this.accountId,
      @JsonKey(name: 'account_name') required this.accountName,
      @JsonKey(name: 'account_number') required this.accountNumber,
      @JsonKey(name: 'bank_name') required this.bankName,
      @JsonKey(name: 'currency_code') required this.currencyCode,
      @JsonKey(name: 'min_amount') required this.minAmount,
      @JsonKey(name: 'max_amount') required this.maxAmount,
      @JsonKey(name: 'instructions') this.instructions,
      @JsonKey(name: 'account_display') this.displayAccount});

  factory _$PaymentAccountPublicImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentAccountPublicImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String accountId;
  @override
  @JsonKey(name: 'account_name')
  final String accountName;
  @override
  @JsonKey(name: 'account_number')
  final String accountNumber;
  @override
  @JsonKey(name: 'bank_name')
  final String bankName;
  @override
  @JsonKey(name: 'currency_code')
  final String currencyCode;
  @override
  @JsonKey(name: 'min_amount')
  final double minAmount;
  @override
  @JsonKey(name: 'max_amount')
  final double maxAmount;
  @override
  @JsonKey(name: 'instructions')
  final String? instructions;
  @override
  @JsonKey(name: 'account_display')
  final String? displayAccount;

  @override
  String toString() {
    return 'PaymentAccountPublic(accountId: $accountId, accountName: $accountName, accountNumber: $accountNumber, bankName: $bankName, currencyCode: $currencyCode, minAmount: $minAmount, maxAmount: $maxAmount, instructions: $instructions, displayAccount: $displayAccount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentAccountPublicImpl &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.accountName, accountName) ||
                other.accountName == accountName) &&
            (identical(other.accountNumber, accountNumber) ||
                other.accountNumber == accountNumber) &&
            (identical(other.bankName, bankName) ||
                other.bankName == bankName) &&
            (identical(other.currencyCode, currencyCode) ||
                other.currencyCode == currencyCode) &&
            (identical(other.minAmount, minAmount) ||
                other.minAmount == minAmount) &&
            (identical(other.maxAmount, maxAmount) ||
                other.maxAmount == maxAmount) &&
            (identical(other.instructions, instructions) ||
                other.instructions == instructions) &&
            (identical(other.displayAccount, displayAccount) ||
                other.displayAccount == displayAccount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      accountId,
      accountName,
      accountNumber,
      bankName,
      currencyCode,
      minAmount,
      maxAmount,
      instructions,
      displayAccount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentAccountPublicImplCopyWith<_$PaymentAccountPublicImpl>
      get copyWith =>
          __$$PaymentAccountPublicImplCopyWithImpl<_$PaymentAccountPublicImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentAccountPublicImplToJson(
      this,
    );
  }
}

abstract class _PaymentAccountPublic implements PaymentAccountPublic {
  const factory _PaymentAccountPublic(
          {@JsonKey(name: 'id') required final String accountId,
          @JsonKey(name: 'account_name') required final String accountName,
          @JsonKey(name: 'account_number') required final String accountNumber,
          @JsonKey(name: 'bank_name') required final String bankName,
          @JsonKey(name: 'currency_code') required final String currencyCode,
          @JsonKey(name: 'min_amount') required final double minAmount,
          @JsonKey(name: 'max_amount') required final double maxAmount,
          @JsonKey(name: 'instructions') final String? instructions,
          @JsonKey(name: 'account_display') final String? displayAccount}) =
      _$PaymentAccountPublicImpl;

  factory _PaymentAccountPublic.fromJson(Map<String, dynamic> json) =
      _$PaymentAccountPublicImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String get accountId;
  @override
  @JsonKey(name: 'account_name')
  String get accountName;
  @override
  @JsonKey(name: 'account_number')
  String get accountNumber;
  @override
  @JsonKey(name: 'bank_name')
  String get bankName;
  @override
  @JsonKey(name: 'currency_code')
  String get currencyCode;
  @override
  @JsonKey(name: 'min_amount')
  double get minAmount;
  @override
  @JsonKey(name: 'max_amount')
  double get maxAmount;
  @override
  @JsonKey(name: 'instructions')
  String? get instructions;
  @override
  @JsonKey(name: 'account_display')
  String? get displayAccount;
  @override
  @JsonKey(ignore: true)
  _$$PaymentAccountPublicImplCopyWith<_$PaymentAccountPublicImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PaymentMethodFilter _$PaymentMethodFilterFromJson(Map<String, dynamic> json) {
  return _PaymentMethodFilter.fromJson(json);
}

/// @nodoc
mixin _$PaymentMethodFilter {
  @JsonKey(name: 'country_code')
  String? get countryCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'can_receive')
  bool? get canReceive => throw _privateConstructorUsedError;
  @JsonKey(name: 'can_send')
  bool? get canSend => throw _privateConstructorUsedError;
  PaymentMethodType? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool? get isActive => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PaymentMethodFilterCopyWith<PaymentMethodFilter> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentMethodFilterCopyWith<$Res> {
  factory $PaymentMethodFilterCopyWith(
          PaymentMethodFilter value, $Res Function(PaymentMethodFilter) then) =
      _$PaymentMethodFilterCopyWithImpl<$Res, PaymentMethodFilter>;
  @useResult
  $Res call(
      {@JsonKey(name: 'country_code') String? countryCode,
      @JsonKey(name: 'can_receive') bool? canReceive,
      @JsonKey(name: 'can_send') bool? canSend,
      PaymentMethodType? type,
      @JsonKey(name: 'is_active') bool? isActive});
}

/// @nodoc
class _$PaymentMethodFilterCopyWithImpl<$Res, $Val extends PaymentMethodFilter>
    implements $PaymentMethodFilterCopyWith<$Res> {
  _$PaymentMethodFilterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? countryCode = freezed,
    Object? canReceive = freezed,
    Object? canSend = freezed,
    Object? type = freezed,
    Object? isActive = freezed,
  }) {
    return _then(_value.copyWith(
      countryCode: freezed == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String?,
      canReceive: freezed == canReceive
          ? _value.canReceive
          : canReceive // ignore: cast_nullable_to_non_nullable
              as bool?,
      canSend: freezed == canSend
          ? _value.canSend
          : canSend // ignore: cast_nullable_to_non_nullable
              as bool?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as PaymentMethodType?,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaymentMethodFilterImplCopyWith<$Res>
    implements $PaymentMethodFilterCopyWith<$Res> {
  factory _$$PaymentMethodFilterImplCopyWith(_$PaymentMethodFilterImpl value,
          $Res Function(_$PaymentMethodFilterImpl) then) =
      __$$PaymentMethodFilterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'country_code') String? countryCode,
      @JsonKey(name: 'can_receive') bool? canReceive,
      @JsonKey(name: 'can_send') bool? canSend,
      PaymentMethodType? type,
      @JsonKey(name: 'is_active') bool? isActive});
}

/// @nodoc
class __$$PaymentMethodFilterImplCopyWithImpl<$Res>
    extends _$PaymentMethodFilterCopyWithImpl<$Res, _$PaymentMethodFilterImpl>
    implements _$$PaymentMethodFilterImplCopyWith<$Res> {
  __$$PaymentMethodFilterImplCopyWithImpl(_$PaymentMethodFilterImpl _value,
      $Res Function(_$PaymentMethodFilterImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? countryCode = freezed,
    Object? canReceive = freezed,
    Object? canSend = freezed,
    Object? type = freezed,
    Object? isActive = freezed,
  }) {
    return _then(_$PaymentMethodFilterImpl(
      countryCode: freezed == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String?,
      canReceive: freezed == canReceive
          ? _value.canReceive
          : canReceive // ignore: cast_nullable_to_non_nullable
              as bool?,
      canSend: freezed == canSend
          ? _value.canSend
          : canSend // ignore: cast_nullable_to_non_nullable
              as bool?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as PaymentMethodType?,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentMethodFilterImpl implements _PaymentMethodFilter {
  const _$PaymentMethodFilterImpl(
      {@JsonKey(name: 'country_code') this.countryCode,
      @JsonKey(name: 'can_receive') this.canReceive,
      @JsonKey(name: 'can_send') this.canSend,
      this.type,
      @JsonKey(name: 'is_active') this.isActive});

  factory _$PaymentMethodFilterImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentMethodFilterImplFromJson(json);

  @override
  @JsonKey(name: 'country_code')
  final String? countryCode;
  @override
  @JsonKey(name: 'can_receive')
  final bool? canReceive;
  @override
  @JsonKey(name: 'can_send')
  final bool? canSend;
  @override
  final PaymentMethodType? type;
  @override
  @JsonKey(name: 'is_active')
  final bool? isActive;

  @override
  String toString() {
    return 'PaymentMethodFilter(countryCode: $countryCode, canReceive: $canReceive, canSend: $canSend, type: $type, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentMethodFilterImpl &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.canReceive, canReceive) ||
                other.canReceive == canReceive) &&
            (identical(other.canSend, canSend) || other.canSend == canSend) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, countryCode, canReceive, canSend, type, isActive);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentMethodFilterImplCopyWith<_$PaymentMethodFilterImpl> get copyWith =>
      __$$PaymentMethodFilterImplCopyWithImpl<_$PaymentMethodFilterImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentMethodFilterImplToJson(
      this,
    );
  }
}

abstract class _PaymentMethodFilter implements PaymentMethodFilter {
  const factory _PaymentMethodFilter(
          {@JsonKey(name: 'country_code') final String? countryCode,
          @JsonKey(name: 'can_receive') final bool? canReceive,
          @JsonKey(name: 'can_send') final bool? canSend,
          final PaymentMethodType? type,
          @JsonKey(name: 'is_active') final bool? isActive}) =
      _$PaymentMethodFilterImpl;

  factory _PaymentMethodFilter.fromJson(Map<String, dynamic> json) =
      _$PaymentMethodFilterImpl.fromJson;

  @override
  @JsonKey(name: 'country_code')
  String? get countryCode;
  @override
  @JsonKey(name: 'can_receive')
  bool? get canReceive;
  @override
  @JsonKey(name: 'can_send')
  bool? get canSend;
  @override
  PaymentMethodType? get type;
  @override
  @JsonKey(name: 'is_active')
  bool? get isActive;
  @override
  @JsonKey(ignore: true)
  _$$PaymentMethodFilterImplCopyWith<_$PaymentMethodFilterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
