/// Modèles pour l'authentification par téléphone
///
/// Tous les modèles pour le flow phone/PIN/OTP
library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_phone_models.freezed.dart';
part 'auth_phone_models.g.dart';

// ==================== Phone Check ====================

@freezed
class PhoneCheckRequest with _$PhoneCheckRequest {
  const factory PhoneCheckRequest({
    required String phone,
    @JsonKey(name: 'country_code') required String countryCode,
  }) = _PhoneCheckRequest;

  factory PhoneCheckRequest.fromJson(Map<String, dynamic> json) =>
      _$PhoneCheckRequestFromJson(json);
}

@freezed
class PhoneCheckResponse with _$PhoneCheckResponse {
  const factory PhoneCheckResponse({
    required bool exists,
    @JsonKey(name: 'can_register') required bool canRegister,
    @JsonKey(name: 'formatted_phone') required String formattedPhone,
  }) = _PhoneCheckResponse;

  factory PhoneCheckResponse.fromJson(Map<String, dynamic> json) =>
      _$PhoneCheckResponseFromJson(json);
}

// ==================== OTP ====================

@freezed
class OTPSendRequest with _$OTPSendRequest {
  const factory OTPSendRequest({
    required String phone,
    @Default('registration') String purpose, // registration, login, pin_reset
  }) = _OTPSendRequest;

  factory OTPSendRequest.fromJson(Map<String, dynamic> json) =>
      _$OTPSendRequestFromJson(json);
}

@freezed
class OTPSendResponse with _$OTPSendResponse {
  const factory OTPSendResponse({
    @JsonKey(name: 'otp_id') required String otpId,
    @JsonKey(name: 'expires_at') required DateTime expiresAt,
    @JsonKey(name: 'retry_after') @Default(60) int retryAfter,
  }) = _OTPSendResponse;

  factory OTPSendResponse.fromJson(Map<String, dynamic> json) =>
      _$OTPSendResponseFromJson(json);

  const OTPSendResponse._();

  /// Temps restant avant expiration (en secondes)
  int get secondsUntilExpiry {
    final difference = expiresAt.difference(DateTime.now());
    return difference.inSeconds.clamp(0, 999);
  }

  /// Vérifie si l'OTP est expiré
  bool get isExpired => DateTime.now().isAfter(expiresAt);
}

@freezed
class OTPVerifyRequest with _$OTPVerifyRequest {
  const factory OTPVerifyRequest({
    @JsonKey(name: 'otp_id') required String otpId,
    required String code,
  }) = _OTPVerifyRequest;

  factory OTPVerifyRequest.fromJson(Map<String, dynamic> json) =>
      _$OTPVerifyRequestFromJson(json);
}

@freezed
class OTPVerifyResponse with _$OTPVerifyResponse {
  const factory OTPVerifyResponse({
    required bool verified,
    @JsonKey(name: 'phone_token') required String phoneToken,
  }) = _OTPVerifyResponse;

  factory OTPVerifyResponse.fromJson(Map<String, dynamic> json) =>
      _$OTPVerifyResponseFromJson(json);
}

// ==================== Registration ====================

@freezed
class PhoneRegisterRequest with _$PhoneRegisterRequest {
  const factory PhoneRegisterRequest({
    @JsonKey(name: 'phone_token') required String phoneToken,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') required String lastName,
    String? email,
    required String pin,
    @JsonKey(name: 'country_code') required String countryCode,
    @JsonKey(name: 'preferred_language')
    @Default('fr')
    String preferredLanguage,
  }) = _PhoneRegisterRequest;

  factory PhoneRegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$PhoneRegisterRequestFromJson(json);
}

@freezed
class PhoneRegisterResponse with _$PhoneRegisterResponse {
  const factory PhoneRegisterResponse({
    required UserPhoneModel user,
    required TokenResponse tokens,
  }) = _PhoneRegisterResponse;

  factory PhoneRegisterResponse.fromJson(Map<String, dynamic> json) =>
      _$PhoneRegisterResponseFromJson(json);
}

// ==================== Login ====================

@freezed
class PhoneLoginRequest with _$PhoneLoginRequest {
  const factory PhoneLoginRequest({
    required String phone,
    required String pin,
  }) = _PhoneLoginRequest;

  factory PhoneLoginRequest.fromJson(Map<String, dynamic> json) =>
      _$PhoneLoginRequestFromJson(json);
}

@freezed
class PhoneLoginResponse with _$PhoneLoginResponse {
  const factory PhoneLoginResponse({
    required UserPhoneModel user,
    required TokenResponse tokens,
  }) = _PhoneLoginResponse;

  factory PhoneLoginResponse.fromJson(Map<String, dynamic> json) =>
      _$PhoneLoginResponseFromJson(json);
}

// ==================== PIN Reset ====================

@freezed
class PINResetRequest with _$PINResetRequest {
  const factory PINResetRequest({required String phone}) = _PINResetRequest;

  factory PINResetRequest.fromJson(Map<String, dynamic> json) =>
      _$PINResetRequestFromJson(json);
}

