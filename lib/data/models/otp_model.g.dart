// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SendOTPRequestImpl _$$SendOTPRequestImplFromJson(Map<String, dynamic> json) =>
    _$SendOTPRequestImpl(
      phone: json['phone'] as String,
      countryCode: json['country_code'] as String,
    );

Map<String, dynamic> _$$SendOTPRequestImplToJson(
        _$SendOTPRequestImpl instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'country_code': instance.countryCode,
    };

_$VerifyOTPRequestImpl _$$VerifyOTPRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$VerifyOTPRequestImpl(
      phone: json['phone'] as String,
      countryCode: json['country_code'] as String,
      otpCode: json['otp_code'] as String,
    );

Map<String, dynamic> _$$VerifyOTPRequestImplToJson(
        _$VerifyOTPRequestImpl instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'country_code': instance.countryCode,
      'otp_code': instance.otpCode,
    };

_$SendOTPResponseImpl _$$SendOTPResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$SendOTPResponseImpl(
      otpId: json['otp_id'] as String,
      phone: json['phone'] as String,
      countryCode: json['country_code'] as String,
      expiresAt: json['expires_at'] as String,
      expiresInSeconds: (json['expires_in_seconds'] as num).toInt(),
      userExists: json['user_exists'] as bool,
      devCode: json['dev_code'] as String?,
    );

Map<String, dynamic> _$$SendOTPResponseImplToJson(
        _$SendOTPResponseImpl instance) =>
    <String, dynamic>{
      'otp_id': instance.otpId,
      'phone': instance.phone,
      'country_code': instance.countryCode,
      'expires_at': instance.expiresAt,
      'expires_in_seconds': instance.expiresInSeconds,
      'user_exists': instance.userExists,
      'dev_code': instance.devCode,
    };
