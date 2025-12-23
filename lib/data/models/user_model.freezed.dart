// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserModel _$UserModelFromJson(Map<String, dynamic> json) {
  return _UserModel.fromJson(json);
}

/// @nodoc
mixin _$UserModel {
  String get id => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'full_name')
  String? get fullName => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  @JsonKey(name: 'preferred_language')
  String get preferredLanguage => throw _privateConstructorUsedError;
  UserRole get role => throw _privateConstructorUsedError;
  UserStatus get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'country_code')
  String get countryCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_phone_verified')
  bool get isVerified => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_email_verified')
  bool get isEmailVerified => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_superuser')
  bool get isSuperuser => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt =>
      throw _privateConstructorUsedError; // Stats optionnels
  @JsonKey(name: 'transfer_count')
  int? get transferCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_sent')
  double? get totalSent => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserModelCopyWith<UserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) then) =
      _$UserModelCopyWithImpl<$Res, UserModel>;
  @useResult
  $Res call(
      {String id,
      String? email,
      @JsonKey(name: 'full_name') String? fullName,
      String phone,
      @JsonKey(name: 'preferred_language') String preferredLanguage,
      UserRole role,
      UserStatus status,
      @JsonKey(name: 'country_code') String countryCode,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'is_phone_verified') bool isVerified,
      @JsonKey(name: 'is_email_verified') bool isEmailVerified,
      @JsonKey(name: 'is_superuser') bool isSuperuser,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt,
      @JsonKey(name: 'transfer_count') int? transferCount,
      @JsonKey(name: 'total_sent') double? totalSent});
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res, $Val extends UserModel>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = freezed,
    Object? fullName = freezed,
    Object? phone = null,
    Object? preferredLanguage = null,
    Object? role = null,
    Object? status = null,
    Object? countryCode = null,
    Object? isActive = null,
    Object? isVerified = null,
    Object? isEmailVerified = null,
    Object? isSuperuser = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? transferCount = freezed,
    Object? totalSent = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      preferredLanguage: null == preferredLanguage
          ? _value.preferredLanguage
          : preferredLanguage // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as UserRole,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as UserStatus,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      isEmailVerified: null == isEmailVerified
          ? _value.isEmailVerified
          : isEmailVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuperuser: null == isSuperuser
          ? _value.isSuperuser
          : isSuperuser // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      transferCount: freezed == transferCount
          ? _value.transferCount
          : transferCount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalSent: freezed == totalSent
          ? _value.totalSent
          : totalSent // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserModelImplCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$$UserModelImplCopyWith(
          _$UserModelImpl value, $Res Function(_$UserModelImpl) then) =
      __$$UserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? email,
      @JsonKey(name: 'full_name') String? fullName,
      String phone,
      @JsonKey(name: 'preferred_language') String preferredLanguage,
      UserRole role,
      UserStatus status,
      @JsonKey(name: 'country_code') String countryCode,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'is_phone_verified') bool isVerified,
      @JsonKey(name: 'is_email_verified') bool isEmailVerified,
      @JsonKey(name: 'is_superuser') bool isSuperuser,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt,
      @JsonKey(name: 'transfer_count') int? transferCount,
      @JsonKey(name: 'total_sent') double? totalSent});
}

