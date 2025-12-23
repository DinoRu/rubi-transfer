// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'otp_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SendOTPRequest _$SendOTPRequestFromJson(Map<String, dynamic> json) {
  return _SendOTPRequest.fromJson(json);
}

/// @nodoc
mixin _$SendOTPRequest {
  String get phone => throw _privateConstructorUsedError;
  @JsonKey(name: 'country_code')
  String get countryCode => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SendOTPRequestCopyWith<SendOTPRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SendOTPRequestCopyWith<$Res> {
  factory $SendOTPRequestCopyWith(
          SendOTPRequest value, $Res Function(SendOTPRequest) then) =
      _$SendOTPRequestCopyWithImpl<$Res, SendOTPRequest>;
  @useResult
  $Res call({String phone, @JsonKey(name: 'country_code') String countryCode});
}

/// @nodoc
class _$SendOTPRequestCopyWithImpl<$Res, $Val extends SendOTPRequest>
    implements $SendOTPRequestCopyWith<$Res> {
  _$SendOTPRequestCopyWithImpl(this._value, this._then);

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
abstract class _$$SendOTPRequestImplCopyWith<$Res>
    implements $SendOTPRequestCopyWith<$Res> {
  factory _$$SendOTPRequestImplCopyWith(_$SendOTPRequestImpl value,
          $Res Function(_$SendOTPRequestImpl) then) =
      __$$SendOTPRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String phone, @JsonKey(name: 'country_code') String countryCode});
}

