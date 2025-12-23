// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'otp_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$OTPEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String phone, String countryCode) sendOTP,
    required TResult Function(String phone, String countryCode, String otpCode)
        verifyOTP,
    required TResult Function(String phone, String countryCode) resendOTP,
    required TResult Function() reset,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String phone, String countryCode)? sendOTP,
    TResult? Function(String phone, String countryCode, String otpCode)?
        verifyOTP,
    TResult? Function(String phone, String countryCode)? resendOTP,
    TResult? Function()? reset,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String phone, String countryCode)? sendOTP,
    TResult Function(String phone, String countryCode, String otpCode)?
        verifyOTP,
    TResult Function(String phone, String countryCode)? resendOTP,
    TResult Function()? reset,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(OTPSendRequested value) sendOTP,
    required TResult Function(OTPVerifyRequested value) verifyOTP,
    required TResult Function(OTPResendRequested value) resendOTP,
    required TResult Function(OTPResetRequested value) reset,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(OTPSendRequested value)? sendOTP,
    TResult? Function(OTPVerifyRequested value)? verifyOTP,
    TResult? Function(OTPResendRequested value)? resendOTP,
    TResult? Function(OTPResetRequested value)? reset,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(OTPSendRequested value)? sendOTP,
    TResult Function(OTPVerifyRequested value)? verifyOTP,
    TResult Function(OTPResendRequested value)? resendOTP,
    TResult Function(OTPResetRequested value)? reset,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OTPEventCopyWith<$Res> {
  factory $OTPEventCopyWith(OTPEvent value, $Res Function(OTPEvent) then) =
      _$OTPEventCopyWithImpl<$Res, OTPEvent>;
}

/// @nodoc
class _$OTPEventCopyWithImpl<$Res, $Val extends OTPEvent>
    implements $OTPEventCopyWith<$Res> {
  _$OTPEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$OTPSendRequestedImplCopyWith<$Res> {
  factory _$$OTPSendRequestedImplCopyWith(_$OTPSendRequestedImpl value,
          $Res Function(_$OTPSendRequestedImpl) then) =
      __$$OTPSendRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String phone, String countryCode});
}

/// @nodoc
class __$$OTPSendRequestedImplCopyWithImpl<$Res>
    extends _$OTPEventCopyWithImpl<$Res, _$OTPSendRequestedImpl>
    implements _$$OTPSendRequestedImplCopyWith<$Res> {
  __$$OTPSendRequestedImplCopyWithImpl(_$OTPSendRequestedImpl _value,
      $Res Function(_$OTPSendRequestedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? countryCode = null,
  }) {
    return _then(_$OTPSendRequestedImpl(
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

class _$OTPSendRequestedImpl implements OTPSendRequested {
  const _$OTPSendRequestedImpl(
      {required this.phone, required this.countryCode});

  @override
  final String phone;
  @override
  final String countryCode;

  @override
  String toString() {
    return 'OTPEvent.sendOTP(phone: $phone, countryCode: $countryCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OTPSendRequestedImpl &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, phone, countryCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OTPSendRequestedImplCopyWith<_$OTPSendRequestedImpl> get copyWith =>
      __$$OTPSendRequestedImplCopyWithImpl<_$OTPSendRequestedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String phone, String countryCode) sendOTP,
    required TResult Function(String phone, String countryCode, String otpCode)
        verifyOTP,
    required TResult Function(String phone, String countryCode) resendOTP,
    required TResult Function() reset,
  }) {
    return sendOTP(phone, countryCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String phone, String countryCode)? sendOTP,
    TResult? Function(String phone, String countryCode, String otpCode)?
        verifyOTP,
    TResult? Function(String phone, String countryCode)? resendOTP,
    TResult? Function()? reset,
  }) {
    return sendOTP?.call(phone, countryCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String phone, String countryCode)? sendOTP,
    TResult Function(String phone, String countryCode, String otpCode)?
        verifyOTP,
    TResult Function(String phone, String countryCode)? resendOTP,
    TResult Function()? reset,
    required TResult orElse(),
  }) {
    if (sendOTP != null) {
      return sendOTP(phone, countryCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(OTPSendRequested value) sendOTP,
    required TResult Function(OTPVerifyRequested value) verifyOTP,
    required TResult Function(OTPResendRequested value) resendOTP,
    required TResult Function(OTPResetRequested value) reset,
  }) {
    return sendOTP(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(OTPSendRequested value)? sendOTP,
    TResult? Function(OTPVerifyRequested value)? verifyOTP,
    TResult? Function(OTPResendRequested value)? resendOTP,
    TResult? Function(OTPResetRequested value)? reset,
  }) {
    return sendOTP?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(OTPSendRequested value)? sendOTP,
    TResult Function(OTPVerifyRequested value)? verifyOTP,
    TResult Function(OTPResendRequested value)? resendOTP,
    TResult Function(OTPResetRequested value)? reset,
    required TResult orElse(),
  }) {
    if (sendOTP != null) {
      return sendOTP(this);
    }
    return orElse();
  }
}