@freezed
class PINResetConfirmRequest with _$PINResetConfirmRequest {
  const factory PINResetConfirmRequest({
    @JsonKey(name: 'phone_token') required String phoneToken,
    @JsonKey(name: 'new_pin') required String newPin,
  }) = _PINResetConfirmRequest;

  factory PINResetConfirmRequest.fromJson(Map<String, dynamic> json) =>
      _$PINResetConfirmRequestFromJson(json);
}

// ==================== User Model (Phone-based) ====================

@freezed
class UserPhoneModel with _$UserPhoneModel {
  const factory UserPhoneModel({
    required String id,
    required String phone,
    @JsonKey(name: 'phone_verified') required bool phoneVerified,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') required String lastName,
    String? email,
    @JsonKey(name: 'email_verified') @Default(false) bool emailVerified,
    @JsonKey(name: 'country_code') required String countryCode,
    @JsonKey(name: 'preferred_language')
    @Default('fr')
    String preferredLanguage,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'is_blocked') @Default(false) bool isBlocked,
    @JsonKey(name: 'kyc_level') @Default(0) int kycLevel,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _UserPhoneModel;

  factory UserPhoneModel.fromJson(Map<String, dynamic> json) =>
      _$UserPhoneModelFromJson(json);

  const UserPhoneModel._();

  /// Nom complet
  String get fullName => '$firstName $lastName';

  /// Initiales
  String get initials {
    final first = firstName.isNotEmpty ? firstName[0] : '';
    final last = lastName.isNotEmpty ? lastName[0] : '';
    return '$first$last'.toUpperCase();
  }

  /// Vérifie si le KYC est complété
  bool get isKYCCompleted => kycLevel >= 2;

  /// Vérifie si l'email est requis
  bool get needsEmail => email == null || email!.isEmpty;

  /// Nom du niveau KYC
  String get kycLevelName {
    switch (kycLevel) {
      case 0:
        return 'Basique';
      case 1:
        return 'Intermédiaire';
      case 2:
        return 'Avancé';
      case 3:
        return 'Premium';
      default:
        return 'Inconnu';
    }
  }

  /// Limite de transaction par jour (en XOF)
  int get dailyTransactionLimit {
    switch (kycLevel) {
      case 0:
        return 50000; // 50k XOF
      case 1:
        return 200000; // 200k XOF
      case 2:
        return 1000000; // 1M XOF
      case 3:
        return 5000000; // 5M XOF
      default:
        return 0;
    }
  }
}

// ==================== Token Response ====================

@freezed
class TokenResponse with _$TokenResponse {
  const factory TokenResponse({
    @JsonKey(name: 'access_token') required String accessToken,
    @JsonKey(name: 'refresh_token') required String refreshToken,
    @JsonKey(name: 'token_type') @Default('bearer') String tokenType,
    @JsonKey(name: 'expires_in') required int expiresIn,
  }) = _TokenResponse;

  factory TokenResponse.fromJson(Map<String, dynamic> json) =>
      _$TokenResponseFromJson(json);

  const TokenResponse._();

  /// Date d'expiration calculée
  DateTime get expiresAt => DateTime.now().add(Duration(seconds: expiresIn));

  /// Vérifie si le token est expiré
  bool get isExpired => DateTime.now().isAfter(expiresAt);
}

// ==================== Registration Flow State ====================

/// État du flow d'inscription pour garder le contexte entre les écrans
@freezed
class RegistrationFlowState with _$RegistrationFlowState {
  const factory RegistrationFlowState({
    // Écran 1: Pays
    String? selectedCountryCode,

    // Écran 2: Téléphone
    String? phone,
    String? formattedPhone,

    // Écran 3: OTP
    String? otpId,
    String? otpCode,
    String? phoneToken,

    // Écran 4: Identité
    String? firstName,
    String? lastName,

    // Écran 5: Email
    String? email,

    // Écran 6: PIN
    String? pin,
    String? pinConfirmation,

    // État global
    @Default(0) int currentStep,
    @Default(false) bool isLoading,
    String? error,
  }) = _RegistrationFlowState;

  const RegistrationFlowState._();

  /// Progression en pourcentage
  double get progress => (currentStep / 7) * 100;

  /// Vérifie si on peut passer à l'étape suivante
  bool canProceedFromStep(int step) {
    switch (step) {
      case 1:
        return selectedCountryCode != null;
      case 2:
        return phone != null && phone!.isNotEmpty;
      case 3:
        return phoneToken != null;
      case 4:
        return firstName != null && lastName != null;
      case 5:
        return true; // Email optionnel
      case 6:
        return pin != null && pin == pinConfirmation;
      default:
        return false;
    }
  }

  /// Crée une requête d'inscription à partir de l'état
  PhoneRegisterRequest toRegisterRequest() {
    if (phoneToken == null ||
        firstName == null ||
        lastName == null ||
        pin == null ||
        selectedCountryCode == null) {
      throw StateError('Registration state is incomplete');
    }

    return PhoneRegisterRequest(
      phoneToken: phoneToken!,
      firstName: firstName!,
      lastName: lastName!,
      email: email,
      pin: pin!,
      countryCode: selectedCountryCode!,
      preferredLanguage: 'fr',
    );
  }
}