/// @nodoc
class __$$UserModelImplCopyWithImpl<$Res>
    extends _$UserModelCopyWithImpl<$Res, _$UserModelImpl>
    implements _$$UserModelImplCopyWith<$Res> {
  __$$UserModelImplCopyWithImpl(
      _$UserModelImpl _value, $Res Function(_$UserModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = freezed,
    Object? fullName = freezed,
    Object? phone = null,
    Object? preferredLanguage = null,
    Object? role = null,
    Object? status = null,
    Object? countryCode = null,
    Object? isActive = null,
    Object? isVerified = null,
    Object? isEmailVerified = null,
    Object? isSuperuser = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? transferCount = freezed,
    Object? totalSent = freezed,
  }) {
    return _then(_$UserModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      preferredLanguage: null == preferredLanguage
          ? _value.preferredLanguage
          : preferredLanguage // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as UserRole,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as UserStatus,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      isEmailVerified: null == isEmailVerified
          ? _value.isEmailVerified
          : isEmailVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuperuser: null == isSuperuser
          ? _value.isSuperuser
          : isSuperuser // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      transferCount: freezed == transferCount
          ? _value.transferCount
          : transferCount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalSent: freezed == totalSent
          ? _value.totalSent
          : totalSent // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserModelImpl extends _UserModel {
  const _$UserModelImpl(
      {required this.id,
      this.email,
      @JsonKey(name: 'full_name') this.fullName,
      required this.phone,
      @JsonKey(name: 'preferred_language') this.preferredLanguage = 'fr',
      required this.role,
      required this.status,
      @JsonKey(name: 'country_code') required this.countryCode,
      @JsonKey(name: 'is_active') required this.isActive,
      @JsonKey(name: 'is_phone_verified') required this.isVerified,
      @JsonKey(name: 'is_email_verified') required this.isEmailVerified,
      @JsonKey(name: 'is_superuser') this.isSuperuser = false,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt,
      @JsonKey(name: 'transfer_count') this.transferCount,
      @JsonKey(name: 'total_sent') this.totalSent})
      : super._();

  factory _$UserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? email;
  @override
  @JsonKey(name: 'full_name')
  final String? fullName;
  @override
  final String phone;
  @override
  @JsonKey(name: 'preferred_language')
  final String preferredLanguage;
  @override
  final UserRole role;
  @override
  final UserStatus status;
  @override
  @JsonKey(name: 'country_code')
  final String countryCode;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'is_phone_verified')
  final bool isVerified;
  @override
  @JsonKey(name: 'is_email_verified')
  final bool isEmailVerified;
  @override
  @JsonKey(name: 'is_superuser')
  final bool isSuperuser;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;
// Stats optionnels
  @override
  @JsonKey(name: 'transfer_count')
  final int? transferCount;
  @override
  @JsonKey(name: 'total_sent')
  final double? totalSent;

  @override
  String toString() {
    return 'UserModel(id: $id, email: $email, fullName: $fullName, phone: $phone, preferredLanguage: $preferredLanguage, role: $role, status: $status, countryCode: $countryCode, isActive: $isActive, isVerified: $isVerified, isEmailVerified: $isEmailVerified, isSuperuser: $isSuperuser, createdAt: $createdAt, updatedAt: $updatedAt, transferCount: $transferCount, totalSent: $totalSent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.preferredLanguage, preferredLanguage) ||
                other.preferredLanguage == preferredLanguage) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.isEmailVerified, isEmailVerified) ||
                other.isEmailVerified == isEmailVerified) &&
            (identical(other.isSuperuser, isSuperuser) ||
                other.isSuperuser == isSuperuser) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.transferCount, transferCount) ||
                other.transferCount == transferCount) &&
            (identical(other.totalSent, totalSent) ||
                other.totalSent == totalSent));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      email,
      fullName,
      phone,
      preferredLanguage,
      role,
      status,
      countryCode,
      isActive,
      isVerified,
      isEmailVerified,
      isSuperuser,
      createdAt,
      updatedAt,
      transferCount,
      totalSent);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      __$$UserModelImplCopyWithImpl<_$UserModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserModelImplToJson(
      this,
    );
  }
}