abstract class OTPSendRequested implements OTPEvent {
  const factory OTPSendRequested(
      {required final String phone,
      required final String countryCode}) = _$OTPSendRequestedImpl;

  String get phone;
  String get countryCode;
  @JsonKey(ignore: true)
  _$$OTPSendRequestedImplCopyWith<_$OTPSendRequestedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OTPVerifyRequestedImplCopyWith<$Res> {
  factory _$$OTPVerifyRequestedImplCopyWith(_$OTPVerifyRequestedImpl value,
          $Res Function(_$OTPVerifyRequestedImpl) then) =
      __$$OTPVerifyRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String phone, String countryCode, String otpCode});
}

/// @nodoc
class __$$OTPVerifyRequestedImplCopyWithImpl<$Res>
    extends _$OTPEventCopyWithImpl<$Res, _$OTPVerifyRequestedImpl>
    implements _$$OTPVerifyRequestedImplCopyWith<$Res> {
  __$$OTPVerifyRequestedImplCopyWithImpl(_$OTPVerifyRequestedImpl _value,
      $Res Function(_$OTPVerifyRequestedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? countryCode = null,
    Object? otpCode = null,
  }) {
    return _then(_$OTPVerifyRequestedImpl(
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

class _$OTPVerifyRequestedImpl implements OTPVerifyRequested {
  const _$OTPVerifyRequestedImpl(
      {required this.phone, required this.countryCode, required this.otpCode});

  @override
  final String phone;
  @override
  final String countryCode;
  @override
  final String otpCode;

  @override
  String toString() {
    return 'OTPEvent.verifyOTP(phone: $phone, countryCode: $countryCode, otpCode: $otpCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OTPVerifyRequestedImpl &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.otpCode, otpCode) || other.otpCode == otpCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, phone, countryCode, otpCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OTPVerifyRequestedImplCopyWith<_$OTPVerifyRequestedImpl> get copyWith =>
      __$$OTPVerifyRequestedImplCopyWithImpl<_$OTPVerifyRequestedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String phone, String countryCode) sendOTP,
    required TResult Function(String phone, String countryCode, String otpCode)
        verifyOTP,
    required TResult Function(String phone, String countryCode) resendOTP,
    required TResult Function() reset,
  }) {
    return verifyOTP(phone, countryCode, otpCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String phone, String countryCode)? sendOTP,
    TResult? Function(String phone, String countryCode, String otpCode)?
        verifyOTP,
    TResult? Function(String phone, String countryCode)? resendOTP,
    TResult? Function()? reset,
  }) {
    return verifyOTP?.call(phone, countryCode, otpCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String phone, String countryCode)? sendOTP,
    TResult Function(String phone, String countryCode, String otpCode)?
        verifyOTP,
    TResult Function(String phone, String countryCode)? resendOTP,
    TResult Function()? reset,
    required TResult orElse(),
  }) {
    if (verifyOTP != null) {
      return verifyOTP(phone, countryCode, otpCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(OTPSendRequested value) sendOTP,
    required TResult Function(OTPVerifyRequested value) verifyOTP,
    required TResult Function(OTPResendRequested value) resendOTP,
    required TResult Function(OTPResetRequested value) reset,
  }) {
    return verifyOTP(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(OTPSendRequested value)? sendOTP,
    TResult? Function(OTPVerifyRequested value)? verifyOTP,
    TResult? Function(OTPResendRequested value)? resendOTP,
    TResult? Function(OTPResetRequested value)? reset,
  }) {
    return verifyOTP?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(OTPSendRequested value)? sendOTP,
    TResult Function(OTPVerifyRequested value)? verifyOTP,
    TResult Function(OTPResendRequested value)? resendOTP,
    TResult Function(OTPResetRequested value)? reset,
    required TResult orElse(),
  }) {
    if (verifyOTP != null) {
      return verifyOTP(this);
    }
    return orElse();
  }
}

