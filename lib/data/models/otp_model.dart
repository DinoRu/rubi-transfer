/// Modèles OTP pour l'authentification par téléphone
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'user_model.dart';
import 'auth_model.dart';

part 'otp_model.freezed.dart';
part 'otp_model.g.dart';

// ==================== OTP Requests ====================

/// Requête pour envoyer un OTP
@freezed
class SendOTPRequest with _$SendOTPRequest {
  const factory SendOTPRequest({
    required String phone,
    @JsonKey(name: 'country_code') required String countryCode,
  }) = _SendOTPRequest;

  factory SendOTPRequest.fromJson(Map<String, dynamic> json) =>
      _$SendOTPRequestFromJson(json);
}

/// Requête pour vérifier un OTP
@freezed
class VerifyOTPRequest with _$VerifyOTPRequest {
  const factory VerifyOTPRequest({
    required String phone,
    @JsonKey(name: 'country_code') required String countryCode,
    @JsonKey(name: 'otp_code') required String otpCode,
  }) = _VerifyOTPRequest;

  factory VerifyOTPRequest.fromJson(Map<String, dynamic> json) =>
      _$VerifyOTPRequestFromJson(json);
}

// ==================== OTP Responses ====================

/// Réponse après envoi d'OTP
@freezed
class SendOTPResponse with _$SendOTPResponse {
  const factory SendOTPResponse({
    @JsonKey(name: 'otp_id') required String otpId,
    required String phone,
    @JsonKey(name: 'country_code') required String countryCode,
    @JsonKey(name: 'expires_at') required String expiresAt,
    @JsonKey(name: 'expires_in_seconds') required int expiresInSeconds,
    @JsonKey(name: 'user_exists') required bool userExists,
    @JsonKey(name: 'dev_code') String? devCode, // En développement uniquement
  }) = _SendOTPResponse;

  factory SendOTPResponse.fromJson(Map<String, dynamic> json) =>
      _$SendOTPResponseFromJson(json);

  const SendOTPResponse._();

  /// Obtenir la date d'expiration
  DateTime get expiresAtDate => DateTime.parse(expiresAt);

  /// Vérifier si le code est expiré
  bool get isExpired => DateTime.now().isAfter(expiresAtDate);

  /// Temps restant en secondes
  int get remainingSeconds {
    final remaining = expiresAtDate.difference(DateTime.now()).inSeconds;
    return remaining > 0 ? remaining : 0;
  }
}

/// Wrapper pour la réponse complète après vérification OTP
/// (car le backend retourne LoginResponse dans le champ data)
@freezed
class VerifyOTPResponse with _$VerifyOTPResponse {
  const factory VerifyOTPResponse({
    required UserModel user,
    required TokenResponse tokens,
    @JsonKey(name: 'is_new_user') bool? isNewUser,
  }) = _VerifyOTPResponse;

  factory VerifyOTPResponse.fromJson(Map<String, dynamic> json) {
    // Le backend retourne un LoginResponse, donc on le parse directement
    return VerifyOTPResponse(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      tokens: TokenResponse.fromJson(json['tokens'] as Map<String, dynamic>),
      isNewUser: json['is_new_user'] as bool? ?? false,
    );
  }
}
