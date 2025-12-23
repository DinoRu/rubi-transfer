/// Auth BLoC
///
/// Gère toute la logique d'authentification avec BLoC pattern
library;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';

import '../../../../core/exceptions/app_exception.dart';
import '../../../../core/storage/secure_storage.dart';
import '../../../../data/repositories/auth_repository.dart';
import '../../../../data/services/biometric_service.dart';
import '../../../../data/services/onesignal_service.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;
  final SecureStorage _storage;
  final BiometricService _biometricService;
  final OneSignalService _oneSignalService;
  final Logger _logger;

  AuthBloc({
    AuthRepository? authRepository,
    SecureStorage? storage,
    BiometricService? biometricService,
    OneSignalService? oneSignalService,
  }) : _authRepository = authRepository ?? AuthRepository(),
       _storage = storage ?? SecureStorage(),
       _biometricService = biometricService ?? BiometricService(),
       _oneSignalService = oneSignalService ?? OneSignalService(),
       _logger = Logger(),
       super(const AuthInitial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<AuthLoginRequested>(_onAuthLoginRequested);
    on<AuthBiometricLoginRequested>(_onAuthBiometricLoginRequested);
    on<AuthRegisterRequested>(_onAuthRegisterRequested);
    on<AuthLogoutRequested>(_onAuthLogoutRequested);
    on<AuthChangePasswordRequested>(_onAuthChangePasswordRequested);
    on<AuthResetPasswordRequested>(_onAuthResetPasswordRequested);
    on<AuthPasswordResetConfirmed>(_onAuthPasswordResetConfirmed);
    on<AuthVerifyEmailRequested>(_onAuthVerifyEmailRequested);
    on<AuthResendVerificationRequested>(_onAuthResendVerificationRequested);
    on<AuthBiometricToggled>(_onAuthBiometricToggled);
    on<AuthTokenRefreshed>(_onAuthTokenRefreshed);
    // on<AuthRefreshUserData>(_onAuthRefreshUserData);
  }

  // ==================== Check Auth Status ====================

  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      _logger.d('🔍 Checking authentication status...');
      emit(const AuthLoading(message: 'Vérification...'));

      // Vérifier si l'utilisateur est connecté
      final isLoggedIn = await _authRepository.isLoggedIn();

      if (!isLoggedIn) {
        _logger.d('❌ User not logged in');
        emit(const AuthUnauthenticated());
        return;
      }

      // Récupérer les données utilisateur fraîches depuis l'API
      try {
        final user = await _authRepository.getCurrentUser();
        final isBiometricEnabled = await _biometricService.isEnabled();

        _logger.i(
          '✅ User authenticated - ID: ${user.id}, Email: ${user.email}',
        );

        emit(
          AuthAuthenticated(user: user, isBiometricEnabled: isBiometricEnabled),
        );
      } on UnauthorizedException catch (e) {
        _logger.w('⚠️ Token expired during auth check: ${e.message}');
        await _forceLogout();
        emit(const AuthUnauthenticated(message: 'Session expirée'));
      } on AppException catch (e) {
        _logger.e('❌ Error fetching user data: ${e.message}');
      }
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Error checking auth status',
        error: e,
        stackTrace: stackTrace,
      );
      emit(const AuthUnauthenticated(message: 'Erreur de vérification'));
    }
  }

  // ==================== Login ====================

  Future<void> _onAuthLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      _logger.d('🔐 Login attempt for: ${event.email}');
      emit(const AuthLoading(message: 'Connexion en cours...'));

      // Authentifier avec le repository
      final authResponse = await _authRepository.login(
        email: event.email,
        password: event.password,
      );

      // Configurer les services externes
      await _setupUserServices(authResponse.user.id);

      // Sauvegarder "Se souvenir de moi"
      if (event.rememberMe) {
        await _storage.setRememberMe(true);
      }

      // Gérer la biométrie
      await _handleBiometricSetup(event.email);

      // Vérifier si la biométrie est activée
      final isBiometricEnabled = await _biometricService.isEnabled();

      _logger.i('✅ Login successful for: ${event.email}');

      emit(
        AuthAuthenticated(
          user: authResponse.user,
          isBiometricEnabled: isBiometricEnabled,
        ),
      );
    } on ValidationException catch (e) {
      _logger.e('❌ Validation error: ${e.message}');
      emit(
        AuthError(
          message: e.firstError ?? e.message,
          errorCode: e.code,
          errors: e.errors,
        ),
      );
    } on UnauthorizedException catch (e) {
      _logger.e('❌ Unauthorized: ${e.message}');
      emit(
        AuthError(
          message: 'Email ou mot de passe incorrect',
          errorCode: e.code,
        ),
      );
    } on NoInternetException catch (e) {
      _logger.e('❌ No internet: ${e.message}');
      emit(AuthError(message: 'Connexion internet requise', errorCode: e.code));
    } on AppException catch (e) {
      _logger.e('❌ Login error: ${e.message}');
      emit(AuthError(message: e.message, errorCode: e.code));
    } catch (e, stackTrace) {
      _logger.e('❌ Unexpected login error', error: e, stackTrace: stackTrace);
      emit(const AuthError(message: 'Erreur inattendue lors de la connexion'));
    }
  }

  // ==================== Biometric Login ====================

  Future<void> _onAuthBiometricLoginRequested(
    AuthBiometricLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      _logger.d('👆 Biometric login attempt');
      emit(const AuthBiometricCheckInProgress());

      // Vérifications préalables
      final isAvailable = await _biometricService.isAvailable();
      if (!isAvailable) {
        emit(
          const AuthError(
            message: 'Authentification biométrique non disponible',
            errorCode: 'BIOMETRIC_NOT_AVAILABLE',
          ),
        );
        return;
      }

      final isEnabled = await _biometricService.isEnabled();
      if (!isEnabled) {
        emit(
          const AuthError(
            message: 'Authentification biométrique non activée',
            errorCode: 'BIOMETRIC_NOT_ENABLED',
          ),
        );
        return;
      }

      // Authentification biométrique
      final authenticated = await _biometricService.authenticateForLogin();
      if (!authenticated) {
        _logger.w('❌ Biometric authentication failed or canceled');
        emit(
          const AuthUnauthenticated(
            message: 'Authentification biométrique annulée',
          ),
        );
        return;
      }

      // Vérifier que l'utilisateur est toujours connecté (tokens valides)
      final isLoggedIn = await _authRepository.isLoggedIn();
      if (!isLoggedIn) {
        _logger.w('❌ User not logged in after biometric auth');
        emit(
          const AuthUnauthenticated(
            message: 'Session expirée. Veuillez vous reconnecter.',
          ),
        );
        return;
      }

      // Récupérer les données utilisateur fraîches
      try {
        final user = await _authRepository.getCurrentUser();
        _logger.i('✅ Biometric login successful - User: ${user.email}');

        emit(AuthAuthenticated(user: user, isBiometricEnabled: true));
      } on UnauthorizedException {
        _logger.w('❌ Token expired after biometric auth');
        await _forceLogout();
        emit(const AuthUnauthenticated(message: 'Session expirée'));
      } on AppException catch (e) {
        _logger.e('❌ Error fetching user after biometric: ${e.message}');
        emit(
          AuthError(
            message: 'Erreur lors de la récupération des données',
            errorCode: e.code,
          ),
        );
      }
    } catch (e, stackTrace) {
      _logger.e('❌ Biometric login error', error: e, stackTrace: stackTrace);
      emit(
        const AuthError(
          message: 'Erreur lors de l\'authentification biométrique',
        ),
      );
    }
  }

  // ==================== Register ====================

  Future<void> _onAuthRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      _logger.d('📝 Register attempt for: ${event.email}');
      emit(const AuthLoading(message: 'Création du compte...'));

      // Inscription via le repository
      final authResponse = await _authRepository.register(
        email: event.email,
        password: event.password,
        fullName: event.fullName,
        phone: event.phone,
        preferredLanguage: event.preferredLanguage,
      );

      // Configurer les services externes
      await _setupUserServices(authResponse.user.id);

      // Vérifier si la biométrie est activée
      final isBiometricEnabled = await _biometricService.isEnabled();

      _logger.i('✅ Register successful for: ${event.email}');

      emit(
        AuthAuthenticated(
          user: authResponse.user,
          isBiometricEnabled: isBiometricEnabled,
        ),
      );
    } on ValidationException catch (e) {
      _logger.e('❌ Validation error: ${e.message}');
      emit(
        AuthError(
          message: e.firstError ?? e.message,
          errorCode: e.code,
          errors: e.errors,
        ),
      );
    } on ConflictException catch (e) {
      _logger.e('❌ Conflict: ${e.message}');
      emit(
        AuthError(
          message: 'Un compte avec cet email existe déjà',
          errorCode: e.code,
        ),
      );
    } on NoInternetException catch (e) {
      _logger.e('❌ No internet: ${e.message}');
      emit(AuthError(message: 'Connexion internet requise', errorCode: e.code));
    } on AppException catch (e) {
      _logger.e('❌ Register error: ${e.message}');
      emit(AuthError(message: e.message, errorCode: e.code));
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Unexpected register error',
        error: e,
        stackTrace: stackTrace,
      );
      emit(
        const AuthError(message: 'Erreur inattendue lors de l\'inscription'),
      );
    }
  }

  // ==================== Logout ====================

  Future<void> _onAuthLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      _logger.d('👋 Logout requested');
      emit(const AuthLoading(message: 'Déconnexion...'));

      await _performLogout();

      _logger.i('✅ Logout successful');
      emit(const AuthUnauthenticated(message: 'Déconnexion réussie'));
    } catch (e, stackTrace) {
      _logger.e('❌ Logout error', error: e, stackTrace: stackTrace);
      // Force logout même en cas d'erreur
      await _forceLogout();
      emit(const AuthUnauthenticated(message: 'Déconnexion réussie'));
    }
  }

  // ==================== Change Password ====================

  Future<void> _onAuthChangePasswordRequested(
    AuthChangePasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      _logger.d('🔑 Change password attempt');

      // Vérifier que l'utilisateur est authentifié
      final currentState = state;
      if (currentState is! AuthAuthenticated) {
        emit(const AuthError(message: 'Non authentifié'));
        return;
      }

      emit(const AuthLoading(message: 'Changement du mot de passe...'));

      await _authRepository.changePassword(
        currentPassword: event.currentPassword,
        newPassword: event.newPassword,
      );

      _logger.i('✅ Password changed successfully');

      // Rafraîchir les données utilisateur
      try {
        final updatedUser = await _authRepository.getCurrentUser();

        // Émettre un succès temporaire avec les nouvelles données
        emit(AuthOperationSuccess(message: 'Mot de passe modifié avec succès'));

        // Retourner à l'état authentifié après délai
        await Future.delayed(const Duration(seconds: 2));
        emit(
          AuthAuthenticated(
            user: updatedUser,
            isBiometricEnabled: currentState.isBiometricEnabled,
          ),
        );
      } catch (e) {
        _logger.w('⚠️ Failed to refresh user data after password change: $e');
        // Utiliser les anciennes données si le refresh échoue
        emit(AuthOperationSuccess(message: 'Mot de passe modifié avec succès'));

        await Future.delayed(const Duration(seconds: 2));
        emit(currentState);
      }
    } on AppException catch (e) {
      _logger.e('❌ Change password error: ${e.message}');
      emit(AuthError(message: e.message, errorCode: e.code));
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Unexpected change password error',
        error: e,
        stackTrace: stackTrace,
      );
      emit(
        const AuthError(
          message: 'Erreur inattendue lors du changement de mot de passe',
        ),
      );
    }
  }

  // ==================== Reset Password ====================

  Future<void> _onAuthResetPasswordRequested(
    AuthResetPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      _logger.d('🔐 Reset password request for: ${event.email}');
      emit(const AuthLoading(message: 'Envoi de l\'email...'));

      await _authRepository.resetPassword(email: event.email);

      _logger.i('✅ Reset password email sent to: ${event.email}');

      emit(
        const AuthOperationSuccess(
          message:
              'Email de réinitialisation envoyé. Vérifiez votre boîte mail.',
        ),
      );

      // Retourner à non authentifié après délai
      await Future.delayed(const Duration(seconds: 3));
      emit(const AuthUnauthenticated());
    } on AppException catch (e) {
      _logger.e('❌ Reset password error: ${e.message}');
      emit(AuthError(message: e.message, errorCode: e.code));
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Unexpected reset password error',
        error: e,
        stackTrace: stackTrace,
      );
      emit(
        const AuthError(
          message: 'Erreur inattendue lors de la réinitialisation',
        ),
      );
    }
  }

  // ==================== Confirm Password Reset ====================

  Future<void> _onAuthPasswordResetConfirmed(
    AuthPasswordResetConfirmed event,
    Emitter<AuthState> emit,
  ) async {
    try {
      _logger.d('🔐 Confirming password reset');
      emit(const AuthLoading(message: 'Réinitialisation...'));

      await _authRepository.confirmPasswordReset(
        token: event.token,
        newPassword: event.newPassword,
      );

      _logger.i('✅ Password reset confirmed');

      emit(
        const AuthOperationSuccess(
          message: 'Mot de passe réinitialisé avec succès !',
        ),
      );

      // Retourner à la connexion après délai
      await Future.delayed(const Duration(seconds: 2));
      emit(
        const AuthUnauthenticated(
          message: 'Vous pouvez maintenant vous connecter',
        ),
      );
    } on ValidationException catch (e) {
      _logger.e('❌ Validation error: ${e.message}');
      emit(AuthError(message: e.message, errorCode: e.code));
    } on AppException catch (e) {
      _logger.e('❌ Password reset confirmation error: ${e.message}');
      emit(AuthError(message: e.message, errorCode: e.code));
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Unexpected confirmation error',
        error: e,
        stackTrace: stackTrace,
      );
      emit(
        const AuthError(
          message: 'Erreur inattendue lors de la réinitialisation',
        ),
      );
    }
  }

  // ==================== Email Verification ====================

  Future<void> _onAuthVerifyEmailRequested(
    AuthVerifyEmailRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      _logger.d('📧 Verify email attempt');
      emit(const AuthLoading(message: 'Vérification...'));

      await _authRepository.verifyEmail(token: event.token);

      _logger.i('✅ Email verified successfully');

      // Si l'utilisateur est connecté, rafraîchir ses données
      final currentState = state;
      if (currentState is AuthAuthenticated) {
        try {
          final updatedUser = await _authRepository.getCurrentUser();
          emit(AuthOperationSuccess(message: 'Email vérifié avec succès'));

          await Future.delayed(const Duration(seconds: 2));
          emit(
            AuthAuthenticated(
              user: updatedUser,
              isBiometricEnabled: currentState.isBiometricEnabled,
            ),
          );
          return;
        } catch (e) {
          _logger.w(
            '⚠️ Failed to refresh user data after email verification: $e',
          );
        }
      }

      emit(const AuthOperationSuccess(message: 'Email vérifié avec succès'));
    } on AppException catch (e) {
      _logger.e('❌ Verify email error: ${e.message}');
      emit(AuthError(message: e.message, errorCode: e.code));
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Unexpected verify email error',
        error: e,
        stackTrace: stackTrace,
      );
      emit(
        const AuthError(message: 'Erreur inattendue lors de la vérification'),
      );
    }
  }

  Future<void> _onAuthResendVerificationRequested(
    AuthResendVerificationRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      _logger.d('📧 Resend verification for: ${event.email}');
      emit(const AuthLoading(message: 'Envoi...'));

      await _authRepository.resendVerificationEmail(email: event.email);

      _logger.i('✅ Verification email resent to: ${event.email}');

      emit(
        const AuthOperationSuccess(message: 'Email de vérification renvoyé'),
      );
    } on AppException catch (e) {
      _logger.e('❌ Resend verification error: ${e.message}');
      emit(AuthError(message: e.message, errorCode: e.code));
    } catch (e, stackTrace) {
      _logger.e(
        '❌ Unexpected resend verification error',
        error: e,
        stackTrace: stackTrace,
      );
      emit(const AuthError(message: 'Erreur inattendue lors du renvoi'));
    }
  }

  // ==================== Biometric Toggle ====================

  Future<void> _onAuthBiometricToggled(
    AuthBiometricToggled event,
    Emitter<AuthState> emit,
  ) async {
    try {
      final currentState = state;
      if (currentState is! AuthAuthenticated) {
        emit(const AuthError(message: 'Non authentifié'));
        return;
      }

      _logger.d('👆 Toggle biometric: ${event.enabled}');

      if (event.enabled) {
        // Vérifier que la biométrie est disponible
        final isAvailable = await _biometricService.isAvailable();
        if (!isAvailable) {
          emit(
            const AuthError(
              message: 'Authentification biométrique non disponible',
              errorCode: 'BIOMETRIC_NOT_AVAILABLE',
            ),
          );
          return;
        }

        // Authentifier avant d'activer
        final authenticated = await _biometricService.authenticateForSettings();
        if (!authenticated) {
          emit(
            const AuthError(
              message: 'Authentification requise pour activer la biométrie',
              errorCode: 'BIOMETRIC_SETUP_FAILED',
            ),
          );
          return;
        }

        await _biometricService.enable();
        _logger.i('✅ Biometric enabled');
      } else {
        await _biometricService.disable();
        _logger.i('✅ Biometric disabled');
      }

      // Mettre à jour l'état
      emit(currentState.copyWith(isBiometricEnabled: event.enabled));
    } catch (e, stackTrace) {
      _logger.e('❌ Toggle biometric error', error: e, stackTrace: stackTrace);
      emit(
        const AuthError(
          message: 'Erreur lors de la modification des paramètres biométriques',
        ),
      );
    }
  }

  // ==================== Token Refresh ====================

  Future<void> _onAuthTokenRefreshed(
    AuthTokenRefreshed event,
    Emitter<AuthState> emit,
  ) async {
    try {
      _logger.d('🔄 Token refresh requested');

      await _authRepository.refreshToken();

      _logger.i('✅ Token refreshed successfully');
    } catch (e) {
      _logger.e('❌ Token refresh error: $e');
      // Si le refresh échoue, déconnecter
      await _forceLogout();
      emit(
        const AuthUnauthenticated(
          message: 'Session expirée. Veuillez vous reconnecter.',
        ),
      );
    }
  }

  // ==================== Helper Methods ====================

  /// Configure les services externes pour l'utilisateur
  Future<void> _setupUserServices(String userId) async {
    try {
      await _oneSignalService.setExternalUserId(userId);
      _logger.d('✅ OneSignal configured for user: $userId');
    } catch (e) {
      _logger.w('⚠️ Failed to setup OneSignal: $e');
      // Ne pas bloquer le flux principal en cas d'erreur OneSignal
    }
  }

  /// Gère la configuration biométrique après login
  Future<void> _handleBiometricSetup(String email) async {
    try {
      final isBiometricAvailable = await _biometricService.isAvailable();
      if (isBiometricAvailable) {
        await _biometricService.saveCredentialsForBiometric(email: email);
        _logger.d('✅ Biometric credentials saved for: $email');
      }
    } catch (e) {
      _logger.w('⚠️ Failed to setup biometric: $e');
      // Ne pas bloquer le login en cas d'erreur biométrique
    }
  }

  /// Déconnexion complète avec gestion des services
  Future<void> _performLogout() async {
    try {
      await _authRepository.logout();
    } catch (e) {
      _logger.w('⚠️ Logout API call failed: $e');
    }

    await _cleanupUserServices();
  }

  /// Déconnexion forcée en cas d'erreur
  Future<void> _forceLogout() async {
    try {
      await _authRepository.logout();
    } catch (e) {
      _logger.w('⚠️ Force logout API call failed: $e');
    }

    await _cleanupUserServices();
  }

  /// Nettoyage des services utilisateur
  Future<void> _cleanupUserServices() async {
    try {
      await _oneSignalService.removeExternalUserId();
      _logger.d('✅ User services cleaned up');
    } catch (e) {
      _logger.w('⚠️ Error cleaning up user services: $e');
    }
  }
}