abstract class OTPVerifyRequested implements OTPEvent {
  const factory OTPVerifyRequested(
      {required final String phone,
      required final String countryCode,
      required final String otpCode}) = _$OTPVerifyRequestedImpl;

  String get phone;
  String get countryCode;
  String get otpCode;
  @JsonKey(ignore: true)
  _$$OTPVerifyRequestedImplCopyWith<_$OTPVerifyRequestedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OTPResendRequestedImplCopyWith<$Res> {
  factory _$$OTPResendRequestedImplCopyWith(_$OTPResendRequestedImpl value,
          $Res Function(_$OTPResendRequestedImpl) then) =
      __$$OTPResendRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String phone, String countryCode});
}

/// @nodoc
class __$$OTPResendRequestedImplCopyWithImpl<$Res>
    extends _$OTPEventCopyWithImpl<$Res, _$OTPResendRequestedImpl>
    implements _$$OTPResendRequestedImplCopyWith<$Res> {
  __$$OTPResendRequestedImplCopyWithImpl(_$OTPResendRequestedImpl _value,
      $Res Function(_$OTPResendRequestedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? countryCode = null,
  }) {
    return _then(_$OTPResendRequestedImpl(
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

class _$OTPResendRequestedImpl implements OTPResendRequested {
  const _$OTPResendRequestedImpl(
      {required this.phone, required this.countryCode});

  @override
  final String phone;
  @override
  final String countryCode;

  @override
  String toString() {
    return 'OTPEvent.resendOTP(phone: $phone, countryCode: $countryCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OTPResendRequestedImpl &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, phone, countryCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OTPResendRequestedImplCopyWith<_$OTPResendRequestedImpl> get copyWith =>
      __$$OTPResendRequestedImplCopyWithImpl<_$OTPResendRequestedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String phone, String countryCode) sendOTP,
    required TResult Function(String phone, String countryCode, String otpCode)
        verifyOTP,
    required TResult Function(String phone, String countryCode) resendOTP,
    required TResult Function() reset,
  }) {
    return resendOTP(phone, countryCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String phone, String countryCode)? sendOTP,
    TResult? Function(String phone, String countryCode, String otpCode)?
        verifyOTP,
    TResult? Function(String phone, String countryCode)? resendOTP,
    TResult? Function()? reset,
  }) {
    return resendOTP?.call(phone, countryCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String phone, String countryCode)? sendOTP,
    TResult Function(String phone, String countryCode, String otpCode)?
        verifyOTP,
    TResult Function(String phone, String countryCode)? resendOTP,
    TResult Function()? reset,
    required TResult orElse(),
  }) {
    if (resendOTP != null) {
      return resendOTP(phone, countryCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(OTPSendRequested value) sendOTP,
    required TResult Function(OTPVerifyRequested value) verifyOTP,
    required TResult Function(OTPResendRequested value) resendOTP,
    required TResult Function(OTPResetRequested value) reset,
  }) {
    return resendOTP(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(OTPSendRequested value)? sendOTP,
    TResult? Function(OTPVerifyRequested value)? verifyOTP,
    TResult? Function(OTPResendRequested value)? resendOTP,
    TResult? Function(OTPResetRequested value)? reset,
  }) {
    return resendOTP?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(OTPSendRequested value)? sendOTP,
    TResult Function(OTPVerifyRequested value)? verifyOTP,
    TResult Function(OTPResendRequested value)? resendOTP,
    TResult Function(OTPResetRequested value)? reset,
    required TResult orElse(),
  }) {
    if (resendOTP != null) {
      return resendOTP(this);
    }
    return orElse();
  }
}

