// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_phone_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PhoneCheckRequestImpl _$$PhoneCheckRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$PhoneCheckRequestImpl(
      phone: json['phone'] as String,
      countryCode: json['country_code'] as String,
    );

Map<String, dynamic> _$$PhoneCheckRequestImplToJson(
        _$PhoneCheckRequestImpl instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'country_code': instance.countryCode,
    };

_$PhoneCheckResponseImpl _$$PhoneCheckResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$PhoneCheckResponseImpl(
      exists: json['exists'] as bool,
      canRegister: json['can_register'] as bool,
      formattedPhone: json['formatted_phone'] as String,
    );

Map<String, dynamic> _$$PhoneCheckResponseImplToJson(
        _$PhoneCheckResponseImpl instance) =>
    <String, dynamic>{
      'exists': instance.exists,
      'can_register': instance.canRegister,
      'formatted_phone': instance.formattedPhone,
    };

_$OTPSendRequestImpl _$$OTPSendRequestImplFromJson(Map<String, dynamic> json) =>
    _$OTPSendRequestImpl(
      phone: json['phone'] as String,
      purpose: json['purpose'] as String? ?? 'registration',
    );

Map<String, dynamic> _$$OTPSendRequestImplToJson(
        _$OTPSendRequestImpl instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'purpose': instance.purpose,
    };

_$OTPSendResponseImpl _$$OTPSendResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$OTPSendResponseImpl(
      otpId: json['otp_id'] as String,
      expiresAt: DateTime.parse(json['expires_at'] as String),
      retryAfter: (json['retry_after'] as num?)?.toInt() ?? 60,
    );

Map<String, dynamic> _$$OTPSendResponseImplToJson(
        _$OTPSendResponseImpl instance) =>
    <String, dynamic>{
      'otp_id': instance.otpId,
      'expires_at': instance.expiresAt.toIso8601String(),
      'retry_after': instance.retryAfter,
    };

_$OTPVerifyRequestImpl _$$OTPVerifyRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$OTPVerifyRequestImpl(
      otpId: json['otp_id'] as String,
      code: json['code'] as String,
    );

Map<String, dynamic> _$$OTPVerifyRequestImplToJson(
        _$OTPVerifyRequestImpl instance) =>
    <String, dynamic>{
      'otp_id': instance.otpId,
      'code': instance.code,
    };

_$OTPVerifyResponseImpl _$$OTPVerifyResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$OTPVerifyResponseImpl(
      verified: json['verified'] as bool,
      phoneToken: json['phone_token'] as String,
    );

Map<String, dynamic> _$$OTPVerifyResponseImplToJson(
        _$OTPVerifyResponseImpl instance) =>
    <String, dynamic>{
      'verified': instance.verified,
      'phone_token': instance.phoneToken,
    };

_$PhoneRegisterRequestImpl _$$PhoneRegisterRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$PhoneRegisterRequestImpl(
      phoneToken: json['phone_token'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      email: json['email'] as String?,
      pin: json['pin'] as String,
      countryCode: json['country_code'] as String,
      preferredLanguage: json['preferred_language'] as String? ?? 'fr',
    );

Map<String, dynamic> _$$PhoneRegisterRequestImplToJson(
        _$PhoneRegisterRequestImpl instance) =>
    <String, dynamic>{
      'phone_token': instance.phoneToken,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'pin': instance.pin,
      'country_code': instance.countryCode,
      'preferred_language': instance.preferredLanguage,
    };

_$PhoneRegisterResponseImpl _$$PhoneRegisterResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$PhoneRegisterResponseImpl(
      user: UserPhoneModel.fromJson(json['user'] as Map<String, dynamic>),
      tokens: TokenResponse.fromJson(json['tokens'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PhoneRegisterResponseImplToJson(
        _$PhoneRegisterResponseImpl instance) =>
    <String, dynamic>{
      'user': instance.user,
      'tokens': instance.tokens,
    };

_$PhoneLoginRequestImpl _$$PhoneLoginRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$PhoneLoginRequestImpl(
      phone: json['phone'] as String,
      pin: json['pin'] as String,
    );

Map<String, dynamic> _$$PhoneLoginRequestImplToJson(
        _$PhoneLoginRequestImpl instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'pin': instance.pin,
    };

_$PhoneLoginResponseImpl _$$PhoneLoginResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$PhoneLoginResponseImpl(
      user: UserPhoneModel.fromJson(json['user'] as Map<String, dynamic>),
      tokens: TokenResponse.fromJson(json['tokens'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PhoneLoginResponseImplToJson(
        _$PhoneLoginResponseImpl instance) =>
    <String, dynamic>{
      'user': instance.user,
      'tokens': instance.tokens,
    };

_$PINResetRequestImpl _$$PINResetRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$PINResetRequestImpl(
      phone: json['phone'] as String,
    );

Map<String, dynamic> _$$PINResetRequestImplToJson(
        _$PINResetRequestImpl instance) =>
    <String, dynamic>{
      'phone': instance.phone,
    };

_$PINResetConfirmRequestImpl _$$PINResetConfirmRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$PINResetConfirmRequestImpl(
      phoneToken: json['phone_token'] as String,
      newPin: json['new_pin'] as String,
    );

Map<String, dynamic> _$$PINResetConfirmRequestImplToJson(
        _$PINResetConfirmRequestImpl instance) =>
    <String, dynamic>{
      'phone_token': instance.phoneToken,
      'new_pin': instance.newPin,
    };

_$UserPhoneModelImpl _$$UserPhoneModelImplFromJson(Map<String, dynamic> json) =>
    _$UserPhoneModelImpl(
      id: json['id'] as String,
      phone: json['phone'] as String,
      phoneVerified: json['phone_verified'] as bool,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      email: json['email'] as String?,
      emailVerified: json['email_verified'] as bool? ?? false,
      countryCode: json['country_code'] as String,
      preferredLanguage: json['preferred_language'] as String? ?? 'fr',
      isActive: json['is_active'] as bool? ?? true,
      isBlocked: json['is_blocked'] as bool? ?? false,
      kycLevel: (json['kyc_level'] as num?)?.toInt() ?? 0,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$UserPhoneModelImplToJson(
        _$UserPhoneModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'phone': instance.phone,
      'phone_verified': instance.phoneVerified,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'email_verified': instance.emailVerified,
      'country_code': instance.countryCode,
      'preferred_language': instance.preferredLanguage,
      'is_active': instance.isActive,
      'is_blocked': instance.isBlocked,
      'kyc_level': instance.kycLevel,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

_$TokenResponseImpl _$$TokenResponseImplFromJson(Map<String, dynamic> json) =>
    _$TokenResponseImpl(
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String,
      tokenType: json['token_type'] as String? ?? 'bearer',
      expiresIn: (json['expires_in'] as num).toInt(),
    );

Map<String, dynamic> _$$TokenResponseImplToJson(_$TokenResponseImpl instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'refresh_token': instance.refreshToken,
      'token_type': instance.tokenType,
      'expires_in': instance.expiresIn,
    };