/// @nodoc
class __$$SendOTPRequestImplCopyWithImpl<$Res>
    extends _$SendOTPRequestCopyWithImpl<$Res, _$SendOTPRequestImpl>
    implements _$$SendOTPRequestImplCopyWith<$Res> {
  __$$SendOTPRequestImplCopyWithImpl(
      _$SendOTPRequestImpl _value, $Res Function(_$SendOTPRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? countryCode = null,
  }) {
    return _then(_$SendOTPRequestImpl(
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
class _$SendOTPRequestImpl implements _SendOTPRequest {
  const _$SendOTPRequestImpl(
      {required this.phone,
      @JsonKey(name: 'country_code') required this.countryCode});

  factory _$SendOTPRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SendOTPRequestImplFromJson(json);

  @override
  final String phone;
  @override
  @JsonKey(name: 'country_code')
  final String countryCode;

  @override
  String toString() {
    return 'SendOTPRequest(phone: $phone, countryCode: $countryCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendOTPRequestImpl &&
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
  _$$SendOTPRequestImplCopyWith<_$SendOTPRequestImpl> get copyWith =>
      __$$SendOTPRequestImplCopyWithImpl<_$SendOTPRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SendOTPRequestImplToJson(
      this,
    );
  }
}

abstract class _SendOTPRequest implements SendOTPRequest {
  const factory _SendOTPRequest(
          {required final String phone,
          @JsonKey(name: 'country_code') required final String countryCode}) =
      _$SendOTPRequestImpl;

  factory _SendOTPRequest.fromJson(Map<String, dynamic> json) =
      _$SendOTPRequestImpl.fromJson;

  @override
  String get phone;
  @override
  @JsonKey(name: 'country_code')
  String get countryCode;
  @override
  @JsonKey(ignore: true)
  _$$SendOTPRequestImplCopyWith<_$SendOTPRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

VerifyOTPRequest _$VerifyOTPRequestFromJson(Map<String, dynamic> json) {
  return _VerifyOTPRequest.fromJson(json);
}

/// @nodoc
mixin _$VerifyOTPRequest {
  String get phone => throw _privateConstructorUsedError;
  @JsonKey(name: 'country_code')
  String get countryCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'otp_code')
  String get otpCode => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $VerifyOTPRequestCopyWith<VerifyOTPRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VerifyOTPRequestCopyWith<$Res> {
  factory $VerifyOTPRequestCopyWith(
          VerifyOTPRequest value, $Res Function(VerifyOTPRequest) then) =
      _$VerifyOTPRequestCopyWithImpl<$Res, VerifyOTPRequest>;
  @useResult
  $Res call(
      {String phone,
      @JsonKey(name: 'country_code') String countryCode,
      @JsonKey(name: 'otp_code') String otpCode});
}

/// @nodoc
class _$VerifyOTPRequestCopyWithImpl<$Res, $Val extends VerifyOTPRequest>
    implements $VerifyOTPRequestCopyWith<$Res> {
  _$VerifyOTPRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? countryCode = null,
    Object? otpCode = null,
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
      otpCode: null == otpCode
          ? _value.otpCode
          : otpCode // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VerifyOTPRequestImplCopyWith<$Res>
    implements $VerifyOTPRequestCopyWith<$Res> {
  factory _$$VerifyOTPRequestImplCopyWith(_$VerifyOTPRequestImpl value,
          $Res Function(_$VerifyOTPRequestImpl) then) =
      __$$VerifyOTPRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String phone,
      @JsonKey(name: 'country_code') String countryCode,
      @JsonKey(name: 'otp_code') String otpCode});
}

/// @nodoc
class __$$VerifyOTPRequestImplCopyWithImpl<$Res>
    extends _$VerifyOTPRequestCopyWithImpl<$Res, _$VerifyOTPRequestImpl>
    implements _$$VerifyOTPRequestImplCopyWith<$Res> {
  __$$VerifyOTPRequestImplCopyWithImpl(_$VerifyOTPRequestImpl _value,
      $Res Function(_$VerifyOTPRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? countryCode = null,
    Object? otpCode = null,
  }) {
    return _then(_$VerifyOTPRequestImpl(
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      otpCode: null == otpCode
          ? _value.otpCode
          : otpCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VerifyOTPRequestImpl implements _VerifyOTPRequest {
  const _$VerifyOTPRequestImpl(
      {required this.phone,
      @JsonKey(name: 'country_code') required this.countryCode,
      @JsonKey(name: 'otp_code') required this.otpCode});

  factory _$VerifyOTPRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$VerifyOTPRequestImplFromJson(json);

  @override
  final String phone;
  @override
  @JsonKey(name: 'country_code')
  final String countryCode;
  @override
  @JsonKey(name: 'otp_code')
  final String otpCode;

  @override
  String toString() {
    return 'VerifyOTPRequest(phone: $phone, countryCode: $countryCode, otpCode: $otpCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyOTPRequestImpl &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.otpCode, otpCode) || other.otpCode == otpCode));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, phone, countryCode, otpCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyOTPRequestImplCopyWith<_$VerifyOTPRequestImpl> get copyWith =>
      __$$VerifyOTPRequestImplCopyWithImpl<_$VerifyOTPRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VerifyOTPRequestImplToJson(
      this,
    );
  }
}

abstract class _VerifyOTPRequest implements VerifyOTPRequest {
  const factory _VerifyOTPRequest(
          {required final String phone,
          @JsonKey(name: 'country_code') required final String countryCode,
          @JsonKey(name: 'otp_code') required final String otpCode}) =
      _$VerifyOTPRequestImpl;

  factory _VerifyOTPRequest.fromJson(Map<String, dynamic> json) =
      _$VerifyOTPRequestImpl.fromJson;

  @override
  String get phone;
  @override
  @JsonKey(name: 'country_code')
  String get countryCode;
  @override
  @JsonKey(name: 'otp_code')
  String get otpCode;
  @override
  @JsonKey(ignore: true)
  _$$VerifyOTPRequestImplCopyWith<_$VerifyOTPRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SendOTPResponse _$SendOTPResponseFromJson(Map<String, dynamic> json) {
  return _SendOTPResponse.fromJson(json);
}

/// @nodoc
mixin _$SendOTPResponse {
  @JsonKey(name: 'otp_id')
  String get otpId => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  @JsonKey(name: 'country_code')
  String get countryCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_at')
  String get expiresAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_in_seconds')
  int get expiresInSeconds => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_exists')
  bool get userExists => throw _privateConstructorUsedError;
  @JsonKey(name: 'dev_code')
  String? get devCode => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SendOTPResponseCopyWith<SendOTPResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SendOTPResponseCopyWith<$Res> {
  factory $SendOTPResponseCopyWith(
          SendOTPResponse value, $Res Function(SendOTPResponse) then) =
      _$SendOTPResponseCopyWithImpl<$Res, SendOTPResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'otp_id') String otpId,
      String phone,
      @JsonKey(name: 'country_code') String countryCode,
      @JsonKey(name: 'expires_at') String expiresAt,
      @JsonKey(name: 'expires_in_seconds') int expiresInSeconds,
      @JsonKey(name: 'user_exists') bool userExists,
      @JsonKey(name: 'dev_code') String? devCode});
}

/// @nodoc
class _$SendOTPResponseCopyWithImpl<$Res, $Val extends SendOTPResponse>
    implements $SendOTPResponseCopyWith<$Res> {
  _$SendOTPResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otpId = null,
    Object? phone = null,
    Object? countryCode = null,
    Object? expiresAt = null,
    Object? expiresInSeconds = null,
    Object? userExists = null,
    Object? devCode = freezed,
  }) {
    return _then(_value.copyWith(
      otpId: null == otpId
          ? _value.otpId
          : otpId // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as String,
      expiresInSeconds: null == expiresInSeconds
          ? _value.expiresInSeconds
          : expiresInSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      userExists: null == userExists
          ? _value.userExists
          : userExists // ignore: cast_nullable_to_non_nullable
              as bool,
      devCode: freezed == devCode
          ? _value.devCode
          : devCode // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SendOTPResponseImplCopyWith<$Res>
    implements $SendOTPResponseCopyWith<$Res> {
  factory _$$SendOTPResponseImplCopyWith(_$SendOTPResponseImpl value,
          $Res Function(_$SendOTPResponseImpl) then) =
      __$$SendOTPResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'otp_id') String otpId,
      String phone,
      @JsonKey(name: 'country_code') String countryCode,
      @JsonKey(name: 'expires_at') String expiresAt,
      @JsonKey(name: 'expires_in_seconds') int expiresInSeconds,
      @JsonKey(name: 'user_exists') bool userExists,
      @JsonKey(name: 'dev_code') String? devCode});
}

/// @nodoc
class __$$SendOTPResponseImplCopyWithImpl<$Res>
    extends _$SendOTPResponseCopyWithImpl<$Res, _$SendOTPResponseImpl>
    implements _$$SendOTPResponseImplCopyWith<$Res> {
  __$$SendOTPResponseImplCopyWithImpl(
      _$SendOTPResponseImpl _value, $Res Function(_$SendOTPResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otpId = null,
    Object? phone = null,
    Object? countryCode = null,
    Object? expiresAt = null,
    Object? expiresInSeconds = null,
    Object? userExists = null,
    Object? devCode = freezed,
  }) {
    return _then(_$SendOTPResponseImpl(
      otpId: null == otpId
          ? _value.otpId
          : otpId // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as String,
      expiresInSeconds: null == expiresInSeconds
          ? _value.expiresInSeconds
          : expiresInSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      userExists: null == userExists
          ? _value.userExists
          : userExists // ignore: cast_nullable_to_non_nullable
              as bool,
      devCode: freezed == devCode
          ? _value.devCode
          : devCode // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SendOTPResponseImpl extends _SendOTPResponse {
  const _$SendOTPResponseImpl(
      {@JsonKey(name: 'otp_id') required this.otpId,
      required this.phone,
      @JsonKey(name: 'country_code') required this.countryCode,
      @JsonKey(name: 'expires_at') required this.expiresAt,
      @JsonKey(name: 'expires_in_seconds') required this.expiresInSeconds,
      @JsonKey(name: 'user_exists') required this.userExists,
      @JsonKey(name: 'dev_code') this.devCode})
      : super._();

  factory _$SendOTPResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SendOTPResponseImplFromJson(json);

  @override
  @JsonKey(name: 'otp_id')
  final String otpId;
  @override
  final String phone;
  @override
  @JsonKey(name: 'country_code')
  final String countryCode;
  @override
  @JsonKey(name: 'expires_at')
  final String expiresAt;
  @override
  @JsonKey(name: 'expires_in_seconds')
  final int expiresInSeconds;
  @override
  @JsonKey(name: 'user_exists')
  final bool userExists;
  @override
  @JsonKey(name: 'dev_code')
  final String? devCode;

  @override
  String toString() {
    return 'SendOTPResponse(otpId: $otpId, phone: $phone, countryCode: $countryCode, expiresAt: $expiresAt, expiresInSeconds: $expiresInSeconds, userExists: $userExists, devCode: $devCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendOTPResponseImpl &&
            (identical(other.otpId, otpId) || other.otpId == otpId) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.expiresInSeconds, expiresInSeconds) ||
                other.expiresInSeconds == expiresInSeconds) &&
            (identical(other.userExists, userExists) ||
                other.userExists == userExists) &&
            (identical(other.devCode, devCode) || other.devCode == devCode));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, otpId, phone, countryCode,
      expiresAt, expiresInSeconds, userExists, devCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SendOTPResponseImplCopyWith<_$SendOTPResponseImpl> get copyWith =>
      __$$SendOTPResponseImplCopyWithImpl<_$SendOTPResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SendOTPResponseImplToJson(
      this,
    );
  }
}

abstract class _SendOTPResponse extends SendOTPResponse {
  const factory _SendOTPResponse(
      {@JsonKey(name: 'otp_id') required final String otpId,
      required final String phone,
      @JsonKey(name: 'country_code') required final String countryCode,
      @JsonKey(name: 'expires_at') required final String expiresAt,
      @JsonKey(name: 'expires_in_seconds') required final int expiresInSeconds,
      @JsonKey(name: 'user_exists') required final bool userExists,
      @JsonKey(name: 'dev_code')
      final String? devCode}) = _$SendOTPResponseImpl;
  const _SendOTPResponse._() : super._();

  factory _SendOTPResponse.fromJson(Map<String, dynamic> json) =
      _$SendOTPResponseImpl.fromJson;

  @override
  @JsonKey(name: 'otp_id')
  String get otpId;
  @override
  String get phone;
  @override
  @JsonKey(name: 'country_code')
  String get countryCode;
  @override
  @JsonKey(name: 'expires_at')
  String get expiresAt;
  @override
  @JsonKey(name: 'expires_in_seconds')
  int get expiresInSeconds;
  @override
  @JsonKey(name: 'user_exists')
  bool get userExists;
  @override
  @JsonKey(name: 'dev_code')
  String? get devCode;
  @override
  @JsonKey(ignore: true)
  _$$SendOTPResponseImplCopyWith<_$SendOTPResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$VerifyOTPResponse {
  UserModel get user => throw _privateConstructorUsedError;
  TokenResponse get tokens => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_new_user')
  bool? get isNewUser => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $VerifyOTPResponseCopyWith<VerifyOTPResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VerifyOTPResponseCopyWith<$Res> {
  factory $VerifyOTPResponseCopyWith(
          VerifyOTPResponse value, $Res Function(VerifyOTPResponse) then) =
      _$VerifyOTPResponseCopyWithImpl<$Res, VerifyOTPResponse>;
  @useResult
  $Res call(
      {UserModel user,
      TokenResponse tokens,
      @JsonKey(name: 'is_new_user') bool? isNewUser});

  $UserModelCopyWith<$Res> get user;
  $TokenResponseCopyWith<$Res> get tokens;
}

/// @nodoc
class _$VerifyOTPResponseCopyWithImpl<$Res, $Val extends VerifyOTPResponse>
    implements $VerifyOTPResponseCopyWith<$Res> {
  _$VerifyOTPResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? tokens = null,
    Object? isNewUser = freezed,
  }) {
    return _then(_value.copyWith(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel,
      tokens: null == tokens
          ? _value.tokens
          : tokens // ignore: cast_nullable_to_non_nullable
              as TokenResponse,
      isNewUser: freezed == isNewUser
          ? _value.isNewUser
          : isNewUser // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res> get user {
    return $UserModelCopyWith<$Res>(_value.user, (value) {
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
abstract class _$$VerifyOTPResponseImplCopyWith<$Res>
    implements $VerifyOTPResponseCopyWith<$Res> {
  factory _$$VerifyOTPResponseImplCopyWith(_$VerifyOTPResponseImpl value,
          $Res Function(_$VerifyOTPResponseImpl) then) =
      __$$VerifyOTPResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {UserModel user,
      TokenResponse tokens,
      @JsonKey(name: 'is_new_user') bool? isNewUser});

  @override
  $UserModelCopyWith<$Res> get user;
  @override
  $TokenResponseCopyWith<$Res> get tokens;
}

/// @nodoc
class __$$VerifyOTPResponseImplCopyWithImpl<$Res>
    extends _$VerifyOTPResponseCopyWithImpl<$Res, _$VerifyOTPResponseImpl>
    implements _$$VerifyOTPResponseImplCopyWith<$Res> {
  __$$VerifyOTPResponseImplCopyWithImpl(_$VerifyOTPResponseImpl _value,
      $Res Function(_$VerifyOTPResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? tokens = null,
    Object? isNewUser = freezed,
  }) {
    return _then(_$VerifyOTPResponseImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel,
      tokens: null == tokens
          ? _value.tokens
          : tokens // ignore: cast_nullable_to_non_nullable
              as TokenResponse,
      isNewUser: freezed == isNewUser
          ? _value.isNewUser
          : isNewUser // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc

class _$VerifyOTPResponseImpl implements _VerifyOTPResponse {
  const _$VerifyOTPResponseImpl(
      {required this.user,
      required this.tokens,
      @JsonKey(name: 'is_new_user') this.isNewUser});

  @override
  final UserModel user;
  @override
  final TokenResponse tokens;
  @override
  @JsonKey(name: 'is_new_user')
  final bool? isNewUser;

  @override
  String toString() {
    return 'VerifyOTPResponse(user: $user, tokens: $tokens, isNewUser: $isNewUser)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyOTPResponseImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.tokens, tokens) || other.tokens == tokens) &&
            (identical(other.isNewUser, isNewUser) ||
                other.isNewUser == isNewUser));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user, tokens, isNewUser);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyOTPResponseImplCopyWith<_$VerifyOTPResponseImpl> get copyWith =>
      __$$VerifyOTPResponseImplCopyWithImpl<_$VerifyOTPResponseImpl>(
          this, _$identity);
}

abstract class _VerifyOTPResponse implements VerifyOTPResponse {
  const factory _VerifyOTPResponse(
          {required final UserModel user,
          required final TokenResponse tokens,
          @JsonKey(name: 'is_new_user') final bool? isNewUser}) =
      _$VerifyOTPResponseImpl;

  @override
  UserModel get user;
  @override
  TokenResponse get tokens;
  @override
  @JsonKey(name: 'is_new_user')
  bool? get isNewUser;
  @override
  @JsonKey(ignore: true)
  _$$VerifyOTPResponseImplCopyWith<_$VerifyOTPResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
