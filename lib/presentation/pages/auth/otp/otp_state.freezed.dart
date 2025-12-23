// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'otp_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$OTPState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() sending,
    required TResult Function(SendOTPResponse otpData, String message) sent,
    required TResult Function() verifying,
    required TResult Function(UserModel user, TokenResponse tokens,
            bool isNewUser, String message)
        verified,
    required TResult Function(
            String message, String? errorCode, int? attemptsRemaining)
        error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? sending,
    TResult? Function(SendOTPResponse otpData, String message)? sent,
    TResult? Function()? verifying,
    TResult? Function(UserModel user, TokenResponse tokens, bool isNewUser,
            String message)?
        verified,
    TResult? Function(
            String message, String? errorCode, int? attemptsRemaining)?
        error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? sending,
    TResult Function(SendOTPResponse otpData, String message)? sent,
    TResult Function()? verifying,
    TResult Function(UserModel user, TokenResponse tokens, bool isNewUser,
            String message)?
        verified,
    TResult Function(String message, String? errorCode, int? attemptsRemaining)?
        error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(OTPInitial value) initial,
    required TResult Function(OTPSending value) sending,
    required TResult Function(OTPSent value) sent,
    required TResult Function(OTPVerifying value) verifying,
    required TResult Function(OTPVerified value) verified,
    required TResult Function(OTPError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(OTPInitial value)? initial,
    TResult? Function(OTPSending value)? sending,
    TResult? Function(OTPSent value)? sent,
    TResult? Function(OTPVerifying value)? verifying,
    TResult? Function(OTPVerified value)? verified,
    TResult? Function(OTPError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(OTPInitial value)? initial,
    TResult Function(OTPSending value)? sending,
    TResult Function(OTPSent value)? sent,
    TResult Function(OTPVerifying value)? verifying,
    TResult Function(OTPVerified value)? verified,
    TResult Function(OTPError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OTPStateCopyWith<$Res> {
  factory $OTPStateCopyWith(OTPState value, $Res Function(OTPState) then) =
      _$OTPStateCopyWithImpl<$Res, OTPState>;
}

/// @nodoc
class _$OTPStateCopyWithImpl<$Res, $Val extends OTPState>
    implements $OTPStateCopyWith<$Res> {
  _$OTPStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$OTPInitialImplCopyWith<$Res> {
  factory _$$OTPInitialImplCopyWith(
          _$OTPInitialImpl value, $Res Function(_$OTPInitialImpl) then) =
      __$$OTPInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$OTPInitialImplCopyWithImpl<$Res>
    extends _$OTPStateCopyWithImpl<$Res, _$OTPInitialImpl>
    implements _$$OTPInitialImplCopyWith<$Res> {
  __$$OTPInitialImplCopyWithImpl(
      _$OTPInitialImpl _value, $Res Function(_$OTPInitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$OTPInitialImpl implements OTPInitial {
  const _$OTPInitialImpl();

  @override
  String toString() {
    return 'OTPState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$OTPInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() sending,
    required TResult Function(SendOTPResponse otpData, String message) sent,
    required TResult Function() verifying,
    required TResult Function(UserModel user, TokenResponse tokens,
            bool isNewUser, String message)
        verified,
    required TResult Function(
            String message, String? errorCode, int? attemptsRemaining)
        error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? sending,
    TResult? Function(SendOTPResponse otpData, String message)? sent,
    TResult? Function()? verifying,
    TResult? Function(UserModel user, TokenResponse tokens, bool isNewUser,
            String message)?
        verified,
    TResult? Function(
            String message, String? errorCode, int? attemptsRemaining)?
        error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? sending,
    TResult Function(SendOTPResponse otpData, String message)? sent,
    TResult Function()? verifying,
    TResult Function(UserModel user, TokenResponse tokens, bool isNewUser,
            String message)?
        verified,
    TResult Function(String message, String? errorCode, int? attemptsRemaining)?
        error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(OTPInitial value) initial,
    required TResult Function(OTPSending value) sending,
    required TResult Function(OTPSent value) sent,
    required TResult Function(OTPVerifying value) verifying,
    required TResult Function(OTPVerified value) verified,
    required TResult Function(OTPError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(OTPInitial value)? initial,
    TResult? Function(OTPSending value)? sending,
    TResult? Function(OTPSent value)? sent,
    TResult? Function(OTPVerifying value)? verifying,
    TResult? Function(OTPVerified value)? verified,
    TResult? Function(OTPError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(OTPInitial value)? initial,
    TResult Function(OTPSending value)? sending,
    TResult Function(OTPSent value)? sent,
    TResult Function(OTPVerifying value)? verifying,
    TResult Function(OTPVerified value)? verified,
    TResult Function(OTPError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class OTPInitial implements OTPState {
  const factory OTPInitial() = _$OTPInitialImpl;
}

/// @nodoc
abstract class _$$OTPSendingImplCopyWith<$Res> {
  factory _$$OTPSendingImplCopyWith(
          _$OTPSendingImpl value, $Res Function(_$OTPSendingImpl) then) =
      __$$OTPSendingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$OTPSendingImplCopyWithImpl<$Res>
    extends _$OTPStateCopyWithImpl<$Res, _$OTPSendingImpl>
    implements _$$OTPSendingImplCopyWith<$Res> {
  __$$OTPSendingImplCopyWithImpl(
      _$OTPSendingImpl _value, $Res Function(_$OTPSendingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$OTPSendingImpl implements OTPSending {
  const _$OTPSendingImpl();

  @override
  String toString() {
    return 'OTPState.sending()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$OTPSendingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() sending,
    required TResult Function(SendOTPResponse otpData, String message) sent,
    required TResult Function() verifying,
    required TResult Function(UserModel user, TokenResponse tokens,
            bool isNewUser, String message)
        verified,
    required TResult Function(
            String message, String? errorCode, int? attemptsRemaining)
        error,
  }) {
    return sending();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? sending,
    TResult? Function(SendOTPResponse otpData, String message)? sent,
    TResult? Function()? verifying,
    TResult? Function(UserModel user, TokenResponse tokens, bool isNewUser,
            String message)?
        verified,
    TResult? Function(
            String message, String? errorCode, int? attemptsRemaining)?
        error,
  }) {
    return sending?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? sending,
    TResult Function(SendOTPResponse otpData, String message)? sent,
    TResult Function()? verifying,
    TResult Function(UserModel user, TokenResponse tokens, bool isNewUser,
            String message)?
        verified,
    TResult Function(String message, String? errorCode, int? attemptsRemaining)?
        error,
    required TResult orElse(),
  }) {
    if (sending != null) {
      return sending();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(OTPInitial value) initial,
    required TResult Function(OTPSending value) sending,
    required TResult Function(OTPSent value) sent,
    required TResult Function(OTPVerifying value) verifying,
    required TResult Function(OTPVerified value) verified,
    required TResult Function(OTPError value) error,
  }) {
    return sending(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(OTPInitial value)? initial,
    TResult? Function(OTPSending value)? sending,
    TResult? Function(OTPSent value)? sent,
    TResult? Function(OTPVerifying value)? verifying,
    TResult? Function(OTPVerified value)? verified,
    TResult? Function(OTPError value)? error,
  }) {
    return sending?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(OTPInitial value)? initial,
    TResult Function(OTPSending value)? sending,
    TResult Function(OTPSent value)? sent,
    TResult Function(OTPVerifying value)? verifying,
    TResult Function(OTPVerified value)? verified,
    TResult Function(OTPError value)? error,
    required TResult orElse(),
  }) {
    if (sending != null) {
      return sending(this);
    }
    return orElse();
  }
}

abstract class OTPSending implements OTPState {
  const factory OTPSending() = _$OTPSendingImpl;
}

/// @nodoc
abstract class _$$OTPSentImplCopyWith<$Res> {
  factory _$$OTPSentImplCopyWith(
          _$OTPSentImpl value, $Res Function(_$OTPSentImpl) then) =
      __$$OTPSentImplCopyWithImpl<$Res>;
  @useResult
  $Res call({SendOTPResponse otpData, String message});

  $SendOTPResponseCopyWith<$Res> get otpData;
}

/// @nodoc
class __$$OTPSentImplCopyWithImpl<$Res>
    extends _$OTPStateCopyWithImpl<$Res, _$OTPSentImpl>
    implements _$$OTPSentImplCopyWith<$Res> {
  __$$OTPSentImplCopyWithImpl(
      _$OTPSentImpl _value, $Res Function(_$OTPSentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otpData = null,
    Object? message = null,
  }) {
    return _then(_$OTPSentImpl(
      otpData: null == otpData
          ? _value.otpData
          : otpData // ignore: cast_nullable_to_non_nullable
              as SendOTPResponse,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $SendOTPResponseCopyWith<$Res> get otpData {
    return $SendOTPResponseCopyWith<$Res>(_value.otpData, (value) {
      return _then(_value.copyWith(otpData: value));
    });
  }
}

/// @nodoc

class _$OTPSentImpl implements OTPSent {
  const _$OTPSentImpl({required this.otpData, required this.message});

  @override
  final SendOTPResponse otpData;
  @override
  final String message;

  @override
  String toString() {
    return 'OTPState.sent(otpData: $otpData, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OTPSentImpl &&
            (identical(other.otpData, otpData) || other.otpData == otpData) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, otpData, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OTPSentImplCopyWith<_$OTPSentImpl> get copyWith =>
      __$$OTPSentImplCopyWithImpl<_$OTPSentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() sending,
    required TResult Function(SendOTPResponse otpData, String message) sent,
    required TResult Function() verifying,
    required TResult Function(UserModel user, TokenResponse tokens,
            bool isNewUser, String message)
        verified,
    required TResult Function(
            String message, String? errorCode, int? attemptsRemaining)
        error,
  }) {
    return sent(otpData, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? sending,
    TResult? Function(SendOTPResponse otpData, String message)? sent,
    TResult? Function()? verifying,
    TResult? Function(UserModel user, TokenResponse tokens, bool isNewUser,
            String message)?
        verified,
    TResult? Function(
            String message, String? errorCode, int? attemptsRemaining)?
        error,
  }) {
    return sent?.call(otpData, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? sending,
    TResult Function(SendOTPResponse otpData, String message)? sent,
    TResult Function()? verifying,
    TResult Function(UserModel user, TokenResponse tokens, bool isNewUser,
            String message)?
        verified,
    TResult Function(String message, String? errorCode, int? attemptsRemaining)?
        error,
    required TResult orElse(),
  }) {
    if (sent != null) {
      return sent(otpData, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(OTPInitial value) initial,
    required TResult Function(OTPSending value) sending,
    required TResult Function(OTPSent value) sent,
    required TResult Function(OTPVerifying value) verifying,
    required TResult Function(OTPVerified value) verified,
    required TResult Function(OTPError value) error,
  }) {
    return sent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(OTPInitial value)? initial,
    TResult? Function(OTPSending value)? sending,
    TResult? Function(OTPSent value)? sent,
    TResult? Function(OTPVerifying value)? verifying,
    TResult? Function(OTPVerified value)? verified,
    TResult? Function(OTPError value)? error,
  }) {
    return sent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(OTPInitial value)? initial,
    TResult Function(OTPSending value)? sending,
    TResult Function(OTPSent value)? sent,
    TResult Function(OTPVerifying value)? verifying,
    TResult Function(OTPVerified value)? verified,
    TResult Function(OTPError value)? error,
    required TResult orElse(),
  }) {
    if (sent != null) {
      return sent(this);
    }
    return orElse();
  }
}

abstract class OTPSent implements OTPState {
  const factory OTPSent(
      {required final SendOTPResponse otpData,
      required final String message}) = _$OTPSentImpl;

  SendOTPResponse get otpData;
  String get message;
  @JsonKey(ignore: true)
  _$$OTPSentImplCopyWith<_$OTPSentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OTPVerifyingImplCopyWith<$Res> {
  factory _$$OTPVerifyingImplCopyWith(
          _$OTPVerifyingImpl value, $Res Function(_$OTPVerifyingImpl) then) =
      __$$OTPVerifyingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$OTPVerifyingImplCopyWithImpl<$Res>
    extends _$OTPStateCopyWithImpl<$Res, _$OTPVerifyingImpl>
    implements _$$OTPVerifyingImplCopyWith<$Res> {
  __$$OTPVerifyingImplCopyWithImpl(
      _$OTPVerifyingImpl _value, $Res Function(_$OTPVerifyingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$OTPVerifyingImpl implements OTPVerifying {
  const _$OTPVerifyingImpl();

  @override
  String toString() {
    return 'OTPState.verifying()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$OTPVerifyingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() sending,
    required TResult Function(SendOTPResponse otpData, String message) sent,
    required TResult Function() verifying,
    required TResult Function(UserModel user, TokenResponse tokens,
            bool isNewUser, String message)
        verified,
    required TResult Function(
            String message, String? errorCode, int? attemptsRemaining)
        error,
  }) {
    return verifying();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? sending,
    TResult? Function(SendOTPResponse otpData, String message)? sent,
    TResult? Function()? verifying,
    TResult? Function(UserModel user, TokenResponse tokens, bool isNewUser,
            String message)?
        verified,
    TResult? Function(
            String message, String? errorCode, int? attemptsRemaining)?
        error,
  }) {
    return verifying?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? sending,
    TResult Function(SendOTPResponse otpData, String message)? sent,
    TResult Function()? verifying,
    TResult Function(UserModel user, TokenResponse tokens, bool isNewUser,
            String message)?
        verified,
    TResult Function(String message, String? errorCode, int? attemptsRemaining)?
        error,
    required TResult orElse(),
  }) {
    if (verifying != null) {
      return verifying();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(OTPInitial value) initial,
    required TResult Function(OTPSending value) sending,
    required TResult Function(OTPSent value) sent,
    required TResult Function(OTPVerifying value) verifying,
    required TResult Function(OTPVerified value) verified,
    required TResult Function(OTPError value) error,
  }) {
    return verifying(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(OTPInitial value)? initial,
    TResult? Function(OTPSending value)? sending,
    TResult? Function(OTPSent value)? sent,
    TResult? Function(OTPVerifying value)? verifying,
    TResult? Function(OTPVerified value)? verified,
    TResult? Function(OTPError value)? error,
  }) {
    return verifying?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(OTPInitial value)? initial,
    TResult Function(OTPSending value)? sending,
    TResult Function(OTPSent value)? sent,
    TResult Function(OTPVerifying value)? verifying,
    TResult Function(OTPVerified value)? verified,
    TResult Function(OTPError value)? error,
    required TResult orElse(),
  }) {
    if (verifying != null) {
      return verifying(this);
    }
    return orElse();
  }
}

abstract class OTPVerifying implements OTPState {
  const factory OTPVerifying() = _$OTPVerifyingImpl;
}

/// @nodoc
abstract class _$$OTPVerifiedImplCopyWith<$Res> {
  factory _$$OTPVerifiedImplCopyWith(
          _$OTPVerifiedImpl value, $Res Function(_$OTPVerifiedImpl) then) =
      __$$OTPVerifiedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {UserModel user, TokenResponse tokens, bool isNewUser, String message});

  $UserModelCopyWith<$Res> get user;
  $TokenResponseCopyWith<$Res> get tokens;
}

/// @nodoc
class __$$OTPVerifiedImplCopyWithImpl<$Res>
    extends _$OTPStateCopyWithImpl<$Res, _$OTPVerifiedImpl>
    implements _$$OTPVerifiedImplCopyWith<$Res> {
  __$$OTPVerifiedImplCopyWithImpl(
      _$OTPVerifiedImpl _value, $Res Function(_$OTPVerifiedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? tokens = null,
    Object? isNewUser = null,
    Object? message = null,
  }) {
    return _then(_$OTPVerifiedImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel,
      tokens: null == tokens
          ? _value.tokens
          : tokens // ignore: cast_nullable_to_non_nullable
              as TokenResponse,
      isNewUser: null == isNewUser
          ? _value.isNewUser
          : isNewUser // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res> get user {
    return $UserModelCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value));
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $TokenResponseCopyWith<$Res> get tokens {
    return $TokenResponseCopyWith<$Res>(_value.tokens, (value) {
      return _then(_value.copyWith(tokens: value));
    });
  }
}

/// @nodoc

class _$OTPVerifiedImpl implements OTPVerified {
  const _$OTPVerifiedImpl(
      {required this.user,
      required this.tokens,
      required this.isNewUser,
      required this.message});

  @override
  final UserModel user;
  @override
  final TokenResponse tokens;
  @override
  final bool isNewUser;
  @override
  final String message;

  @override
  String toString() {
    return 'OTPState.verified(user: $user, tokens: $tokens, isNewUser: $isNewUser, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OTPVerifiedImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.tokens, tokens) || other.tokens == tokens) &&
            (identical(other.isNewUser, isNewUser) ||
                other.isNewUser == isNewUser) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, user, tokens, isNewUser, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OTPVerifiedImplCopyWith<_$OTPVerifiedImpl> get copyWith =>
      __$$OTPVerifiedImplCopyWithImpl<_$OTPVerifiedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() sending,
    required TResult Function(SendOTPResponse otpData, String message) sent,
    required TResult Function() verifying,
    required TResult Function(UserModel user, TokenResponse tokens,
            bool isNewUser, String message)
        verified,
    required TResult Function(
            String message, String? errorCode, int? attemptsRemaining)
        error,
  }) {
    return verified(user, tokens, isNewUser, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? sending,
    TResult? Function(SendOTPResponse otpData, String message)? sent,
    TResult? Function()? verifying,
    TResult? Function(UserModel user, TokenResponse tokens, bool isNewUser,
            String message)?
        verified,
    TResult? Function(
            String message, String? errorCode, int? attemptsRemaining)?
        error,
  }) {
    return verified?.call(user, tokens, isNewUser, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? sending,
    TResult Function(SendOTPResponse otpData, String message)? sent,
    TResult Function()? verifying,
    TResult Function(UserModel user, TokenResponse tokens, bool isNewUser,
            String message)?
        verified,
    TResult Function(String message, String? errorCode, int? attemptsRemaining)?
        error,
    required TResult orElse(),
  }) {
    if (verified != null) {
      return verified(user, tokens, isNewUser, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(OTPInitial value) initial,
    required TResult Function(OTPSending value) sending,
    required TResult Function(OTPSent value) sent,
    required TResult Function(OTPVerifying value) verifying,
    required TResult Function(OTPVerified value) verified,
    required TResult Function(OTPError value) error,
  }) {
    return verified(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(OTPInitial value)? initial,
    TResult? Function(OTPSending value)? sending,
    TResult? Function(OTPSent value)? sent,
    TResult? Function(OTPVerifying value)? verifying,
    TResult? Function(OTPVerified value)? verified,
    TResult? Function(OTPError value)? error,
  }) {
    return verified?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(OTPInitial value)? initial,
    TResult Function(OTPSending value)? sending,
    TResult Function(OTPSent value)? sent,
    TResult Function(OTPVerifying value)? verifying,
    TResult Function(OTPVerified value)? verified,
    TResult Function(OTPError value)? error,
    required TResult orElse(),
  }) {
    if (verified != null) {
      return verified(this);
    }
    return orElse();
  }
}

abstract class OTPVerified implements OTPState {
  const factory OTPVerified(
      {required final UserModel user,
      required final TokenResponse tokens,
      required final bool isNewUser,
      required final String message}) = _$OTPVerifiedImpl;

  UserModel get user;
  TokenResponse get tokens;
  bool get isNewUser;
  String get message;
  @JsonKey(ignore: true)
  _$$OTPVerifiedImplCopyWith<_$OTPVerifiedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OTPErrorImplCopyWith<$Res> {
  factory _$$OTPErrorImplCopyWith(
          _$OTPErrorImpl value, $Res Function(_$OTPErrorImpl) then) =
      __$$OTPErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message, String? errorCode, int? attemptsRemaining});
}

/// @nodoc
class __$$OTPErrorImplCopyWithImpl<$Res>
    extends _$OTPStateCopyWithImpl<$Res, _$OTPErrorImpl>
    implements _$$OTPErrorImplCopyWith<$Res> {
  __$$OTPErrorImplCopyWithImpl(
      _$OTPErrorImpl _value, $Res Function(_$OTPErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? errorCode = freezed,
    Object? attemptsRemaining = freezed,
  }) {
    return _then(_$OTPErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      errorCode: freezed == errorCode
          ? _value.errorCode
          : errorCode // ignore: cast_nullable_to_non_nullable
              as String?,
      attemptsRemaining: freezed == attemptsRemaining
          ? _value.attemptsRemaining
          : attemptsRemaining // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$OTPErrorImpl implements OTPError {
  const _$OTPErrorImpl(
      {required this.message, this.errorCode, this.attemptsRemaining});

  @override
  final String message;
  @override
  final String? errorCode;
  @override
  final int? attemptsRemaining;

  @override
  String toString() {
    return 'OTPState.error(message: $message, errorCode: $errorCode, attemptsRemaining: $attemptsRemaining)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OTPErrorImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.errorCode, errorCode) ||
                other.errorCode == errorCode) &&
            (identical(other.attemptsRemaining, attemptsRemaining) ||
                other.attemptsRemaining == attemptsRemaining));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, message, errorCode, attemptsRemaining);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OTPErrorImplCopyWith<_$OTPErrorImpl> get copyWith =>
      __$$OTPErrorImplCopyWithImpl<_$OTPErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() sending,
    required TResult Function(SendOTPResponse otpData, String message) sent,
    required TResult Function() verifying,
    required TResult Function(UserModel user, TokenResponse tokens,
            bool isNewUser, String message)
        verified,
    required TResult Function(
            String message, String? errorCode, int? attemptsRemaining)
        error,
  }) {
    return error(message, errorCode, attemptsRemaining);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? sending,
    TResult? Function(SendOTPResponse otpData, String message)? sent,
    TResult? Function()? verifying,
    TResult? Function(UserModel user, TokenResponse tokens, bool isNewUser,
            String message)?
        verified,
    TResult? Function(
            String message, String? errorCode, int? attemptsRemaining)?
        error,
  }) {
    return error?.call(message, errorCode, attemptsRemaining);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? sending,
    TResult Function(SendOTPResponse otpData, String message)? sent,
    TResult Function()? verifying,
    TResult Function(UserModel user, TokenResponse tokens, bool isNewUser,
            String message)?
        verified,
    TResult Function(String message, String? errorCode, int? attemptsRemaining)?
        error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message, errorCode, attemptsRemaining);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(OTPInitial value) initial,
    required TResult Function(OTPSending value) sending,
    required TResult Function(OTPSent value) sent,
    required TResult Function(OTPVerifying value) verifying,
    required TResult Function(OTPVerified value) verified,
    required TResult Function(OTPError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(OTPInitial value)? initial,
    TResult? Function(OTPSending value)? sending,
    TResult? Function(OTPSent value)? sent,
    TResult? Function(OTPVerifying value)? verifying,
    TResult? Function(OTPVerified value)? verified,
    TResult? Function(OTPError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(OTPInitial value)? initial,
    TResult Function(OTPSending value)? sending,
    TResult Function(OTPSent value)? sent,
    TResult Function(OTPVerifying value)? verifying,
    TResult Function(OTPVerified value)? verified,
    TResult Function(OTPError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class OTPError implements OTPState {
  const factory OTPError(
      {required final String message,
      final String? errorCode,
      final int? attemptsRemaining}) = _$OTPErrorImpl;

  String get message;
  String? get errorCode;
  int? get attemptsRemaining;
  @JsonKey(ignore: true)
  _$$OTPErrorImplCopyWith<_$OTPErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
