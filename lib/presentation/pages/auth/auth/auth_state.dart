/// Auth States
///
/// Tous les états liés à l'authentification
library;

import 'package:equatable/equatable.dart';

import '../../../../data/models/user_model.dart';

/// État de base
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// État initial (chargement de la vérification)
class AuthInitial extends AuthState {
  const AuthInitial();
}

/// État de chargement
class AuthLoading extends AuthState {
  final String? message;

  const AuthLoading({this.message});

  @override
  List<Object?> get props => [message];
}

/// État non authentifié
class AuthUnauthenticated extends AuthState {
  final String? message;

  const AuthUnauthenticated({this.message});

  @override
  List<Object?> get props => [message];
}

/// État authentifié
class AuthAuthenticated extends AuthState {
  final UserModel user;
  final bool isBiometricEnabled;

  const AuthAuthenticated({
    required this.user,
    this.isBiometricEnabled = false,
  });

  @override
  List<Object?> get props => [user, isBiometricEnabled];

  /// Copier avec modification
  AuthAuthenticated copyWith({UserModel? user, bool? isBiometricEnabled}) {
    return AuthAuthenticated(
      user: user ?? this.user,
      isBiometricEnabled: isBiometricEnabled ?? this.isBiometricEnabled,
    );
  }
}

/// État d'erreur
class AuthError extends AuthState {
  final String message;
  final String? errorCode;
  final Map<String, dynamic>? errors; // Pour validation errors

  const AuthError({required this.message, this.errorCode, this.errors});

  @override
  List<Object?> get props => [message, errorCode, errors];

  /// Obtenir le premier message d'erreur
  String get firstError {
    if (errors != null && errors!.isNotEmpty) {
      final firstKey = errors!.keys.first;
      final value = errors![firstKey];
      if (value is List && value.isNotEmpty) {
        return value.first.toString();
      }
      return value.toString();
    }
    return message;
  }

  /// Obtenir les erreurs pour un champ
  List<String>? getFieldErrors(String field) {
    if (errors == null) return null;
    final fieldErrors = errors![field];
    if (fieldErrors is List) {
      return fieldErrors.cast<String>();
    }
    return null;
  }
}

/// État de succès d'une opération (sans auth)
class AuthOperationSuccess extends AuthState {
  final String message;

  const AuthOperationSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

/// État de vérification biométrique en cours
class AuthBiometricCheckInProgress extends AuthState {
  const AuthBiometricCheckInProgress();
}

/// État biométrie disponible (mais pas encore activée)
class AuthBiometricAvailable extends AuthState {
  final UserModel user;
  final bool isBiometricAvailable;

  const AuthBiometricAvailable({
    required this.user,
    required this.isBiometricAvailable,
  });

  @override
  List<Object?> get props => [user, isBiometricAvailable];
}

/// État : Mot de passe changé
class AuthPasswordChanged extends AuthState {}

/// État : Email de réinitialisation envoyé
class AuthPasswordResetEmailSent extends AuthState {}

/// État : Email vérifié
class AuthEmailVerified extends AuthState {
  final UserModel user;

  const AuthEmailVerified(this.user);

  @override
  List<Object?> get props => [user];
}
