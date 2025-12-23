/// Auth Events
///
/// Tous les événements liés à l'authentification
library;

import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// Vérifier le statut d'authentification au démarrage
class AuthCheckRequested extends AuthEvent {
  const AuthCheckRequested();
}

/// Login avec email et mot de passe
class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;
  final bool rememberMe;

  const AuthLoginRequested({
    required this.email,
    required this.password,
    this.rememberMe = false,
  });

  @override
  List<Object?> get props => [email, password, rememberMe];
}

/// Login avec biométrie
class AuthBiometricLoginRequested extends AuthEvent {
  const AuthBiometricLoginRequested();
}

/// Register nouveau compte
class AuthRegisterRequested extends AuthEvent {
  final String email;
  final String password;
  final String fullName;
  final String? phone;
  final String preferredLanguage;

  const AuthRegisterRequested({
    required this.email,
    required this.password,
    required this.fullName,
    this.phone,
    this.preferredLanguage = 'fr',
  });

  @override
  List<Object?> get props => [
    email,
    password,
    fullName,
    phone,
    preferredLanguage,
  ];
}

/// Logout
class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

/// Changer le mot de passe
class AuthChangePasswordRequested extends AuthEvent {
  final String currentPassword;
  final String newPassword;

  const AuthChangePasswordRequested({
    required this.currentPassword,
    required this.newPassword,
  });

  @override
  List<Object?> get props => [currentPassword, newPassword];
}

/// Reset password
class AuthResetPasswordRequested extends AuthEvent {
  final String email;

  const AuthResetPasswordRequested({required this.email});

  @override
  List<Object?> get props => [email];
}

/// Vérifier l'email
class AuthVerifyEmailRequested extends AuthEvent {
  final String token;

  const AuthVerifyEmailRequested({required this.token});

  @override
  List<Object?> get props => [token];
}

/// Renvoyer l'email de vérification
class AuthResendVerificationRequested extends AuthEvent {
  final String email;

  const AuthResendVerificationRequested({required this.email});

  @override
  List<Object?> get props => [email];
}

/// Activer/désactiver la biométrie
class AuthBiometricToggled extends AuthEvent {
  final bool enabled;

  const AuthBiometricToggled({required this.enabled});

  @override
  List<Object?> get props => [enabled];
}

/// Mettre à jour le token (après refresh)
class AuthTokenRefreshed extends AuthEvent {
  const AuthTokenRefreshed();
}

// Événement de confirmation de réinitialisation de mot de passe
class AuthPasswordResetConfirmed extends AuthEvent {
  final String token;
  final String newPassword;

  const AuthPasswordResetConfirmed({
    required this.token,
    required this.newPassword,
  });

  @override
  List<Object?> get props => [token, newPassword];
}
