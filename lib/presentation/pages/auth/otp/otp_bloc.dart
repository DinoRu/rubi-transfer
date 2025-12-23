/// OTP BLoC
///
/// Gère toute la logique d'authentification par OTP
library;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'package:rubipay/core/exceptions/app_exception.dart';

import '../../../../data/repositories/otp_repository.dart';
import 'otp_event.dart';
import 'otp_state.dart';

class OTPBloc extends Bloc<OTPEvent, OTPState> {
  final OTPRepository _otpRepository;
  final Logger _logger;

  OTPBloc({OTPRepository? otpRepository})
    : _otpRepository = otpRepository ?? OTPRepository(),
      _logger = Logger(),
      super(const OTPInitial()) {
    on<OTPSendRequested>(_onSendOTP);
    on<OTPVerifyRequested>(_onVerifyOTP);
    on<OTPResendRequested>(_onResendOTP);
    on<OTPResetRequested>(_onReset);
  }

  // ==================== Send OTP ====================

  Future<void> _onSendOTP(
    OTPSendRequested event,
    Emitter<OTPState> emit,
  ) async {
    try {
      _logger.d('📱 Sending OTP to: ${event.countryCode}${event.phone}');
      emit(const OTPSending());

      final otpData = await _otpRepository.sendOTP(
        phone: event.phone,
        countryCode: event.countryCode,
      );

      _logger.i('✅ OTP sent successfully');

      final message = otpData.userExists
          ? 'Code envoyé. Entrez le code reçu par SMS.'
          : 'Bienvenue! Entrez le code reçu par SMS.';

      emit(OTPSent(otpData: otpData, message: message));
    } on LimitExceededException catch (e) {
      _logger.e('❌ Rate limit: ${e.message}');
      emit(OTPError(message: e.message, errorCode: e.code));
    } on AppException catch (e) {
      _logger.e('❌ Send OTP error: ${e.message}');
      emit(OTPError(message: e.message, errorCode: e.code));
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Unexpected send OTP error',
        error: e,
        stackTrace: stackTrace,
      );
      emit(
        const OTPError(
          message: 'Erreur lors de l\'envoi du code',
          errorCode: 'SEND_OTP_ERROR',
        ),
      );
    }
  }

  // ==================== Verify OTP ====================

  Future<void> _onVerifyOTP(
    OTPVerifyRequested event,
    Emitter<OTPState> emit,
  ) async {
    try {
      _logger.d('🔐 Verifying OTP for: ${event.countryCode}${event.phone}');
      emit(const OTPVerifying());

      final verifyResponse = await _otpRepository.verifyOTP(
        phone: event.phone,
        countryCode: event.countryCode,
        otpCode: event.otpCode,
      );

      _logger.i('✅ OTP verified successfully');

      // Déterminer si c'est un nouvel utilisateur
      final isNewUser = verifyResponse.isNewUser ?? false;

      final message = isNewUser
          ? 'Compte créé avec succès!'
          : 'Connexion réussie!';

      emit(
        OTPVerified(
          user: verifyResponse.user,
          tokens: verifyResponse.tokens,
          isNewUser: isNewUser,
          message: message,
        ),
      );
    } on ValidationException catch (e) {
      _logger.e('❌ Validation error: ${e.message}');

      // Extraire le nombre de tentatives restantes si disponible
      int? attemptsRemaining;
      if (e.message.contains('tentative')) {
        final match = RegExp(r'(\d+)\s+tentative').firstMatch(e.message);
        if (match != null) {
          attemptsRemaining = int.tryParse(match.group(1) ?? '');
        }
      }

      emit(
        OTPError(
          message: e.message,
          errorCode: e.code,
          attemptsRemaining: attemptsRemaining,
        ),
      );
    } on AppException catch (e) {
      _logger.e('❌ Verify OTP error: ${e.message}');
      emit(OTPError(message: e.message, errorCode: e.code));
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Unexpected verify OTP error',
        error: e,
        stackTrace: stackTrace,
      );
      emit(
        const OTPError(
          message: 'Erreur lors de la vérification du code',
          errorCode: 'VERIFY_OTP_ERROR',
        ),
      );
    }
  }

  // ==================== Resend OTP ====================

  Future<void> _onResendOTP(
    OTPResendRequested event,
    Emitter<OTPState> emit,
  ) async {
    try {
      _logger.d('🔄 Resending OTP to: ${event.countryCode}${event.phone}');
      emit(const OTPSending());

      final otpData = await _otpRepository.resendOTP(
        phone: event.phone,
        countryCode: event.countryCode,
      );

      _logger.i('✅ OTP resent successfully');

      emit(OTPSent(otpData: otpData, message: 'Code renvoyé avec succès'));
    } on LimitExceededException catch (e) {
      _logger.e('❌ Rate limit: ${e.message}');
      emit(OTPError(message: e.message, errorCode: e.code));
    } on AppException catch (e) {
      _logger.e('❌ Resend OTP error: ${e.message}');
      emit(OTPError(message: e.message, errorCode: e.code));
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Unexpected resend OTP error',
        error: e,
        stackTrace: stackTrace,
      );
      emit(
        const OTPError(
          message: 'Erreur lors du renvoi du code',
          errorCode: 'RESEND_OTP_ERROR',
        ),
      );
    }
  }

  // ==================== Reset ====================

  Future<void> _onReset(OTPResetRequested event, Emitter<OTPState> emit) async {
    _logger.d('🔄 Resetting OTP state');
    emit(const OTPInitial());
  }
}
