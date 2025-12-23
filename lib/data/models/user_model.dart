/// Modèle User
///
/// Représente un utilisateur dans l'application
library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

/// Rôles utilisateur
enum UserRole {
  @JsonValue('user')
  user,
  @JsonValue('agent')
  agent,
  @JsonValue('admin')
  admin,
  @JsonValue('super_admin')
  superAdmin,
}

/// Statut utilisateur
enum UserStatus {
  @JsonValue('active')
  active,
  @JsonValue('inactive')
  inactive,
  @JsonValue('suspended')
  suspended,
  @JsonValue('pending')
  pending,
}

/// Extension sur UserRole
extension UserRoleExtension on UserRole {
  String get displayName {
    switch (this) {
      case UserRole.user:
        return 'Utilisateur';
      case UserRole.agent:
        return 'Agent';
      case UserRole.admin:
        return 'Administrateur';
      case UserRole.superAdmin:
        return 'Super Administrateur';
    }
  }

  bool get isAdmin => this == UserRole.admin || this == UserRole.superAdmin;
  bool get isAgent => this == UserRole.agent;
}

/// Extension sur UserStatus
extension UserStatusExtension on UserStatus {
  String get displayName {
    switch (this) {
      case UserStatus.active:
        return 'Actif';
      case UserStatus.inactive:
        return 'Inactif';
      case UserStatus.suspended:
        return 'Suspendu';
      case UserStatus.pending:
        return 'En attente';
    }
  }

  bool get isActive => this == UserStatus.active;
}

/// Modèle utilisateur avec Freezed
@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    String? email,
    @JsonKey(name: 'full_name') String? fullName,
    required String phone,
    @JsonKey(name: 'preferred_language')
    @Default('fr')
    String preferredLanguage,
    required UserRole role,
    required UserStatus status,
    @JsonKey(name: 'country_code') required String countryCode,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'is_phone_verified') required bool isVerified,
    @JsonKey(name: 'is_email_verified') required bool isEmailVerified,
    @JsonKey(name: 'is_superuser') @Default(false) bool isSuperuser,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    // Stats optionnels
    @JsonKey(name: 'transfer_count') int? transferCount,
    @JsonKey(name: 'total_sent') double? totalSent,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  const UserModel._();

  /// Obtenir le nom d'affichage
  String get displayName => fullName ?? "";

  /// Vérifier si l'utilisateur est admin
  bool get isAdmin => role.isAdmin || isSuperuser;

  /// Vérifier si l'utilisateur est agent
  bool get isAgent => role.isAgent;

  /// Vérifier si le compte est actif
  bool get isAccountActive => status.isActive && isActive;

  /// Formatter le téléphone
  String? get formattedPhone => phone;

  /// Obtenir le rôle en texte
  String get roleText => role.displayName;

  /// Obtenir le statut en texte
  String get statusText => status.displayName;
}

/// Réponse détaillée utilisateur avec stats
@freezed
class UserDetailModel with _$UserDetailModel {
  const factory UserDetailModel({
    required UserModel user,
    required UserStats stats,
  }) = _UserDetailModel;

  factory UserDetailModel.fromJson(Map<String, dynamic> json) =>
      _$UserDetailModelFromJson(json);
}

/// Statistiques utilisateur
@freezed
class UserStats with _$UserStats {
  const factory UserStats({
    @JsonKey(name: 'total_transfers') required int totalTransfers,
    @JsonKey(name: 'completed_transfers') required int completedTransfers,
    @JsonKey(name: 'pending_transfers') required int pendingTransfers,
    @JsonKey(name: 'total_amount_sent') required double totalAmountSent,
    @JsonKey(name: 'total_fees_paid') required double totalFeesPaid,
    @JsonKey(name: 'favorite_currency') String? favoriteCurrency,
    @JsonKey(name: 'account_age_days') required int accountAgeDays,
  }) = _UserStats;

  factory UserStats.fromJson(Map<String, dynamic> json) =>
      _$UserStatsFromJson(json);

  const UserStats._();

  /// Taux de réussite des transferts
  double get successRate {
    if (totalTransfers == 0) return 0.0;
    return (completedTransfers / totalTransfers) * 100;
  }

  /// Montant moyen par transfert
  double get averageAmountPerTransfer {
    if (totalTransfers == 0) return 0.0;
    return totalAmountSent / totalTransfers;
  }

  /// Frais moyens par transfert
  double get averageFeesPerTransfer {
    if (totalTransfers == 0) return 0.0;
    return totalFeesPaid / totalTransfers;
  }
}

/// Requête de mise à jour profil
@freezed
class UpdateProfileRequest with _$UpdateProfileRequest {
  const factory UpdateProfileRequest({
    @JsonKey(name: 'full_name') String? fullName,
    String? phone,
    @JsonKey(name: 'preferred_language') String? preferredLanguage,
  }) = _UpdateProfileRequest;

  factory UpdateProfileRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileRequestFromJson(json);
}