abstract class OTPResendRequested implements OTPEvent {
  const factory OTPResendRequested(
      {required final String phone,
      required final String countryCode}) = _$OTPResendRequestedImpl;

  String get phone;
  String get countryCode;
  @JsonKey(ignore: true)
  _$$OTPResendRequestedImplCopyWith<_$OTPResendRequestedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OTPResetRequestedImplCopyWith<$Res> {
  factory _$$OTPResetRequestedImplCopyWith(_$OTPResetRequestedImpl value,
          $Res Function(_$OTPResetRequestedImpl) then) =
      __$$OTPResetRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$OTPResetRequestedImplCopyWithImpl<$Res>
    extends _$OTPEventCopyWithImpl<$Res, _$OTPResetRequestedImpl>
    implements _$$OTPResetRequestedImplCopyWith<$Res> {
  __$$OTPResetRequestedImplCopyWithImpl(_$OTPResetRequestedImpl _value,
      $Res Function(_$OTPResetRequestedImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$OTPResetRequestedImpl implements OTPResetRequested {
  const _$OTPResetRequestedImpl();

  @override
  String toString() {
    return 'OTPEvent.reset()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$OTPResetRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String phone, String countryCode) sendOTP,
    required TResult Function(String phone, String countryCode, String otpCode)
        verifyOTP,
    required TResult Function(String phone, String countryCode) resendOTP,
    required TResult Function() reset,
  }) {
    return reset();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String phone, String countryCode)? sendOTP,
    TResult? Function(String phone, String countryCode, String otpCode)?
        verifyOTP,
    TResult? Function(String phone, String countryCode)? resendOTP,
    TResult? Function()? reset,
  }) {
    return reset?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String phone, String countryCode)? sendOTP,
    TResult Function(String phone, String countryCode, String otpCode)?
        verifyOTP,
    TResult Function(String phone, String countryCode)? resendOTP,
    TResult Function()? reset,
    required TResult orElse(),
  }) {
    if (reset != null) {
      return reset();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(OTPSendRequested value) sendOTP,
    required TResult Function(OTPVerifyRequested value) verifyOTP,
    required TResult Function(OTPResendRequested value) resendOTP,
    required TResult Function(OTPResetRequested value) reset,
  }) {
    return reset(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(OTPSendRequested value)? sendOTP,
    TResult? Function(OTPVerifyRequested value)? verifyOTP,
    TResult? Function(OTPResendRequested value)? resendOTP,
    TResult? Function(OTPResetRequested value)? reset,
  }) {
    return reset?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(OTPSendRequested value)? sendOTP,
    TResult Function(OTPVerifyRequested value)? verifyOTP,
    TResult Function(OTPResendRequested value)? resendOTP,
    TResult Function(OTPResetRequested value)? reset,
    required TResult orElse(),
  }) {
    if (reset != null) {
      return reset(this);
    }
    return orElse();
  }
}

abstract class OTPResetRequested implements OTPEvent {
  const factory OTPResetRequested() = _$OTPResetRequestedImpl;
}
