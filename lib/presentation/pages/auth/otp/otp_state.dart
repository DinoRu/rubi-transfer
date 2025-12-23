/// States OTP
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../data/models/auth_model.dart';
import '../../../../data/models/otp_model.dart';
import '../../../../data/models/user_model.dart';

part 'otp_state.freezed.dart';

@freezed
class OTPState with _$OTPState {
  /// État initial
  const factory OTPState.initial() = OTPInitial;

  /// Envoi du code en cours
  const factory OTPState.sending() = OTPSending;

  /// Code envoyé avec succès
  const factory OTPState.sent({
    required SendOTPResponse otpData,
    required String message,
  }) = OTPSent;

  /// Vérification du code en cours
  const factory OTPState.verifying() = OTPVerifying;

  /// Code vérifié avec succès - Utilisateur authentifié
  const factory OTPState.verified({
    required UserModel user,
    required TokenResponse tokens,
    required bool isNewUser,
    required String message,
  }) = OTPVerified;

  /// Erreur
  const factory OTPState.error({
    required String message,
    String? errorCode,
    int? attemptsRemaining,
  }) = OTPError;
}
