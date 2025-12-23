/// Events OTP
library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'otp_event.freezed.dart';

@freezed
class OTPEvent with _$OTPEvent {
  /// Envoyer un code OTP
  const factory OTPEvent.sendOTP({
    required String phone,
    required String countryCode,
  }) = OTPSendRequested;

  /// Vérifier le code OTP
  const factory OTPEvent.verifyOTP({
    required String phone,
    required String countryCode,
    required String otpCode,
  }) = OTPVerifyRequested;

  /// Renvoyer un code OTP
  const factory OTPEvent.resendOTP({
    required String phone,
    required String countryCode,
  }) = OTPResendRequested;

  /// Réinitialiser l'état OTP
  const factory OTPEvent.reset() = OTPResetRequested;
}
