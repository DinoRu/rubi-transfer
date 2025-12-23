// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: json['id'] as String,
      email: json['email'] as String?,
      fullName: json['full_name'] as String?,
      phone: json['phone'] as String,
      preferredLanguage: json['preferred_language'] as String? ?? 'fr',
      role: $enumDecode(_$UserRoleEnumMap, json['role']),
      status: $enumDecode(_$UserStatusEnumMap, json['status']),
      countryCode: json['country_code'] as String,
      isActive: json['is_active'] as bool,
      isVerified: json['is_phone_verified'] as bool,
      isEmailVerified: json['is_email_verified'] as bool,
      isSuperuser: json['is_superuser'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      transferCount: (json['transfer_count'] as num?)?.toInt(),
      totalSent: (json['total_sent'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'full_name': instance.fullName,
      'phone': instance.phone,
      'preferred_language': instance.preferredLanguage,
      'role': _$UserRoleEnumMap[instance.role]!,
      'status': _$UserStatusEnumMap[instance.status]!,
      'country_code': instance.countryCode,
      'is_active': instance.isActive,
      'is_phone_verified': instance.isVerified,
      'is_email_verified': instance.isEmailVerified,
      'is_superuser': instance.isSuperuser,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'transfer_count': instance.transferCount,
      'total_sent': instance.totalSent,
    };

const _$UserRoleEnumMap = {
  UserRole.user: 'user',
  UserRole.agent: 'agent',
  UserRole.admin: 'admin',
  UserRole.superAdmin: 'super_admin',
};

const _$UserStatusEnumMap = {
  UserStatus.active: 'active',
  UserStatus.inactive: 'inactive',
  UserStatus.suspended: 'suspended',
  UserStatus.pending: 'pending',
};

_$UserDetailModelImpl _$$UserDetailModelImplFromJson(
        Map<String, dynamic> json) =>
    _$UserDetailModelImpl(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      stats: UserStats.fromJson(json['stats'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$UserDetailModelImplToJson(
        _$UserDetailModelImpl instance) =>
    <String, dynamic>{
      'user': instance.user,
      'stats': instance.stats,
    };

_$UserStatsImpl _$$UserStatsImplFromJson(Map<String, dynamic> json) =>
    _$UserStatsImpl(
      totalTransfers: (json['total_transfers'] as num).toInt(),
      completedTransfers: (json['completed_transfers'] as num).toInt(),
      pendingTransfers: (json['pending_transfers'] as num).toInt(),
      totalAmountSent: (json['total_amount_sent'] as num).toDouble(),
      totalFeesPaid: (json['total_fees_paid'] as num).toDouble(),
      favoriteCurrency: json['favorite_currency'] as String?,
      accountAgeDays: (json['account_age_days'] as num).toInt(),
    );

Map<String, dynamic> _$$UserStatsImplToJson(_$UserStatsImpl instance) =>
    <String, dynamic>{
      'total_transfers': instance.totalTransfers,
      'completed_transfers': instance.completedTransfers,
      'pending_transfers': instance.pendingTransfers,
      'total_amount_sent': instance.totalAmountSent,
      'total_fees_paid': instance.totalFeesPaid,
      'favorite_currency': instance.favoriteCurrency,
      'account_age_days': instance.accountAgeDays,
    };

_$UpdateProfileRequestImpl _$$UpdateProfileRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateProfileRequestImpl(
      fullName: json['full_name'] as String?,
      phone: json['phone'] as String?,
      preferredLanguage: json['preferred_language'] as String?,
    );

Map<String, dynamic> _$$UpdateProfileRequestImplToJson(
        _$UpdateProfileRequestImpl instance) =>
    <String, dynamic>{
      'full_name': instance.fullName,
      'phone': instance.phone,
      'preferred_language': instance.preferredLanguage,
    };
