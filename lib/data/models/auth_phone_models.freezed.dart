// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_phone_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PhoneCheckRequest _$PhoneCheckRequestFromJson(Map<String, dynamic> json) {
  return _PhoneCheckRequest.fromJson(json);
}

/// @nodoc
mixin _$PhoneCheckRequest {
  String get phone => throw _privateConstructorUsedError;
  @JsonKey(name: 'country_code')
  String get countryCode => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PhoneCheckRequestCopyWith<PhoneCheckRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PhoneCheckRequestCopyWith<$Res> {
  factory $PhoneCheckRequestCopyWith(
          PhoneCheckRequest value, $Res Function(PhoneCheckRequest) then) =
      _$PhoneCheckRequestCopyWithImpl<$Res, PhoneCheckRequest>;
  @useResult
  $Res call({String phone, @JsonKey(name: 'country_code') String countryCode});
}

/// @nodoc
class _$PhoneCheckRequestCopyWithImpl<$Res, $Val extends PhoneCheckRequest>
    implements $PhoneCheckRequestCopyWith<$Res> {
  _$PhoneCheckRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? countryCode = null,
  }) {
    return _then(_value.copyWith(
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PhoneCheckRequestImplCopyWith<$Res>
    implements $PhoneCheckRequestCopyWith<$Res> {
  factory _$$PhoneCheckRequestImplCopyWith(_$PhoneCheckRequestImpl value,
          $Res Function(_$PhoneCheckRequestImpl) then) =
      __$$PhoneCheckRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String phone, @JsonKey(name: 'country_code') String countryCode});
}

/// @nodoc
class __$$PhoneCheckRequestImplCopyWithImpl<$Res>
    extends _$PhoneCheckRequestCopyWithImpl<$Res, _$PhoneCheckRequestImpl>
    implements _$$PhoneCheckRequestImplCopyWith<$Res> {
  __$$PhoneCheckRequestImplCopyWithImpl(_$PhoneCheckRequestImpl _value,
      $Res Function(_$PhoneCheckRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? countryCode = null,
  }) {
    return _then(_$PhoneCheckRequestImpl(
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PhoneCheckRequestImpl implements _PhoneCheckRequest {
  const _$PhoneCheckRequestImpl(
      {required this.phone,
      @JsonKey(name: 'country_code') required this.countryCode});

  factory _$PhoneCheckRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$PhoneCheckRequestImplFromJson(json);

  @override
  final String phone;
  @override
  @JsonKey(name: 'country_code')
  final String countryCode;

  @override
  String toString() {
    return 'PhoneCheckRequest(phone: $phone, countryCode: $countryCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PhoneCheckRequestImpl &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, phone, countryCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PhoneCheckRequestImplCopyWith<_$PhoneCheckRequestImpl> get copyWith =>
      __$$PhoneCheckRequestImplCopyWithImpl<_$PhoneCheckRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PhoneCheckRequestImplToJson(
      this,
    );
  }
}

abstract class _PhoneCheckRequest implements PhoneCheckRequest {
  const factory _PhoneCheckRequest(
          {required final String phone,
          @JsonKey(name: 'country_code') required final String countryCode}) =
      _$PhoneCheckRequestImpl;

  factory _PhoneCheckRequest.fromJson(Map<String, dynamic> json) =
      _$PhoneCheckRequestImpl.fromJson;

  @override
  String get phone;
  @override
  @JsonKey(name: 'country_code')
  String get countryCode;
  @override
  @JsonKey(ignore: true)
  _$$PhoneCheckRequestImplCopyWith<_$PhoneCheckRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PhoneCheckResponse _$PhoneCheckResponseFromJson(Map<String, dynamic> json) {
  return _PhoneCheckResponse.fromJson(json);
}

/// @nodoc
mixin _$PhoneCheckResponse {
  bool get exists => throw _privateConstructorUsedError;
  @JsonKey(name: 'can_register')
  bool get canRegister => throw _privateConstructorUsedError;
  @JsonKey(name: 'formatted_phone')
  String get formattedPhone => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PhoneCheckResponseCopyWith<PhoneCheckResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PhoneCheckResponseCopyWith<$Res> {
  factory $PhoneCheckResponseCopyWith(
          PhoneCheckResponse value, $Res Function(PhoneCheckResponse) then) =
      _$PhoneCheckResponseCopyWithImpl<$Res, PhoneCheckResponse>;
  @useResult
  $Res call(
      {bool exists,
      @JsonKey(name: 'can_register') bool canRegister,
      @JsonKey(name: 'formatted_phone') String formattedPhone});
}

/// @nodoc
class _$PhoneCheckResponseCopyWithImpl<$Res, $Val extends PhoneCheckResponse>
    implements $PhoneCheckResponseCopyWith<$Res> {
  _$PhoneCheckResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exists = null,
    Object? canRegister = null,
    Object? formattedPhone = null,
  }) {
    return _then(_value.copyWith(
      exists: null == exists
          ? _value.exists
          : exists // ignore: cast_nullable_to_non_nullable
              as bool,
      canRegister: null == canRegister
          ? _value.canRegister
          : canRegister // ignore: cast_nullable_to_non_nullable
              as bool,
      formattedPhone: null == formattedPhone
          ? _value.formattedPhone
          : formattedPhone // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PhoneCheckResponseImplCopyWith<$Res>
    implements $PhoneCheckResponseCopyWith<$Res> {
  factory _$$PhoneCheckResponseImplCopyWith(_$PhoneCheckResponseImpl value,
          $Res Function(_$PhoneCheckResponseImpl) then) =
      __$$PhoneCheckResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool exists,
      @JsonKey(name: 'can_register') bool canRegister,
      @JsonKey(name: 'formatted_phone') String formattedPhone});
}

/// @nodoc
class __$$PhoneCheckResponseImplCopyWithImpl<$Res>
    extends _$PhoneCheckResponseCopyWithImpl<$Res, _$PhoneCheckResponseImpl>
    implements _$$PhoneCheckResponseImplCopyWith<$Res> {
  __$$PhoneCheckResponseImplCopyWithImpl(_$PhoneCheckResponseImpl _value,
      $Res Function(_$PhoneCheckResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exists = null,
    Object? canRegister = null,
    Object? formattedPhone = null,
  }) {
    return _then(_$PhoneCheckResponseImpl(
      exists: null == exists
          ? _value.exists
          : exists // ignore: cast_nullable_to_non_nullable
              as bool,
      canRegister: null == canRegister
          ? _value.canRegister
          : canRegister // ignore: cast_nullable_to_non_nullable
              as bool,
      formattedPhone: null == formattedPhone
          ? _value.formattedPhone
          : formattedPhone // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PhoneCheckResponseImpl implements _PhoneCheckResponse {
  const _$PhoneCheckResponseImpl(
      {required this.exists,
      @JsonKey(name: 'can_register') required this.canRegister,
      @JsonKey(name: 'formatted_phone') required this.formattedPhone});

  factory _$PhoneCheckResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$PhoneCheckResponseImplFromJson(json);

  @override
  final bool exists;
  @override
  @JsonKey(name: 'can_register')
  final bool canRegister;
  @override
  @JsonKey(name: 'formatted_phone')
  final String formattedPhone;

  @override
  String toString() {
    return 'PhoneCheckResponse(exists: $exists, canRegister: $canRegister, formattedPhone: $formattedPhone)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PhoneCheckResponseImpl &&
            (identical(other.exists, exists) || other.exists == exists) &&
            (identical(other.canRegister, canRegister) ||
                other.canRegister == canRegister) &&
            (identical(other.formattedPhone, formattedPhone) ||
                other.formattedPhone == formattedPhone));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, exists, canRegister, formattedPhone);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PhoneCheckResponseImplCopyWith<_$PhoneCheckResponseImpl> get copyWith =>
      __$$PhoneCheckResponseImplCopyWithImpl<_$PhoneCheckResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PhoneCheckResponseImplToJson(
      this,
    );
  }
}

abstract class _PhoneCheckResponse implements PhoneCheckResponse {
  const factory _PhoneCheckResponse(
      {required final bool exists,
      @JsonKey(name: 'can_register') required final bool canRegister,
      @JsonKey(name: 'formatted_phone')
      required final String formattedPhone}) = _$PhoneCheckResponseImpl;

  factory _PhoneCheckResponse.fromJson(Map<String, dynamic> json) =
      _$PhoneCheckResponseImpl.fromJson;

  @override
  bool get exists;
  @override
  @JsonKey(name: 'can_register')
  bool get canRegister;
  @override
  @JsonKey(name: 'formatted_phone')
  String get formattedPhone;
  @override
  @JsonKey(ignore: true)
  _$$PhoneCheckResponseImplCopyWith<_$PhoneCheckResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OTPSendRequest _$OTPSendRequestFromJson(Map<String, dynamic> json) {
  return _OTPSendRequest.fromJson(json);
}

/// @nodoc
mixin _$OTPSendRequest {
  String get phone => throw _privateConstructorUsedError;
  String get purpose => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OTPSendRequestCopyWith<OTPSendRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OTPSendRequestCopyWith<$Res> {
  factory $OTPSendRequestCopyWith(
          OTPSendRequest value, $Res Function(OTPSendRequest) then) =
      _$OTPSendRequestCopyWithImpl<$Res, OTPSendRequest>;
  @useResult
  $Res call({String phone, String purpose});
}

/// @nodoc
class _$OTPSendRequestCopyWithImpl<$Res, $Val extends OTPSendRequest>
    implements $OTPSendRequestCopyWith<$Res> {
  _$OTPSendRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? purpose = null,
  }) {
    return _then(_value.copyWith(
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      purpose: null == purpose
          ? _value.purpose
          : purpose // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OTPSendRequestImplCopyWith<$Res>
    implements $OTPSendRequestCopyWith<$Res> {
  factory _$$OTPSendRequestImplCopyWith(_$OTPSendRequestImpl value,
          $Res Function(_$OTPSendRequestImpl) then) =
      __$$OTPSendRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String phone, String purpose});
}

/// @nodoc
class __$$OTPSendRequestImplCopyWithImpl<$Res>
    extends _$OTPSendRequestCopyWithImpl<$Res, _$OTPSendRequestImpl>
    implements _$$OTPSendRequestImplCopyWith<$Res> {
  __$$OTPSendRequestImplCopyWithImpl(
      _$OTPSendRequestImpl _value, $Res Function(_$OTPSendRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? purpose = null,
  }) {
    return _then(_$OTPSendRequestImpl(
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      purpose: null == purpose
          ? _value.purpose
          : purpose // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OTPSendRequestImpl implements _OTPSendRequest {
  const _$OTPSendRequestImpl(
      {required this.phone, this.purpose = 'registration'});

  factory _$OTPSendRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$OTPSendRequestImplFromJson(json);

  @override
  final String phone;
  @override
  @JsonKey()
  final String purpose;

  @override
  String toString() {
    return 'OTPSendRequest(phone: $phone, purpose: $purpose)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OTPSendRequestImpl &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.purpose, purpose) || other.purpose == purpose));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, phone, purpose);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OTPSendRequestImplCopyWith<_$OTPSendRequestImpl> get copyWith =>
      __$$OTPSendRequestImplCopyWithImpl<_$OTPSendRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OTPSendRequestImplToJson(
      this,
    );
  }
}

abstract class _OTPSendRequest implements OTPSendRequest {
  const factory _OTPSendRequest(
      {required final String phone,
      final String purpose}) = _$OTPSendRequestImpl;

  factory _OTPSendRequest.fromJson(Map<String, dynamic> json) =
      _$OTPSendRequestImpl.fromJson;

  @override
  String get phone;
  @override
  String get purpose;
  @override
  @JsonKey(ignore: true)
  _$$OTPSendRequestImplCopyWith<_$OTPSendRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OTPSendResponse _$OTPSendResponseFromJson(Map<String, dynamic> json) {
  return _OTPSendResponse.fromJson(json);
}

/// @nodoc
mixin _$OTPSendResponse {
  @JsonKey(name: 'otp_id')
  String get otpId => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_at')
  DateTime get expiresAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'retry_after')
  int get retryAfter => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OTPSendResponseCopyWith<OTPSendResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OTPSendResponseCopyWith<$Res> {
  factory $OTPSendResponseCopyWith(
          OTPSendResponse value, $Res Function(OTPSendResponse) then) =
      _$OTPSendResponseCopyWithImpl<$Res, OTPSendResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'otp_id') String otpId,
      @JsonKey(name: 'expires_at') DateTime expiresAt,
      @JsonKey(name: 'retry_after') int retryAfter});
}

/// @nodoc
class _$OTPSendResponseCopyWithImpl<$Res, $Val extends OTPSendResponse>
    implements $OTPSendResponseCopyWith<$Res> {
  _$OTPSendResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otpId = null,
    Object? expiresAt = null,
    Object? retryAfter = null,
  }) {
    return _then(_value.copyWith(
      otpId: null == otpId
          ? _value.otpId
          : otpId // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      retryAfter: null == retryAfter
          ? _value.retryAfter
          : retryAfter // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OTPSendResponseImplCopyWith<$Res>
    implements $OTPSendResponseCopyWith<$Res> {
  factory _$$OTPSendResponseImplCopyWith(_$OTPSendResponseImpl value,
          $Res Function(_$OTPSendResponseImpl) then) =
      __$$OTPSendResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'otp_id') String otpId,
      @JsonKey(name: 'expires_at') DateTime expiresAt,
      @JsonKey(name: 'retry_after') int retryAfter});
}

/// @nodoc
class __$$OTPSendResponseImplCopyWithImpl<$Res>
    extends _$OTPSendResponseCopyWithImpl<$Res, _$OTPSendResponseImpl>
    implements _$$OTPSendResponseImplCopyWith<$Res> {
  __$$OTPSendResponseImplCopyWithImpl(
      _$OTPSendResponseImpl _value, $Res Function(_$OTPSendResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otpId = null,
    Object? expiresAt = null,
    Object? retryAfter = null,
  }) {
    return _then(_$OTPSendResponseImpl(
      otpId: null == otpId
          ? _value.otpId
          : otpId // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      retryAfter: null == retryAfter
          ? _value.retryAfter
          : retryAfter // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OTPSendResponseImpl extends _OTPSendResponse {
  const _$OTPSendResponseImpl(
      {@JsonKey(name: 'otp_id') required this.otpId,
      @JsonKey(name: 'expires_at') required this.expiresAt,
      @JsonKey(name: 'retry_after') this.retryAfter = 60})
      : super._();

  factory _$OTPSendResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$OTPSendResponseImplFromJson(json);

  @override
  @JsonKey(name: 'otp_id')
  final String otpId;
  @override
  @JsonKey(name: 'expires_at')
  final DateTime expiresAt;
  @override
  @JsonKey(name: 'retry_after')
  final int retryAfter;

  @override
  String toString() {
    return 'OTPSendResponse(otpId: $otpId, expiresAt: $expiresAt, retryAfter: $retryAfter)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OTPSendResponseImpl &&
            (identical(other.otpId, otpId) || other.otpId == otpId) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.retryAfter, retryAfter) ||
                other.retryAfter == retryAfter));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, otpId, expiresAt, retryAfter);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OTPSendResponseImplCopyWith<_$OTPSendResponseImpl> get copyWith =>
      __$$OTPSendResponseImplCopyWithImpl<_$OTPSendResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OTPSendResponseImplToJson(
      this,
    );
  }
}

abstract class _OTPSendResponse extends OTPSendResponse {
  const factory _OTPSendResponse(
          {@JsonKey(name: 'otp_id') required final String otpId,
          @JsonKey(name: 'expires_at') required final DateTime expiresAt,
          @JsonKey(name: 'retry_after') final int retryAfter}) =
      _$OTPSendResponseImpl;
  const _OTPSendResponse._() : super._();

  factory _OTPSendResponse.fromJson(Map<String, dynamic> json) =
      _$OTPSendResponseImpl.fromJson;

  @override
  @JsonKey(name: 'otp_id')
  String get otpId;
  @override
  @JsonKey(name: 'expires_at')
  DateTime get expiresAt;
  @override
  @JsonKey(name: 'retry_after')
  int get retryAfter;
  @override
  @JsonKey(ignore: true)
  _$$OTPSendResponseImplCopyWith<_$OTPSendResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OTPVerifyRequest _$OTPVerifyRequestFromJson(Map<String, dynamic> json) {
  return _OTPVerifyRequest.fromJson(json);
}

/// @nodoc
mixin _$OTPVerifyRequest {
  @JsonKey(name: 'otp_id')
  String get otpId => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OTPVerifyRequestCopyWith<OTPVerifyRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OTPVerifyRequestCopyWith<$Res> {
  factory $OTPVerifyRequestCopyWith(
          OTPVerifyRequest value, $Res Function(OTPVerifyRequest) then) =
      _$OTPVerifyRequestCopyWithImpl<$Res, OTPVerifyRequest>;
  @useResult
  $Res call({@JsonKey(name: 'otp_id') String otpId, String code});
}

/// @nodoc
class _$OTPVerifyRequestCopyWithImpl<$Res, $Val extends OTPVerifyRequest>
    implements $OTPVerifyRequestCopyWith<$Res> {
  _$OTPVerifyRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otpId = null,
    Object? code = null,
  }) {
    return _then(_value.copyWith(
      otpId: null == otpId
          ? _value.otpId
          : otpId // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OTPVerifyRequestImplCopyWith<$Res>
    implements $OTPVerifyRequestCopyWith<$Res> {
  factory _$$OTPVerifyRequestImplCopyWith(_$OTPVerifyRequestImpl value,
          $Res Function(_$OTPVerifyRequestImpl) then) =
      __$$OTPVerifyRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'otp_id') String otpId, String code});
}

/// @nodoc
class __$$OTPVerifyRequestImplCopyWithImpl<$Res>
    extends _$OTPVerifyRequestCopyWithImpl<$Res, _$OTPVerifyRequestImpl>
    implements _$$OTPVerifyRequestImplCopyWith<$Res> {
  __$$OTPVerifyRequestImplCopyWithImpl(_$OTPVerifyRequestImpl _value,
      $Res Function(_$OTPVerifyRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otpId = null,
    Object? code = null,
  }) {
    return _then(_$OTPVerifyRequestImpl(
      otpId: null == otpId
          ? _value.otpId
          : otpId // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OTPVerifyRequestImpl implements _OTPVerifyRequest {
  const _$OTPVerifyRequestImpl(
      {@JsonKey(name: 'otp_id') required this.otpId, required this.code});

  factory _$OTPVerifyRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$OTPVerifyRequestImplFromJson(json);

  @override
  @JsonKey(name: 'otp_id')
  final String otpId;
  @override
  final String code;

  @override
  String toString() {
    return 'OTPVerifyRequest(otpId: $otpId, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OTPVerifyRequestImpl &&
            (identical(other.otpId, otpId) || other.otpId == otpId) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, otpId, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OTPVerifyRequestImplCopyWith<_$OTPVerifyRequestImpl> get copyWith =>
      __$$OTPVerifyRequestImplCopyWithImpl<_$OTPVerifyRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OTPVerifyRequestImplToJson(
      this,
    );
  }
}

abstract class _OTPVerifyRequest implements OTPVerifyRequest {
  const factory _OTPVerifyRequest(
      {@JsonKey(name: 'otp_id') required final String otpId,
      required final String code}) = _$OTPVerifyRequestImpl;

  factory _OTPVerifyRequest.fromJson(Map<String, dynamic> json) =
      _$OTPVerifyRequestImpl.fromJson;

  @override
  @JsonKey(name: 'otp_id')
  String get otpId;
  @override
  String get code;
  @override
  @JsonKey(ignore: true)
  _$$OTPVerifyRequestImplCopyWith<_$OTPVerifyRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OTPVerifyResponse _$OTPVerifyResponseFromJson(Map<String, dynamic> json) {
  return _OTPVerifyResponse.fromJson(json);
}

/// @nodoc
mixin _$OTPVerifyResponse {
  bool get verified => throw _privateConstructorUsedError;
  @JsonKey(name: 'phone_token')
  String get phoneToken => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OTPVerifyResponseCopyWith<OTPVerifyResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OTPVerifyResponseCopyWith<$Res> {
  factory $OTPVerifyResponseCopyWith(
          OTPVerifyResponse value, $Res Function(OTPVerifyResponse) then) =
      _$OTPVerifyResponseCopyWithImpl<$Res, OTPVerifyResponse>;
  @useResult
  $Res call({bool verified, @JsonKey(name: 'phone_token') String phoneToken});
}

/// @nodoc
class _$OTPVerifyResponseCopyWithImpl<$Res, $Val extends OTPVerifyResponse>
    implements $OTPVerifyResponseCopyWith<$Res> {
  _$OTPVerifyResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? verified = null,
    Object? phoneToken = null,
  }) {
    return _then(_value.copyWith(
      verified: null == verified
          ? _value.verified
          : verified // ignore: cast_nullable_to_non_nullable
              as bool,
      phoneToken: null == phoneToken
          ? _value.phoneToken
          : phoneToken // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OTPVerifyResponseImplCopyWith<$Res>
    implements $OTPVerifyResponseCopyWith<$Res> {
  factory _$$OTPVerifyResponseImplCopyWith(_$OTPVerifyResponseImpl value,
          $Res Function(_$OTPVerifyResponseImpl) then) =
      __$$OTPVerifyResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool verified, @JsonKey(name: 'phone_token') String phoneToken});
}

/// @nodoc
class __$$OTPVerifyResponseImplCopyWithImpl<$Res>
    extends _$OTPVerifyResponseCopyWithImpl<$Res, _$OTPVerifyResponseImpl>
    implements _$$OTPVerifyResponseImplCopyWith<$Res> {
  __$$OTPVerifyResponseImplCopyWithImpl(_$OTPVerifyResponseImpl _value,
      $Res Function(_$OTPVerifyResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? verified = null,
    Object? phoneToken = null,
  }) {
    return _then(_$OTPVerifyResponseImpl(
      verified: null == verified
          ? _value.verified
          : verified // ignore: cast_nullable_to_non_nullable
              as bool,
      phoneToken: null == phoneToken
          ? _value.phoneToken
          : phoneToken // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OTPVerifyResponseImpl implements _OTPVerifyResponse {
  const _$OTPVerifyResponseImpl(
      {required this.verified,
      @JsonKey(name: 'phone_token') required this.phoneToken});

  factory _$OTPVerifyResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$OTPVerifyResponseImplFromJson(json);

  @override
  final bool verified;
  @override
  @JsonKey(name: 'phone_token')
  final String phoneToken;

  @override
  String toString() {
    return 'OTPVerifyResponse(verified: $verified, phoneToken: $phoneToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OTPVerifyResponseImpl &&
            (identical(other.verified, verified) ||
                other.verified == verified) &&
            (identical(other.phoneToken, phoneToken) ||
                other.phoneToken == phoneToken));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, verified, phoneToken);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OTPVerifyResponseImplCopyWith<_$OTPVerifyResponseImpl> get copyWith =>
      __$$OTPVerifyResponseImplCopyWithImpl<_$OTPVerifyResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OTPVerifyResponseImplToJson(
      this,
    );
  }
}

abstract class _OTPVerifyResponse implements OTPVerifyResponse {
  const factory _OTPVerifyResponse(
          {required final bool verified,
          @JsonKey(name: 'phone_token') required final String phoneToken}) =
      _$OTPVerifyResponseImpl;

  factory _OTPVerifyResponse.fromJson(Map<String, dynamic> json) =
      _$OTPVerifyResponseImpl.fromJson;

  @override
  bool get verified;
  @override
  @JsonKey(name: 'phone_token')
  String get phoneToken;
  @override
  @JsonKey(ignore: true)
  _$$OTPVerifyResponseImplCopyWith<_$OTPVerifyResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PhoneRegisterRequest _$PhoneRegisterRequestFromJson(Map<String, dynamic> json) {
  return _PhoneRegisterRequest.fromJson(json);
}

/// @nodoc
mixin _$PhoneRegisterRequest {
  @JsonKey(name: 'phone_token')
  String get phoneToken => throw _privateConstructorUsedError;
  @JsonKey(name: 'first_name')
  String get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_name')
  String get lastName => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String get pin => throw _privateConstructorUsedError;
  @JsonKey(name: 'country_code')
  String get countryCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'preferred_language')
  String get preferredLanguage => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PhoneRegisterRequestCopyWith<PhoneRegisterRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PhoneRegisterRequestCopyWith<$Res> {
  factory $PhoneRegisterRequestCopyWith(PhoneRegisterRequest value,
          $Res Function(PhoneRegisterRequest) then) =
      _$PhoneRegisterRequestCopyWithImpl<$Res, PhoneRegisterRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'phone_token') String phoneToken,
      @JsonKey(name: 'first_name') String firstName,
      @JsonKey(name: 'last_name') String lastName,
      String? email,
      String pin,
      @JsonKey(name: 'country_code') String countryCode,
      @JsonKey(name: 'preferred_language') String preferredLanguage});
}

/// @nodoc
class _$PhoneRegisterRequestCopyWithImpl<$Res,
        $Val extends PhoneRegisterRequest>
    implements $PhoneRegisterRequestCopyWith<$Res> {
  _$PhoneRegisterRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneToken = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? email = freezed,
    Object? pin = null,
    Object? countryCode = null,
    Object? preferredLanguage = null,
  }) {
    return _then(_value.copyWith(
      phoneToken: null == phoneToken
          ? _value.phoneToken
          : phoneToken // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      pin: null == pin
          ? _value.pin
          : pin // ignore: cast_nullable_to_non_nullable
              as String,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      preferredLanguage: null == preferredLanguage
          ? _value.preferredLanguage
          : preferredLanguage // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PhoneRegisterRequestImplCopyWith<$Res>
    implements $PhoneRegisterRequestCopyWith<$Res> {
  factory _$$PhoneRegisterRequestImplCopyWith(_$PhoneRegisterRequestImpl value,
          $Res Function(_$PhoneRegisterRequestImpl) then) =
      __$$PhoneRegisterRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'phone_token') String phoneToken,
      @JsonKey(name: 'first_name') String firstName,
      @JsonKey(name: 'last_name') String lastName,
      String? email,
      String pin,
      @JsonKey(name: 'country_code') String countryCode,
      @JsonKey(name: 'preferred_language') String preferredLanguage});
}

/// @nodoc
class __$$PhoneRegisterRequestImplCopyWithImpl<$Res>
    extends _$PhoneRegisterRequestCopyWithImpl<$Res, _$PhoneRegisterRequestImpl>
    implements _$$PhoneRegisterRequestImplCopyWith<$Res> {
  __$$PhoneRegisterRequestImplCopyWithImpl(_$PhoneRegisterRequestImpl _value,
      $Res Function(_$PhoneRegisterRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneToken = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? email = freezed,
    Object? pin = null,
    Object? countryCode = null,
    Object? preferredLanguage = null,
  }) {
    return _then(_$PhoneRegisterRequestImpl(
      phoneToken: null == phoneToken
          ? _value.phoneToken
          : phoneToken // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      pin: null == pin
          ? _value.pin
          : pin // ignore: cast_nullable_to_non_nullable
              as String,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      preferredLanguage: null == preferredLanguage
          ? _value.preferredLanguage
          : preferredLanguage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PhoneRegisterRequestImpl implements _PhoneRegisterRequest {
  const _$PhoneRegisterRequestImpl(
      {@JsonKey(name: 'phone_token') required this.phoneToken,
      @JsonKey(name: 'first_name') required this.firstName,
      @JsonKey(name: 'last_name') required this.lastName,
      this.email,
      required this.pin,
      @JsonKey(name: 'country_code') required this.countryCode,
      @JsonKey(name: 'preferred_language') this.preferredLanguage = 'fr'});

  factory _$PhoneRegisterRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$PhoneRegisterRequestImplFromJson(json);

  @override
  @JsonKey(name: 'phone_token')
  final String phoneToken;
  @override
  @JsonKey(name: 'first_name')
  final String firstName;
  @override
  @JsonKey(name: 'last_name')
  final String lastName;
  @override
  final String? email;
  @override
  final String pin;
  @override
  @JsonKey(name: 'country_code')
  final String countryCode;
  @override
  @JsonKey(name: 'preferred_language')
  final String preferredLanguage;

  @override
  String toString() {
    return 'PhoneRegisterRequest(phoneToken: $phoneToken, firstName: $firstName, lastName: $lastName, email: $email, pin: $pin, countryCode: $countryCode, preferredLanguage: $preferredLanguage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PhoneRegisterRequestImpl &&
            (identical(other.phoneToken, phoneToken) ||
                other.phoneToken == phoneToken) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.pin, pin) || other.pin == pin) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.preferredLanguage, preferredLanguage) ||
                other.preferredLanguage == preferredLanguage));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, phoneToken, firstName, lastName,
      email, pin, countryCode, preferredLanguage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PhoneRegisterRequestImplCopyWith<_$PhoneRegisterRequestImpl>
      get copyWith =>
          __$$PhoneRegisterRequestImplCopyWithImpl<_$PhoneRegisterRequestImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PhoneRegisterRequestImplToJson(
      this,
    );
  }
}

abstract class _PhoneRegisterRequest implements PhoneRegisterRequest {
  const factory _PhoneRegisterRequest(
      {@JsonKey(name: 'phone_token') required final String phoneToken,
      @JsonKey(name: 'first_name') required final String firstName,
      @JsonKey(name: 'last_name') required final String lastName,
      final String? email,
      required final String pin,
      @JsonKey(name: 'country_code') required final String countryCode,
      @JsonKey(name: 'preferred_language')
      final String preferredLanguage}) = _$PhoneRegisterRequestImpl;

  factory _PhoneRegisterRequest.fromJson(Map<String, dynamic> json) =
      _$PhoneRegisterRequestImpl.fromJson;

  @override
  @JsonKey(name: 'phone_token')
  String get phoneToken;
  @override
  @JsonKey(name: 'first_name')
  String get firstName;
  @override
  @JsonKey(name: 'last_name')
  String get lastName;
  @override
  String? get email;
  @override
  String get pin;
  @override
  @JsonKey(name: 'country_code')
  String get countryCode;
  @override
  @JsonKey(name: 'preferred_language')
  String get preferredLanguage;
  @override
  @JsonKey(ignore: true)
  _$$PhoneRegisterRequestImplCopyWith<_$PhoneRegisterRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PhoneRegisterResponse _$PhoneRegisterResponseFromJson(
    Map<String, dynamic> json) {
  return _PhoneRegisterResponse.fromJson(json);
}

/// @nodoc
mixin _$PhoneRegisterResponse {
  UserPhoneModel get user => throw _privateConstructorUsedError;
  TokenResponse get tokens => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PhoneRegisterResponseCopyWith<PhoneRegisterResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PhoneRegisterResponseCopyWith<$Res> {
  factory $PhoneRegisterResponseCopyWith(PhoneRegisterResponse value,
          $Res Function(PhoneRegisterResponse) then) =
      _$PhoneRegisterResponseCopyWithImpl<$Res, PhoneRegisterResponse>;
  @useResult
  $Res call({UserPhoneModel user, TokenResponse tokens});

  $UserPhoneModelCopyWith<$Res> get user;
  $TokenResponseCopyWith<$Res> get tokens;
}

/// @nodoc
class _$PhoneRegisterResponseCopyWithImpl<$Res,
        $Val extends PhoneRegisterResponse>
    implements $PhoneRegisterResponseCopyWith<$Res> {
  _$PhoneRegisterResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? tokens = null,
  }) {
    return _then(_value.copyWith(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserPhoneModel,
      tokens: null == tokens
          ? _value.tokens
          : tokens // ignore: cast_nullable_to_non_nullable
              as TokenResponse,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserPhoneModelCopyWith<$Res> get user {
    return $UserPhoneModelCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $TokenResponseCopyWith<$Res> get tokens {
    return $TokenResponseCopyWith<$Res>(_value.tokens, (value) {
      return _then(_value.copyWith(tokens: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PhoneRegisterResponseImplCopyWith<$Res>
    implements $PhoneRegisterResponseCopyWith<$Res> {
  factory _$$PhoneRegisterResponseImplCopyWith(
          _$PhoneRegisterResponseImpl value,
          $Res Function(_$PhoneRegisterResponseImpl) then) =
      __$$PhoneRegisterResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({UserPhoneModel user, TokenResponse tokens});

  @override
  $UserPhoneModelCopyWith<$Res> get user;
  @override
  $TokenResponseCopyWith<$Res> get tokens;
}

/// @nodoc
class __$$PhoneRegisterResponseImplCopyWithImpl<$Res>
    extends _$PhoneRegisterResponseCopyWithImpl<$Res,
        _$PhoneRegisterResponseImpl>
    implements _$$PhoneRegisterResponseImplCopyWith<$Res> {
  __$$PhoneRegisterResponseImplCopyWithImpl(_$PhoneRegisterResponseImpl _value,
      $Res Function(_$PhoneRegisterResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? tokens = null,
  }) {
    return _then(_$PhoneRegisterResponseImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserPhoneModel,
      tokens: null == tokens
          ? _value.tokens
          : tokens // ignore: cast_nullable_to_non_nullable
              as TokenResponse,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PhoneRegisterResponseImpl implements _PhoneRegisterResponse {
  const _$PhoneRegisterResponseImpl({required this.user, required this.tokens});

  factory _$PhoneRegisterResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$PhoneRegisterResponseImplFromJson(json);

  @override
  final UserPhoneModel user;
  @override
  final TokenResponse tokens;

  @override
  String toString() {
    return 'PhoneRegisterResponse(user: $user, tokens: $tokens)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PhoneRegisterResponseImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.tokens, tokens) || other.tokens == tokens));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, user, tokens);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PhoneRegisterResponseImplCopyWith<_$PhoneRegisterResponseImpl>
      get copyWith => __$$PhoneRegisterResponseImplCopyWithImpl<
          _$PhoneRegisterResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PhoneRegisterResponseImplToJson(
      this,
    );
  }
}

abstract class _PhoneRegisterResponse implements PhoneRegisterResponse {
  const factory _PhoneRegisterResponse(
      {required final UserPhoneModel user,
      required final TokenResponse tokens}) = _$PhoneRegisterResponseImpl;

  factory _PhoneRegisterResponse.fromJson(Map<String, dynamic> json) =
      _$PhoneRegisterResponseImpl.fromJson;

  @override
  UserPhoneModel get user;
  @override
  TokenResponse get tokens;
  @override
  @JsonKey(ignore: true)
  _$$PhoneRegisterResponseImplCopyWith<_$PhoneRegisterResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PhoneLoginRequest _$PhoneLoginRequestFromJson(Map<String, dynamic> json) {
  return _PhoneLoginRequest.fromJson(json);
}

/// @nodoc
mixin _$PhoneLoginRequest {
  String get phone => throw _privateConstructorUsedError;
  String get pin => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PhoneLoginRequestCopyWith<PhoneLoginRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PhoneLoginRequestCopyWith<$Res> {
  factory $PhoneLoginRequestCopyWith(
          PhoneLoginRequest value, $Res Function(PhoneLoginRequest) then) =
      _$PhoneLoginRequestCopyWithImpl<$Res, PhoneLoginRequest>;
  @useResult
  $Res call({String phone, String pin});
}

/// @nodoc
class _$PhoneLoginRequestCopyWithImpl<$Res, $Val extends PhoneLoginRequest>
    implements $PhoneLoginRequestCopyWith<$Res> {
  _$PhoneLoginRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? pin = null,
  }) {
    return _then(_value.copyWith(
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      pin: null == pin
          ? _value.pin
          : pin // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PhoneLoginRequestImplCopyWith<$Res>
    implements $PhoneLoginRequestCopyWith<$Res> {
  factory _$$PhoneLoginRequestImplCopyWith(_$PhoneLoginRequestImpl value,
          $Res Function(_$PhoneLoginRequestImpl) then) =
      __$$PhoneLoginRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String phone, String pin});
}

/// @nodoc
class __$$PhoneLoginRequestImplCopyWithImpl<$Res>
    extends _$PhoneLoginRequestCopyWithImpl<$Res, _$PhoneLoginRequestImpl>
    implements _$$PhoneLoginRequestImplCopyWith<$Res> {
  __$$PhoneLoginRequestImplCopyWithImpl(_$PhoneLoginRequestImpl _value,
      $Res Function(_$PhoneLoginRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? pin = null,
  }) {
    return _then(_$PhoneLoginRequestImpl(
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      pin: null == pin
          ? _value.pin
          : pin // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PhoneLoginRequestImpl implements _PhoneLoginRequest {
  const _$PhoneLoginRequestImpl({required this.phone, required this.pin});

  factory _$PhoneLoginRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$PhoneLoginRequestImplFromJson(json);

  @override
  final String phone;
  @override
  final String pin;

  @override
  String toString() {
    return 'PhoneLoginRequest(phone: $phone, pin: $pin)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PhoneLoginRequestImpl &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.pin, pin) || other.pin == pin));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, phone, pin);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PhoneLoginRequestImplCopyWith<_$PhoneLoginRequestImpl> get copyWith =>
      __$$PhoneLoginRequestImplCopyWithImpl<_$PhoneLoginRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PhoneLoginRequestImplToJson(
      this,
    );
  }
}

abstract class _PhoneLoginRequest implements PhoneLoginRequest {
  const factory _PhoneLoginRequest(
      {required final String phone,
      required final String pin}) = _$PhoneLoginRequestImpl;

  factory _PhoneLoginRequest.fromJson(Map<String, dynamic> json) =
      _$PhoneLoginRequestImpl.fromJson;

  @override
  String get phone;
  @override
  String get pin;
  @override
  @JsonKey(ignore: true)
  _$$PhoneLoginRequestImplCopyWith<_$PhoneLoginRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PhoneLoginResponse _$PhoneLoginResponseFromJson(Map<String, dynamic> json) {
  return _PhoneLoginResponse.fromJson(json);
}

/// @nodoc
mixin _$PhoneLoginResponse {
  UserPhoneModel get user => throw _privateConstructorUsedError;
  TokenResponse get tokens => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PhoneLoginResponseCopyWith<PhoneLoginResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PhoneLoginResponseCopyWith<$Res> {
  factory $PhoneLoginResponseCopyWith(
          PhoneLoginResponse value, $Res Function(PhoneLoginResponse) then) =
      _$PhoneLoginResponseCopyWithImpl<$Res, PhoneLoginResponse>;
  @useResult
  $Res call({UserPhoneModel user, TokenResponse tokens});

  $UserPhoneModelCopyWith<$Res> get user;
  $TokenResponseCopyWith<$Res> get tokens;
}

/// @nodoc
class _$PhoneLoginResponseCopyWithImpl<$Res, $Val extends PhoneLoginResponse>
    implements $PhoneLoginResponseCopyWith<$Res> {
  _$PhoneLoginResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? tokens = null,
  }) {
    return _then(_value.copyWith(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserPhoneModel,
      tokens: null == tokens
          ? _value.tokens
          : tokens // ignore: cast_nullable_to_non_nullable
              as TokenResponse,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserPhoneModelCopyWith<$Res> get user {
    return $UserPhoneModelCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $TokenResponseCopyWith<$Res> get tokens {
    return $TokenResponseCopyWith<$Res>(_value.tokens, (value) {
      return _then(_value.copyWith(tokens: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PhoneLoginResponseImplCopyWith<$Res>
    implements $PhoneLoginResponseCopyWith<$Res> {
  factory _$$PhoneLoginResponseImplCopyWith(_$PhoneLoginResponseImpl value,
          $Res Function(_$PhoneLoginResponseImpl) then) =
      __$$PhoneLoginResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({UserPhoneModel user, TokenResponse tokens});

  @override
  $UserPhoneModelCopyWith<$Res> get user;
  @override
  $TokenResponseCopyWith<$Res> get tokens;
}

/// @nodoc
class __$$PhoneLoginResponseImplCopyWithImpl<$Res>
    extends _$PhoneLoginResponseCopyWithImpl<$Res, _$PhoneLoginResponseImpl>
    implements _$$PhoneLoginResponseImplCopyWith<$Res> {
  __$$PhoneLoginResponseImplCopyWithImpl(_$PhoneLoginResponseImpl _value,
      $Res Function(_$PhoneLoginResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? tokens = null,
  }) {
    return _then(_$PhoneLoginResponseImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserPhoneModel,
      tokens: null == tokens
          ? _value.tokens
          : tokens // ignore: cast_nullable_to_non_nullable
              as TokenResponse,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PhoneLoginResponseImpl implements _PhoneLoginResponse {
  const _$PhoneLoginResponseImpl({required this.user, required this.tokens});

  factory _$PhoneLoginResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$PhoneLoginResponseImplFromJson(json);

  @override
  final UserPhoneModel user;
  @override
  final TokenResponse tokens;

  @override
  String toString() {
    return 'PhoneLoginResponse(user: $user, tokens: $tokens)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PhoneLoginResponseImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.tokens, tokens) || other.tokens == tokens));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, user, tokens);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PhoneLoginResponseImplCopyWith<_$PhoneLoginResponseImpl> get copyWith =>
      __$$PhoneLoginResponseImplCopyWithImpl<_$PhoneLoginResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PhoneLoginResponseImplToJson(
      this,
    );
  }
}

abstract class _PhoneLoginResponse implements PhoneLoginResponse {
  const factory _PhoneLoginResponse(
      {required final UserPhoneModel user,
      required final TokenResponse tokens}) = _$PhoneLoginResponseImpl;

  factory _PhoneLoginResponse.fromJson(Map<String, dynamic> json) =
      _$PhoneLoginResponseImpl.fromJson;

  @override
  UserPhoneModel get user;
  @override
  TokenResponse get tokens;
  @override
  @JsonKey(ignore: true)
  _$$PhoneLoginResponseImplCopyWith<_$PhoneLoginResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PINResetRequest _$PINResetRequestFromJson(Map<String, dynamic> json) {
  return _PINResetRequest.fromJson(json);
}

/// @nodoc
mixin _$PINResetRequest {
  String get phone => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PINResetRequestCopyWith<PINResetRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PINResetRequestCopyWith<$Res> {
  factory $PINResetRequestCopyWith(
          PINResetRequest value, $Res Function(PINResetRequest) then) =
      _$PINResetRequestCopyWithImpl<$Res, PINResetRequest>;
  @useResult
  $Res call({String phone});
}

/// @nodoc
class _$PINResetRequestCopyWithImpl<$Res, $Val extends PINResetRequest>
    implements $PINResetRequestCopyWith<$Res> {
  _$PINResetRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
  }) {
    return _then(_value.copyWith(
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PINResetRequestImplCopyWith<$Res>
    implements $PINResetRequestCopyWith<$Res> {
  factory _$$PINResetRequestImplCopyWith(_$PINResetRequestImpl value,
          $Res Function(_$PINResetRequestImpl) then) =
      __$$PINResetRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String phone});
}

/// @nodoc
class __$$PINResetRequestImplCopyWithImpl<$Res>
    extends _$PINResetRequestCopyWithImpl<$Res, _$PINResetRequestImpl>
    implements _$$PINResetRequestImplCopyWith<$Res> {
  __$$PINResetRequestImplCopyWithImpl(
      _$PINResetRequestImpl _value, $Res Function(_$PINResetRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
  }) {
    return _then(_$PINResetRequestImpl(
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PINResetRequestImpl implements _PINResetRequest {
  const _$PINResetRequestImpl({required this.phone});

  factory _$PINResetRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$PINResetRequestImplFromJson(json);

  @override
  final String phone;

  @override
  String toString() {
    return 'PINResetRequest(phone: $phone)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PINResetRequestImpl &&
            (identical(other.phone, phone) || other.phone == phone));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, phone);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PINResetRequestImplCopyWith<_$PINResetRequestImpl> get copyWith =>
      __$$PINResetRequestImplCopyWithImpl<_$PINResetRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PINResetRequestImplToJson(
      this,
    );
  }
}

abstract class _PINResetRequest implements PINResetRequest {
  const factory _PINResetRequest({required final String phone}) =
      _$PINResetRequestImpl;

  factory _PINResetRequest.fromJson(Map<String, dynamic> json) =
      _$PINResetRequestImpl.fromJson;

  @override
  String get phone;
  @override
  @JsonKey(ignore: true)
  _$$PINResetRequestImplCopyWith<_$PINResetRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PINResetConfirmRequest _$PINResetConfirmRequestFromJson(
    Map<String, dynamic> json) {
  return _PINResetConfirmRequest.fromJson(json);
}

/// @nodoc
mixin _$PINResetConfirmRequest {
  @JsonKey(name: 'phone_token')
  String get phoneToken => throw _privateConstructorUsedError;
  @JsonKey(name: 'new_pin')
  String get newPin => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PINResetConfirmRequestCopyWith<PINResetConfirmRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PINResetConfirmRequestCopyWith<$Res> {
  factory $PINResetConfirmRequestCopyWith(PINResetConfirmRequest value,
          $Res Function(PINResetConfirmRequest) then) =
      _$PINResetConfirmRequestCopyWithImpl<$Res, PINResetConfirmRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'phone_token') String phoneToken,
      @JsonKey(name: 'new_pin') String newPin});
}

/// @nodoc
class _$PINResetConfirmRequestCopyWithImpl<$Res,
        $Val extends PINResetConfirmRequest>
    implements $PINResetConfirmRequestCopyWith<$Res> {
  _$PINResetConfirmRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneToken = null,
    Object? newPin = null,
  }) {
    return _then(_value.copyWith(
      phoneToken: null == phoneToken
          ? _value.phoneToken
          : phoneToken // ignore: cast_nullable_to_non_nullable
              as String,
      newPin: null == newPin
          ? _value.newPin
          : newPin // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PINResetConfirmRequestImplCopyWith<$Res>
    implements $PINResetConfirmRequestCopyWith<$Res> {
  factory _$$PINResetConfirmRequestImplCopyWith(
          _$PINResetConfirmRequestImpl value,
          $Res Function(_$PINResetConfirmRequestImpl) then) =
      __$$PINResetConfirmRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'phone_token') String phoneToken,
      @JsonKey(name: 'new_pin') String newPin});
}

/// @nodoc
class __$$PINResetConfirmRequestImplCopyWithImpl<$Res>
    extends _$PINResetConfirmRequestCopyWithImpl<$Res,
        _$PINResetConfirmRequestImpl>
    implements _$$PINResetConfirmRequestImplCopyWith<$Res> {
  __$$PINResetConfirmRequestImplCopyWithImpl(
      _$PINResetConfirmRequestImpl _value,
      $Res Function(_$PINResetConfirmRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneToken = null,
    Object? newPin = null,
  }) {
    return _then(_$PINResetConfirmRequestImpl(
      phoneToken: null == phoneToken
          ? _value.phoneToken
          : phoneToken // ignore: cast_nullable_to_non_nullable
              as String,
      newPin: null == newPin
          ? _value.newPin
          : newPin // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PINResetConfirmRequestImpl implements _PINResetConfirmRequest {
  const _$PINResetConfirmRequestImpl(
      {@JsonKey(name: 'phone_token') required this.phoneToken,
      @JsonKey(name: 'new_pin') required this.newPin});

  factory _$PINResetConfirmRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$PINResetConfirmRequestImplFromJson(json);

  @override
  @JsonKey(name: 'phone_token')
  final String phoneToken;
  @override
  @JsonKey(name: 'new_pin')
  final String newPin;

  @override
  String toString() {
    return 'PINResetConfirmRequest(phoneToken: $phoneToken, newPin: $newPin)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PINResetConfirmRequestImpl &&
            (identical(other.phoneToken, phoneToken) ||
                other.phoneToken == phoneToken) &&
            (identical(other.newPin, newPin) || other.newPin == newPin));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, phoneToken, newPin);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PINResetConfirmRequestImplCopyWith<_$PINResetConfirmRequestImpl>
      get copyWith => __$$PINResetConfirmRequestImplCopyWithImpl<
          _$PINResetConfirmRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PINResetConfirmRequestImplToJson(
      this,
    );
  }
}

abstract class _PINResetConfirmRequest implements PINResetConfirmRequest {
  const factory _PINResetConfirmRequest(
          {@JsonKey(name: 'phone_token') required final String phoneToken,
          @JsonKey(name: 'new_pin') required final String newPin}) =
      _$PINResetConfirmRequestImpl;

  factory _PINResetConfirmRequest.fromJson(Map<String, dynamic> json) =
      _$PINResetConfirmRequestImpl.fromJson;

  @override
  @JsonKey(name: 'phone_token')
  String get phoneToken;
  @override
  @JsonKey(name: 'new_pin')
  String get newPin;
  @override
  @JsonKey(ignore: true)
  _$$PINResetConfirmRequestImplCopyWith<_$PINResetConfirmRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UserPhoneModel _$UserPhoneModelFromJson(Map<String, dynamic> json) {
  return _UserPhoneModel.fromJson(json);
}

/// @nodoc
mixin _$UserPhoneModel {
  String get id => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  @JsonKey(name: 'phone_verified')
  bool get phoneVerified => throw _privateConstructorUsedError;
  @JsonKey(name: 'first_name')
  String get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_name')
  String get lastName => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'email_verified')
  bool get emailVerified => throw _privateConstructorUsedError;
  @JsonKey(name: 'country_code')
  String get countryCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'preferred_language')
  String get preferredLanguage => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_blocked')
  bool get isBlocked => throw _privateConstructorUsedError;
  @JsonKey(name: 'kyc_level')
  int get kycLevel => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserPhoneModelCopyWith<UserPhoneModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserPhoneModelCopyWith<$Res> {
  factory $UserPhoneModelCopyWith(
          UserPhoneModel value, $Res Function(UserPhoneModel) then) =
      _$UserPhoneModelCopyWithImpl<$Res, UserPhoneModel>;
  @useResult
  $Res call(
      {String id,
      String phone,
      @JsonKey(name: 'phone_verified') bool phoneVerified,
      @JsonKey(name: 'first_name') String firstName,
      @JsonKey(name: 'last_name') String lastName,
      String? email,
      @JsonKey(name: 'email_verified') bool emailVerified,
      @JsonKey(name: 'country_code') String countryCode,
      @JsonKey(name: 'preferred_language') String preferredLanguage,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'is_blocked') bool isBlocked,
      @JsonKey(name: 'kyc_level') int kycLevel,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class _$UserPhoneModelCopyWithImpl<$Res, $Val extends UserPhoneModel>
    implements $UserPhoneModelCopyWith<$Res> {
  _$UserPhoneModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? phone = null,
    Object? phoneVerified = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? email = freezed,
    Object? emailVerified = null,
    Object? countryCode = null,
    Object? preferredLanguage = null,
    Object? isActive = null,
    Object? isBlocked = null,
    Object? kycLevel = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      phoneVerified: null == phoneVerified
          ? _value.phoneVerified
          : phoneVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      emailVerified: null == emailVerified
          ? _value.emailVerified
          : emailVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      preferredLanguage: null == preferredLanguage
          ? _value.preferredLanguage
          : preferredLanguage // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isBlocked: null == isBlocked
          ? _value.isBlocked
          : isBlocked // ignore: cast_nullable_to_non_nullable
              as bool,
      kycLevel: null == kycLevel
          ? _value.kycLevel
          : kycLevel // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserPhoneModelImplCopyWith<$Res>
    implements $UserPhoneModelCopyWith<$Res> {
  factory _$$UserPhoneModelImplCopyWith(_$UserPhoneModelImpl value,
          $Res Function(_$UserPhoneModelImpl) then) =
      __$$UserPhoneModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String phone,
      @JsonKey(name: 'phone_verified') bool phoneVerified,
      @JsonKey(name: 'first_name') String firstName,
      @JsonKey(name: 'last_name') String lastName,
      String? email,
      @JsonKey(name: 'email_verified') bool emailVerified,
      @JsonKey(name: 'country_code') String countryCode,
      @JsonKey(name: 'preferred_language') String preferredLanguage,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'is_blocked') bool isBlocked,
      @JsonKey(name: 'kyc_level') int kycLevel,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class __$$UserPhoneModelImplCopyWithImpl<$Res>
    extends _$UserPhoneModelCopyWithImpl<$Res, _$UserPhoneModelImpl>
    implements _$$UserPhoneModelImplCopyWith<$Res> {
  __$$UserPhoneModelImplCopyWithImpl(
      _$UserPhoneModelImpl _value, $Res Function(_$UserPhoneModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? phone = null,
    Object? phoneVerified = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? email = freezed,
    Object? emailVerified = null,
    Object? countryCode = null,
    Object? preferredLanguage = null,
    Object? isActive = null,
    Object? isBlocked = null,
    Object? kycLevel = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$UserPhoneModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      phoneVerified: null == phoneVerified
          ? _value.phoneVerified
          : phoneVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      emailVerified: null == emailVerified
          ? _value.emailVerified
          : emailVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      preferredLanguage: null == preferredLanguage
          ? _value.preferredLanguage
          : preferredLanguage // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isBlocked: null == isBlocked
          ? _value.isBlocked
          : isBlocked // ignore: cast_nullable_to_non_nullable
              as bool,
      kycLevel: null == kycLevel
          ? _value.kycLevel
          : kycLevel // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserPhoneModelImpl extends _UserPhoneModel {
  const _$UserPhoneModelImpl(
      {required this.id,
      required this.phone,
      @JsonKey(name: 'phone_verified') required this.phoneVerified,
      @JsonKey(name: 'first_name') required this.firstName,
      @JsonKey(name: 'last_name') required this.lastName,
      this.email,
      @JsonKey(name: 'email_verified') this.emailVerified = false,
      @JsonKey(name: 'country_code') required this.countryCode,
      @JsonKey(name: 'preferred_language') this.preferredLanguage = 'fr',
      @JsonKey(name: 'is_active') this.isActive = true,
      @JsonKey(name: 'is_blocked') this.isBlocked = false,
      @JsonKey(name: 'kyc_level') this.kycLevel = 0,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt})
      : super._();

  factory _$UserPhoneModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserPhoneModelImplFromJson(json);

  @override
  final String id;
  @override
  final String phone;
  @override
  @JsonKey(name: 'phone_verified')
  final bool phoneVerified;
  @override
  @JsonKey(name: 'first_name')
  final String firstName;
  @override
  @JsonKey(name: 'last_name')
  final String lastName;
  @override
  final String? email;
  @override
  @JsonKey(name: 'email_verified')
  final bool emailVerified;
  @override
  @JsonKey(name: 'country_code')
  final String countryCode;
  @override
  @JsonKey(name: 'preferred_language')
  final String preferredLanguage;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'is_blocked')
  final bool isBlocked;
  @override
  @JsonKey(name: 'kyc_level')
  final int kycLevel;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'UserPhoneModel(id: $id, phone: $phone, phoneVerified: $phoneVerified, firstName: $firstName, lastName: $lastName, email: $email, emailVerified: $emailVerified, countryCode: $countryCode, preferredLanguage: $preferredLanguage, isActive: $isActive, isBlocked: $isBlocked, kycLevel: $kycLevel, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserPhoneModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.phoneVerified, phoneVerified) ||
                other.phoneVerified == phoneVerified) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.emailVerified, emailVerified) ||
                other.emailVerified == emailVerified) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.preferredLanguage, preferredLanguage) ||
                other.preferredLanguage == preferredLanguage) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.isBlocked, isBlocked) ||
                other.isBlocked == isBlocked) &&
            (identical(other.kycLevel, kycLevel) ||
                other.kycLevel == kycLevel) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      phone,
      phoneVerified,
      firstName,
      lastName,
      email,
      emailVerified,
      countryCode,
      preferredLanguage,
      isActive,
      isBlocked,
      kycLevel,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserPhoneModelImplCopyWith<_$UserPhoneModelImpl> get copyWith =>
      __$$UserPhoneModelImplCopyWithImpl<_$UserPhoneModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserPhoneModelImplToJson(
      this,
    );
  }
}

abstract class _UserPhoneModel extends UserPhoneModel {
  const factory _UserPhoneModel(
          {required final String id,
          required final String phone,
          @JsonKey(name: 'phone_verified') required final bool phoneVerified,
          @JsonKey(name: 'first_name') required final String firstName,
          @JsonKey(name: 'last_name') required final String lastName,
          final String? email,
          @JsonKey(name: 'email_verified') final bool emailVerified,
          @JsonKey(name: 'country_code') required final String countryCode,
          @JsonKey(name: 'preferred_language') final String preferredLanguage,
          @JsonKey(name: 'is_active') final bool isActive,
          @JsonKey(name: 'is_blocked') final bool isBlocked,
          @JsonKey(name: 'kyc_level') final int kycLevel,
          @JsonKey(name: 'created_at') required final DateTime createdAt,
          @JsonKey(name: 'updated_at') final DateTime? updatedAt}) =
      _$UserPhoneModelImpl;
  const _UserPhoneModel._() : super._();

  factory _UserPhoneModel.fromJson(Map<String, dynamic> json) =
      _$UserPhoneModelImpl.fromJson;

  @override
  String get id;
  @override
  String get phone;
  @override
  @JsonKey(name: 'phone_verified')
  bool get phoneVerified;
  @override
  @JsonKey(name: 'first_name')
  String get firstName;
  @override
  @JsonKey(name: 'last_name')
  String get lastName;
  @override
  String? get email;
  @override
  @JsonKey(name: 'email_verified')
  bool get emailVerified;
  @override
  @JsonKey(name: 'country_code')
  String get countryCode;
  @override
  @JsonKey(name: 'preferred_language')
  String get preferredLanguage;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;
  @override
  @JsonKey(name: 'is_blocked')
  bool get isBlocked;
  @override
  @JsonKey(name: 'kyc_level')
  int get kycLevel;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$UserPhoneModelImplCopyWith<_$UserPhoneModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TokenResponse _$TokenResponseFromJson(Map<String, dynamic> json) {
  return _TokenResponse.fromJson(json);
}

/// @nodoc
mixin _$TokenResponse {
  @JsonKey(name: 'access_token')
  String get accessToken => throw _privateConstructorUsedError;
  @JsonKey(name: 'refresh_token')
  String get refreshToken => throw _privateConstructorUsedError;
  @JsonKey(name: 'token_type')
  String get tokenType => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_in')
  int get expiresIn => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TokenResponseCopyWith<TokenResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TokenResponseCopyWith<$Res> {
  factory $TokenResponseCopyWith(
          TokenResponse value, $Res Function(TokenResponse) then) =
      _$TokenResponseCopyWithImpl<$Res, TokenResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'access_token') String accessToken,
      @JsonKey(name: 'refresh_token') String refreshToken,
      @JsonKey(name: 'token_type') String tokenType,
      @JsonKey(name: 'expires_in') int expiresIn});
}

/// @nodoc
class _$TokenResponseCopyWithImpl<$Res, $Val extends TokenResponse>
    implements $TokenResponseCopyWith<$Res> {
  _$TokenResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
    Object? refreshToken = null,
    Object? tokenType = null,
    Object? expiresIn = null,
  }) {
    return _then(_value.copyWith(
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: null == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
      tokenType: null == tokenType
          ? _value.tokenType
          : tokenType // ignore: cast_nullable_to_non_nullable
              as String,
      expiresIn: null == expiresIn
          ? _value.expiresIn
          : expiresIn // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TokenResponseImplCopyWith<$Res>
    implements $TokenResponseCopyWith<$Res> {
  factory _$$TokenResponseImplCopyWith(
          _$TokenResponseImpl value, $Res Function(_$TokenResponseImpl) then) =
      __$$TokenResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'access_token') String accessToken,
      @JsonKey(name: 'refresh_token') String refreshToken,
      @JsonKey(name: 'token_type') String tokenType,
      @JsonKey(name: 'expires_in') int expiresIn});
}

/// @nodoc
class __$$TokenResponseImplCopyWithImpl<$Res>
    extends _$TokenResponseCopyWithImpl<$Res, _$TokenResponseImpl>
    implements _$$TokenResponseImplCopyWith<$Res> {
  __$$TokenResponseImplCopyWithImpl(
      _$TokenResponseImpl _value, $Res Function(_$TokenResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
    Object? refreshToken = null,
    Object? tokenType = null,
    Object? expiresIn = null,
  }) {
    return _then(_$TokenResponseImpl(
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: null == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
      tokenType: null == tokenType
          ? _value.tokenType
          : tokenType // ignore: cast_nullable_to_non_nullable
              as String,
      expiresIn: null == expiresIn
          ? _value.expiresIn
          : expiresIn // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TokenResponseImpl extends _TokenResponse {
  const _$TokenResponseImpl(
      {@JsonKey(name: 'access_token') required this.accessToken,
      @JsonKey(name: 'refresh_token') required this.refreshToken,
      @JsonKey(name: 'token_type') this.tokenType = 'bearer',
      @JsonKey(name: 'expires_in') required this.expiresIn})
      : super._();

  factory _$TokenResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TokenResponseImplFromJson(json);

  @override
  @JsonKey(name: 'access_token')
  final String accessToken;
  @override
  @JsonKey(name: 'refresh_token')
  final String refreshToken;
  @override
  @JsonKey(name: 'token_type')
  final String tokenType;
  @override
  @JsonKey(name: 'expires_in')
  final int expiresIn;

  @override
  String toString() {
    return 'TokenResponse(accessToken: $accessToken, refreshToken: $refreshToken, tokenType: $tokenType, expiresIn: $expiresIn)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TokenResponseImpl &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.tokenType, tokenType) ||
                other.tokenType == tokenType) &&
            (identical(other.expiresIn, expiresIn) ||
                other.expiresIn == expiresIn));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, accessToken, refreshToken, tokenType, expiresIn);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TokenResponseImplCopyWith<_$TokenResponseImpl> get copyWith =>
      __$$TokenResponseImplCopyWithImpl<_$TokenResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TokenResponseImplToJson(
      this,
    );
  }
}

abstract class _TokenResponse extends TokenResponse {
  const factory _TokenResponse(
          {@JsonKey(name: 'access_token') required final String accessToken,
          @JsonKey(name: 'refresh_token') required final String refreshToken,
          @JsonKey(name: 'token_type') final String tokenType,
          @JsonKey(name: 'expires_in') required final int expiresIn}) =
      _$TokenResponseImpl;
  const _TokenResponse._() : super._();

  factory _TokenResponse.fromJson(Map<String, dynamic> json) =
      _$TokenResponseImpl.fromJson;

  @override
  @JsonKey(name: 'access_token')
  String get accessToken;
  @override
  @JsonKey(name: 'refresh_token')
  String get refreshToken;
  @override
  @JsonKey(name: 'token_type')
  String get tokenType;
  @override
  @JsonKey(name: 'expires_in')
  int get expiresIn;
  @override
  @JsonKey(ignore: true)
  _$$TokenResponseImplCopyWith<_$TokenResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$RegistrationFlowState {
// Écran 1: Pays
  String? get selectedCountryCode =>
      throw _privateConstructorUsedError; // Écran 2: Téléphone
  String? get phone => throw _privateConstructorUsedError;
  String? get formattedPhone =>
      throw _privateConstructorUsedError; // Écran 3: OTP
  String? get otpId => throw _privateConstructorUsedError;
  String? get otpCode => throw _privateConstructorUsedError;
  String? get phoneToken =>
      throw _privateConstructorUsedError; // Écran 4: Identité
  String? get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError; // Écran 5: Email
  String? get email => throw _privateConstructorUsedError; // Écran 6: PIN
  String? get pin => throw _privateConstructorUsedError;
  String? get pinConfirmation =>
      throw _privateConstructorUsedError; // État global
  int get currentStep => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $RegistrationFlowStateCopyWith<RegistrationFlowState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RegistrationFlowStateCopyWith<$Res> {
  factory $RegistrationFlowStateCopyWith(RegistrationFlowState value,
          $Res Function(RegistrationFlowState) then) =
      _$RegistrationFlowStateCopyWithImpl<$Res, RegistrationFlowState>;
  @useResult
  $Res call(
      {String? selectedCountryCode,
      String? phone,
      String? formattedPhone,
      String? otpId,
      String? otpCode,
      String? phoneToken,
      String? firstName,
      String? lastName,
      String? email,
      String? pin,
      String? pinConfirmation,
      int currentStep,
      bool isLoading,
      String? error});
}

/// @nodoc
class _$RegistrationFlowStateCopyWithImpl<$Res,
        $Val extends RegistrationFlowState>
    implements $RegistrationFlowStateCopyWith<$Res> {
  _$RegistrationFlowStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedCountryCode = freezed,
    Object? phone = freezed,
    Object? formattedPhone = freezed,
    Object? otpId = freezed,
    Object? otpCode = freezed,
    Object? phoneToken = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? email = freezed,
    Object? pin = freezed,
    Object? pinConfirmation = freezed,
    Object? currentStep = null,
    Object? isLoading = null,
    Object? error = freezed,
  }) {
    return _then(_value.copyWith(
      selectedCountryCode: freezed == selectedCountryCode
          ? _value.selectedCountryCode
          : selectedCountryCode // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      formattedPhone: freezed == formattedPhone
          ? _value.formattedPhone
          : formattedPhone // ignore: cast_nullable_to_non_nullable
              as String?,
      otpId: freezed == otpId
          ? _value.otpId
          : otpId // ignore: cast_nullable_to_non_nullable
              as String?,
      otpCode: freezed == otpCode
          ? _value.otpCode
          : otpCode // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneToken: freezed == phoneToken
          ? _value.phoneToken
          : phoneToken // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      pin: freezed == pin
          ? _value.pin
          : pin // ignore: cast_nullable_to_non_nullable
              as String?,
      pinConfirmation: freezed == pinConfirmation
          ? _value.pinConfirmation
          : pinConfirmation // ignore: cast_nullable_to_non_nullable
              as String?,
      currentStep: null == currentStep
          ? _value.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as int,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RegistrationFlowStateImplCopyWith<$Res>
    implements $RegistrationFlowStateCopyWith<$Res> {
  factory _$$RegistrationFlowStateImplCopyWith(
          _$RegistrationFlowStateImpl value,
          $Res Function(_$RegistrationFlowStateImpl) then) =
      __$$RegistrationFlowStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? selectedCountryCode,
      String? phone,
      String? formattedPhone,
      String? otpId,
      String? otpCode,
      String? phoneToken,
      String? firstName,
      String? lastName,
      String? email,
      String? pin,
      String? pinConfirmation,
      int currentStep,
      bool isLoading,
      String? error});
}

/// @nodoc
class __$$RegistrationFlowStateImplCopyWithImpl<$Res>
    extends _$RegistrationFlowStateCopyWithImpl<$Res,
        _$RegistrationFlowStateImpl>
    implements _$$RegistrationFlowStateImplCopyWith<$Res> {
  __$$RegistrationFlowStateImplCopyWithImpl(_$RegistrationFlowStateImpl _value,
      $Res Function(_$RegistrationFlowStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedCountryCode = freezed,
    Object? phone = freezed,
    Object? formattedPhone = freezed,
    Object? otpId = freezed,
    Object? otpCode = freezed,
    Object? phoneToken = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? email = freezed,
    Object? pin = freezed,
    Object? pinConfirmation = freezed,
    Object? currentStep = null,
    Object? isLoading = null,
    Object? error = freezed,
  }) {
    return _then(_$RegistrationFlowStateImpl(
      selectedCountryCode: freezed == selectedCountryCode
          ? _value.selectedCountryCode
          : selectedCountryCode // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      formattedPhone: freezed == formattedPhone
          ? _value.formattedPhone
          : formattedPhone // ignore: cast_nullable_to_non_nullable
              as String?,
      otpId: freezed == otpId
          ? _value.otpId
          : otpId // ignore: cast_nullable_to_non_nullable
              as String?,
      otpCode: freezed == otpCode
          ? _value.otpCode
          : otpCode // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneToken: freezed == phoneToken
          ? _value.phoneToken
          : phoneToken // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      pin: freezed == pin
          ? _value.pin
          : pin // ignore: cast_nullable_to_non_nullable
              as String?,
      pinConfirmation: freezed == pinConfirmation
          ? _value.pinConfirmation
          : pinConfirmation // ignore: cast_nullable_to_non_nullable
              as String?,
      currentStep: null == currentStep
          ? _value.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as int,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$RegistrationFlowStateImpl extends _RegistrationFlowState {
  const _$RegistrationFlowStateImpl(
      {this.selectedCountryCode,
      this.phone,
      this.formattedPhone,
      this.otpId,
      this.otpCode,
      this.phoneToken,
      this.firstName,
      this.lastName,
      this.email,
      this.pin,
      this.pinConfirmation,
      this.currentStep = 0,
      this.isLoading = false,
      this.error})
      : super._();

// Écran 1: Pays
  @override
  final String? selectedCountryCode;
// Écran 2: Téléphone
  @override
  final String? phone;
  @override
  final String? formattedPhone;
// Écran 3: OTP
  @override
  final String? otpId;
  @override
  final String? otpCode;
  @override
  final String? phoneToken;
// Écran 4: Identité
  @override
  final String? firstName;
  @override
  final String? lastName;
// Écran 5: Email
  @override
  final String? email;
// Écran 6: PIN
  @override
  final String? pin;
  @override
  final String? pinConfirmation;
// État global
  @override
  @JsonKey()
  final int currentStep;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  final String? error;

  @override
  String toString() {
    return 'RegistrationFlowState(selectedCountryCode: $selectedCountryCode, phone: $phone, formattedPhone: $formattedPhone, otpId: $otpId, otpCode: $otpCode, phoneToken: $phoneToken, firstName: $firstName, lastName: $lastName, email: $email, pin: $pin, pinConfirmation: $pinConfirmation, currentStep: $currentStep, isLoading: $isLoading, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RegistrationFlowStateImpl &&
            (identical(other.selectedCountryCode, selectedCountryCode) ||
                other.selectedCountryCode == selectedCountryCode) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.formattedPhone, formattedPhone) ||
                other.formattedPhone == formattedPhone) &&
            (identical(other.otpId, otpId) || other.otpId == otpId) &&
            (identical(other.otpCode, otpCode) || other.otpCode == otpCode) &&
            (identical(other.phoneToken, phoneToken) ||
                other.phoneToken == phoneToken) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.pin, pin) || other.pin == pin) &&
            (identical(other.pinConfirmation, pinConfirmation) ||
                other.pinConfirmation == pinConfirmation) &&
            (identical(other.currentStep, currentStep) ||
                other.currentStep == currentStep) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      selectedCountryCode,
      phone,
      formattedPhone,
      otpId,
      otpCode,
      phoneToken,
      firstName,
      lastName,
      email,
      pin,
      pinConfirmation,
      currentStep,
      isLoading,
      error);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RegistrationFlowStateImplCopyWith<_$RegistrationFlowStateImpl>
      get copyWith => __$$RegistrationFlowStateImplCopyWithImpl<
          _$RegistrationFlowStateImpl>(this, _$identity);
}

abstract class _RegistrationFlowState extends RegistrationFlowState {
  const factory _RegistrationFlowState(
      {final String? selectedCountryCode,
      final String? phone,
      final String? formattedPhone,
      final String? otpId,
      final String? otpCode,
      final String? phoneToken,
      final String? firstName,
      final String? lastName,
      final String? email,
      final String? pin,
      final String? pinConfirmation,
      final int currentStep,
      final bool isLoading,
      final String? error}) = _$RegistrationFlowStateImpl;
  const _RegistrationFlowState._() : super._();

  @override // Écran 1: Pays
  String? get selectedCountryCode;
  @override // Écran 2: Téléphone
  String? get phone;
  @override
  String? get formattedPhone;
  @override // Écran 3: OTP
  String? get otpId;
  @override
  String? get otpCode;
  @override
  String? get phoneToken;
  @override // Écran 4: Identité
  String? get firstName;
  @override
  String? get lastName;
  @override // Écran 5: Email
  String? get email;
  @override // Écran 6: PIN
  String? get pin;
  @override
  String? get pinConfirmation;
  @override // État global
  int get currentStep;
  @override
  bool get isLoading;
  @override
  String? get error;
  @override
  @JsonKey(ignore: true)
  _$$RegistrationFlowStateImplCopyWith<_$RegistrationFlowStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