abstract class _UserModel extends UserModel {
  const factory _UserModel(
      {required final String id,
      final String? email,
      @JsonKey(name: 'full_name') final String? fullName,
      required final String phone,
      @JsonKey(name: 'preferred_language') final String preferredLanguage,
      required final UserRole role,
      required final UserStatus status,
      @JsonKey(name: 'country_code') required final String countryCode,
      @JsonKey(name: 'is_active') required final bool isActive,
      @JsonKey(name: 'is_phone_verified') required final bool isVerified,
      @JsonKey(name: 'is_email_verified') required final bool isEmailVerified,
      @JsonKey(name: 'is_superuser') final bool isSuperuser,
      @JsonKey(name: 'created_at') required final DateTime createdAt,
      @JsonKey(name: 'updated_at') required final DateTime updatedAt,
      @JsonKey(name: 'transfer_count') final int? transferCount,
      @JsonKey(name: 'total_sent') final double? totalSent}) = _$UserModelImpl;
  const _UserModel._() : super._();

  factory _UserModel.fromJson(Map<String, dynamic> json) =
      _$UserModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get email;
  @override
  @JsonKey(name: 'full_name')
  String? get fullName;
  @override
  String get phone;
  @override
  @JsonKey(name: 'preferred_language')
  String get preferredLanguage;
  @override
  UserRole get role;
  @override
  UserStatus get status;
  @override
  @JsonKey(name: 'country_code')
  String get countryCode;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;
  @override
  @JsonKey(name: 'is_phone_verified')
  bool get isVerified;
  @override
  @JsonKey(name: 'is_email_verified')
  bool get isEmailVerified;
  @override
  @JsonKey(name: 'is_superuser')
  bool get isSuperuser;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;
  @override // Stats optionnels
  @JsonKey(name: 'transfer_count')
  int? get transferCount;
  @override
  @JsonKey(name: 'total_sent')
  double? get totalSent;
  @override
  @JsonKey(ignore: true)
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserDetailModel _$UserDetailModelFromJson(Map<String, dynamic> json) {
  return _UserDetailModel.fromJson(json);
}

/// @nodoc
mixin _$UserDetailModel {
  UserModel get user => throw _privateConstructorUsedError;
  UserStats get stats => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserDetailModelCopyWith<UserDetailModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserDetailModelCopyWith<$Res> {
  factory $UserDetailModelCopyWith(
          UserDetailModel value, $Res Function(UserDetailModel) then) =
      _$UserDetailModelCopyWithImpl<$Res, UserDetailModel>;
  @useResult
  $Res call({UserModel user, UserStats stats});

  $UserModelCopyWith<$Res> get user;
  $UserStatsCopyWith<$Res> get stats;
}

/// @nodoc
class _$UserDetailModelCopyWithImpl<$Res, $Val extends UserDetailModel>
    implements $UserDetailModelCopyWith<$Res> {
  _$UserDetailModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? stats = null,
  }) {
    return _then(_value.copyWith(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel,
      stats: null == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as UserStats,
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
  $UserStatsCopyWith<$Res> get stats {
    return $UserStatsCopyWith<$Res>(_value.stats, (value) {
      return _then(_value.copyWith(stats: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserDetailModelImplCopyWith<$Res>
    implements $UserDetailModelCopyWith<$Res> {
  factory _$$UserDetailModelImplCopyWith(_$UserDetailModelImpl value,
          $Res Function(_$UserDetailModelImpl) then) =
      __$$UserDetailModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({UserModel user, UserStats stats});

  @override
  $UserModelCopyWith<$Res> get user;
  @override
  $UserStatsCopyWith<$Res> get stats;
}

/// @nodoc
class __$$UserDetailModelImplCopyWithImpl<$Res>
    extends _$UserDetailModelCopyWithImpl<$Res, _$UserDetailModelImpl>
    implements _$$UserDetailModelImplCopyWith<$Res> {
  __$$UserDetailModelImplCopyWithImpl(
      _$UserDetailModelImpl _value, $Res Function(_$UserDetailModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? stats = null,
  }) {
    return _then(_$UserDetailModelImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel,
      stats: null == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as UserStats,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserDetailModelImpl implements _UserDetailModel {
  const _$UserDetailModelImpl({required this.user, required this.stats});

  factory _$UserDetailModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserDetailModelImplFromJson(json);

  @override
  final UserModel user;
  @override
  final UserStats stats;

  @override
  String toString() {
    return 'UserDetailModel(user: $user, stats: $stats)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserDetailModelImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.stats, stats) || other.stats == stats));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, user, stats);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserDetailModelImplCopyWith<_$UserDetailModelImpl> get copyWith =>
      __$$UserDetailModelImplCopyWithImpl<_$UserDetailModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserDetailModelImplToJson(
      this,
    );
  }
}

abstract class _UserDetailModel implements UserDetailModel {
  const factory _UserDetailModel(
      {required final UserModel user,
      required final UserStats stats}) = _$UserDetailModelImpl;

  factory _UserDetailModel.fromJson(Map<String, dynamic> json) =
      _$UserDetailModelImpl.fromJson;

  @override
  UserModel get user;
  @override
  UserStats get stats;
  @override
  @JsonKey(ignore: true)
  _$$UserDetailModelImplCopyWith<_$UserDetailModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserStats _$UserStatsFromJson(Map<String, dynamic> json) {
  return _UserStats.fromJson(json);
}

/// @nodoc
mixin _$UserStats {
  @JsonKey(name: 'total_transfers')
  int get totalTransfers => throw _privateConstructorUsedError;
  @JsonKey(name: 'completed_transfers')
  int get completedTransfers => throw _privateConstructorUsedError;
  @JsonKey(name: 'pending_transfers')
  int get pendingTransfers => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_amount_sent')
  double get totalAmountSent => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_fees_paid')
  double get totalFeesPaid => throw _privateConstructorUsedError;
  @JsonKey(name: 'favorite_currency')
  String? get favoriteCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'account_age_days')
  int get accountAgeDays => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserStatsCopyWith<UserStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserStatsCopyWith<$Res> {
  factory $UserStatsCopyWith(UserStats value, $Res Function(UserStats) then) =
      _$UserStatsCopyWithImpl<$Res, UserStats>;
  @useResult
  $Res call(
      {@JsonKey(name: 'total_transfers') int totalTransfers,
      @JsonKey(name: 'completed_transfers') int completedTransfers,
      @JsonKey(name: 'pending_transfers') int pendingTransfers,
      @JsonKey(name: 'total_amount_sent') double totalAmountSent,
      @JsonKey(name: 'total_fees_paid') double totalFeesPaid,
      @JsonKey(name: 'favorite_currency') String? favoriteCurrency,
      @JsonKey(name: 'account_age_days') int accountAgeDays});
}

/// @nodoc
class _$UserStatsCopyWithImpl<$Res, $Val extends UserStats>
    implements $UserStatsCopyWith<$Res> {
  _$UserStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalTransfers = null,
    Object? completedTransfers = null,
    Object? pendingTransfers = null,
    Object? totalAmountSent = null,
    Object? totalFeesPaid = null,
    Object? favoriteCurrency = freezed,
    Object? accountAgeDays = null,
  }) {
    return _then(_value.copyWith(
      totalTransfers: null == totalTransfers
          ? _value.totalTransfers
          : totalTransfers // ignore: cast_nullable_to_non_nullable
              as int,
      completedTransfers: null == completedTransfers
          ? _value.completedTransfers
          : completedTransfers // ignore: cast_nullable_to_non_nullable
              as int,
      pendingTransfers: null == pendingTransfers
          ? _value.pendingTransfers
          : pendingTransfers // ignore: cast_nullable_to_non_nullable
              as int,
      totalAmountSent: null == totalAmountSent
          ? _value.totalAmountSent
          : totalAmountSent // ignore: cast_nullable_to_non_nullable
              as double,
      totalFeesPaid: null == totalFeesPaid
          ? _value.totalFeesPaid
          : totalFeesPaid // ignore: cast_nullable_to_non_nullable
              as double,
      favoriteCurrency: freezed == favoriteCurrency
          ? _value.favoriteCurrency
          : favoriteCurrency // ignore: cast_nullable_to_non_nullable
              as String?,
      accountAgeDays: null == accountAgeDays
          ? _value.accountAgeDays
          : accountAgeDays // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserStatsImplCopyWith<$Res>
    implements $UserStatsCopyWith<$Res> {
  factory _$$UserStatsImplCopyWith(
          _$UserStatsImpl value, $Res Function(_$UserStatsImpl) then) =
      __$$UserStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'total_transfers') int totalTransfers,
      @JsonKey(name: 'completed_transfers') int completedTransfers,
      @JsonKey(name: 'pending_transfers') int pendingTransfers,
      @JsonKey(name: 'total_amount_sent') double totalAmountSent,
      @JsonKey(name: 'total_fees_paid') double totalFeesPaid,
      @JsonKey(name: 'favorite_currency') String? favoriteCurrency,
      @JsonKey(name: 'account_age_days') int accountAgeDays});
}

/// @nodoc
class __$$UserStatsImplCopyWithImpl<$Res>
    extends _$UserStatsCopyWithImpl<$Res, _$UserStatsImpl>
    implements _$$UserStatsImplCopyWith<$Res> {
  __$$UserStatsImplCopyWithImpl(
      _$UserStatsImpl _value, $Res Function(_$UserStatsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalTransfers = null,
    Object? completedTransfers = null,
    Object? pendingTransfers = null,
    Object? totalAmountSent = null,
    Object? totalFeesPaid = null,
    Object? favoriteCurrency = freezed,
    Object? accountAgeDays = null,
  }) {
    return _then(_$UserStatsImpl(
      totalTransfers: null == totalTransfers
          ? _value.totalTransfers
          : totalTransfers // ignore: cast_nullable_to_non_nullable
              as int,
      completedTransfers: null == completedTransfers
          ? _value.completedTransfers
          : completedTransfers // ignore: cast_nullable_to_non_nullable
              as int,
      pendingTransfers: null == pendingTransfers
          ? _value.pendingTransfers
          : pendingTransfers // ignore: cast_nullable_to_non_nullable
              as int,
      totalAmountSent: null == totalAmountSent
          ? _value.totalAmountSent
          : totalAmountSent // ignore: cast_nullable_to_non_nullable
              as double,
      totalFeesPaid: null == totalFeesPaid
          ? _value.totalFeesPaid
          : totalFeesPaid // ignore: cast_nullable_to_non_nullable
              as double,
      favoriteCurrency: freezed == favoriteCurrency
          ? _value.favoriteCurrency
          : favoriteCurrency // ignore: cast_nullable_to_non_nullable
              as String?,
      accountAgeDays: null == accountAgeDays
          ? _value.accountAgeDays
          : accountAgeDays // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserStatsImpl extends _UserStats {
  const _$UserStatsImpl(
      {@JsonKey(name: 'total_transfers') required this.totalTransfers,
      @JsonKey(name: 'completed_transfers') required this.completedTransfers,
      @JsonKey(name: 'pending_transfers') required this.pendingTransfers,
      @JsonKey(name: 'total_amount_sent') required this.totalAmountSent,
      @JsonKey(name: 'total_fees_paid') required this.totalFeesPaid,
      @JsonKey(name: 'favorite_currency') this.favoriteCurrency,
      @JsonKey(name: 'account_age_days') required this.accountAgeDays})
      : super._();

  factory _$UserStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserStatsImplFromJson(json);

  @override
  @JsonKey(name: 'total_transfers')
  final int totalTransfers;
  @override
  @JsonKey(name: 'completed_transfers')
  final int completedTransfers;
  @override
  @JsonKey(name: 'pending_transfers')
  final int pendingTransfers;
  @override
  @JsonKey(name: 'total_amount_sent')
  final double totalAmountSent;
  @override
  @JsonKey(name: 'total_fees_paid')
  final double totalFeesPaid;
  @override
  @JsonKey(name: 'favorite_currency')
  final String? favoriteCurrency;
  @override
  @JsonKey(name: 'account_age_days')
  final int accountAgeDays;

  @override
  String toString() {
    return 'UserStats(totalTransfers: $totalTransfers, completedTransfers: $completedTransfers, pendingTransfers: $pendingTransfers, totalAmountSent: $totalAmountSent, totalFeesPaid: $totalFeesPaid, favoriteCurrency: $favoriteCurrency, accountAgeDays: $accountAgeDays)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserStatsImpl &&
            (identical(other.totalTransfers, totalTransfers) ||
                other.totalTransfers == totalTransfers) &&
            (identical(other.completedTransfers, completedTransfers) ||
                other.completedTransfers == completedTransfers) &&
            (identical(other.pendingTransfers, pendingTransfers) ||
                other.pendingTransfers == pendingTransfers) &&
            (identical(other.totalAmountSent, totalAmountSent) ||
                other.totalAmountSent == totalAmountSent) &&
            (identical(other.totalFeesPaid, totalFeesPaid) ||
                other.totalFeesPaid == totalFeesPaid) &&
            (identical(other.favoriteCurrency, favoriteCurrency) ||
                other.favoriteCurrency == favoriteCurrency) &&
            (identical(other.accountAgeDays, accountAgeDays) ||
                other.accountAgeDays == accountAgeDays));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalTransfers,
      completedTransfers,
      pendingTransfers,
      totalAmountSent,
      totalFeesPaid,
      favoriteCurrency,
      accountAgeDays);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserStatsImplCopyWith<_$UserStatsImpl> get copyWith =>
      __$$UserStatsImplCopyWithImpl<_$UserStatsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserStatsImplToJson(
      this,
    );
  }
}

abstract class _UserStats extends UserStats {
  const factory _UserStats(
      {@JsonKey(name: 'total_transfers') required final int totalTransfers,
      @JsonKey(name: 'completed_transfers')
      required final int completedTransfers,
      @JsonKey(name: 'pending_transfers') required final int pendingTransfers,
      @JsonKey(name: 'total_amount_sent') required final double totalAmountSent,
      @JsonKey(name: 'total_fees_paid') required final double totalFeesPaid,
      @JsonKey(name: 'favorite_currency') final String? favoriteCurrency,
      @JsonKey(name: 'account_age_days')
      required final int accountAgeDays}) = _$UserStatsImpl;
  const _UserStats._() : super._();

  factory _UserStats.fromJson(Map<String, dynamic> json) =
      _$UserStatsImpl.fromJson;

  @override
  @JsonKey(name: 'total_transfers')
  int get totalTransfers;
  @override
  @JsonKey(name: 'completed_transfers')
  int get completedTransfers;
  @override
  @JsonKey(name: 'pending_transfers')
  int get pendingTransfers;
  @override
  @JsonKey(name: 'total_amount_sent')
  double get totalAmountSent;
  @override
  @JsonKey(name: 'total_fees_paid')
  double get totalFeesPaid;
  @override
  @JsonKey(name: 'favorite_currency')
  String? get favoriteCurrency;
  @override
  @JsonKey(name: 'account_age_days')
  int get accountAgeDays;
  @override
  @JsonKey(ignore: true)
  _$$UserStatsImplCopyWith<_$UserStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UpdateProfileRequest _$UpdateProfileRequestFromJson(Map<String, dynamic> json) {
  return _UpdateProfileRequest.fromJson(json);
}

/// @nodoc
mixin _$UpdateProfileRequest {
  @JsonKey(name: 'full_name')
  String? get fullName => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  @JsonKey(name: 'preferred_language')
  String? get preferredLanguage => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateProfileRequestCopyWith<UpdateProfileRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateProfileRequestCopyWith<$Res> {
  factory $UpdateProfileRequestCopyWith(UpdateProfileRequest value,
          $Res Function(UpdateProfileRequest) then) =
      _$UpdateProfileRequestCopyWithImpl<$Res, UpdateProfileRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'full_name') String? fullName,
      String? phone,
      @JsonKey(name: 'preferred_language') String? preferredLanguage});
}

/// @nodoc
class _$UpdateProfileRequestCopyWithImpl<$Res,
        $Val extends UpdateProfileRequest>
    implements $UpdateProfileRequestCopyWith<$Res> {
  _$UpdateProfileRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullName = freezed,
    Object? phone = freezed,
    Object? preferredLanguage = freezed,
  }) {
    return _then(_value.copyWith(
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      preferredLanguage: freezed == preferredLanguage
          ? _value.preferredLanguage
          : preferredLanguage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateProfileRequestImplCopyWith<$Res>
    implements $UpdateProfileRequestCopyWith<$Res> {
  factory _$$UpdateProfileRequestImplCopyWith(_$UpdateProfileRequestImpl value,
          $Res Function(_$UpdateProfileRequestImpl) then) =
      __$$UpdateProfileRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'full_name') String? fullName,
      String? phone,
      @JsonKey(name: 'preferred_language') String? preferredLanguage});
}

/// @nodoc
class __$$UpdateProfileRequestImplCopyWithImpl<$Res>
    extends _$UpdateProfileRequestCopyWithImpl<$Res, _$UpdateProfileRequestImpl>
    implements _$$UpdateProfileRequestImplCopyWith<$Res> {
  __$$UpdateProfileRequestImplCopyWithImpl(_$UpdateProfileRequestImpl _value,
      $Res Function(_$UpdateProfileRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullName = freezed,
    Object? phone = freezed,
    Object? preferredLanguage = freezed,
  }) {
    return _then(_$UpdateProfileRequestImpl(
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      preferredLanguage: freezed == preferredLanguage
          ? _value.preferredLanguage
          : preferredLanguage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateProfileRequestImpl implements _UpdateProfileRequest {
  const _$UpdateProfileRequestImpl(
      {@JsonKey(name: 'full_name') this.fullName,
      this.phone,
      @JsonKey(name: 'preferred_language') this.preferredLanguage});

  factory _$UpdateProfileRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateProfileRequestImplFromJson(json);

  @override
  @JsonKey(name: 'full_name')
  final String? fullName;
  @override
  final String? phone;
  @override
  @JsonKey(name: 'preferred_language')
  final String? preferredLanguage;

  @override
  String toString() {
    return 'UpdateProfileRequest(fullName: $fullName, phone: $phone, preferredLanguage: $preferredLanguage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateProfileRequestImpl &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.preferredLanguage, preferredLanguage) ||
                other.preferredLanguage == preferredLanguage));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, fullName, phone, preferredLanguage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateProfileRequestImplCopyWith<_$UpdateProfileRequestImpl>
      get copyWith =>
          __$$UpdateProfileRequestImplCopyWithImpl<_$UpdateProfileRequestImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateProfileRequestImplToJson(
      this,
    );
  }
}

abstract class _UpdateProfileRequest implements UpdateProfileRequest {
  const factory _UpdateProfileRequest(
      {@JsonKey(name: 'full_name') final String? fullName,
      final String? phone,
      @JsonKey(name: 'preferred_language')
      final String? preferredLanguage}) = _$UpdateProfileRequestImpl;

  factory _UpdateProfileRequest.fromJson(Map<String, dynamic> json) =
      _$UpdateProfileRequestImpl.fromJson;

  @override
  @JsonKey(name: 'full_name')
  String? get fullName;
  @override
  String? get phone;
  @override
  @JsonKey(name: 'preferred_language')
  String? get preferredLanguage;
  @override
  @JsonKey(ignore: true)
  _$$UpdateProfileRequestImplCopyWith<_$UpdateProfileRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
