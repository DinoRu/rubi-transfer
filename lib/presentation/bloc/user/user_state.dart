/// États du UserBloc
library;

import 'package:equatable/equatable.dart';

import '../../../data/models/user_model.dart';

/// États utilisateur
sealed class UserState extends Equatable {
  const UserState();

  @override
  List<Object?> get props => [];
}

// ---------------------------------------------------------------------------
//                              ÉTATS DE BASE
// ---------------------------------------------------------------------------

/// État initial
class UserInitial extends UserState {
  const UserInitial();
}

/// Chargement en cours
class UserLoading extends UserState {
  const UserLoading();
}

/// Erreur
class UserError extends UserState {
  final String message;
  final String? code;

  const UserError({required this.message, this.code});

  @override
  List<Object?> get props => [message, code];
}

// ---------------------------------------------------------------------------
//                              PROFIL
// ---------------------------------------------------------------------------

/// Profil chargé
class UserProfileLoaded extends UserState {
  final UserModel user;

  const UserProfileLoaded(this.user);

  @override
  List<Object?> get props => [user];
}

/// Profil mis à jour avec succès
class UserProfileUpdated extends UserState {
  final UserModel user;

  const UserProfileUpdated(this.user);

  @override
  List<Object?> get props => [user];
}

// ---------------------------------------------------------------------------
//                              STATISTIQUES
// ---------------------------------------------------------------------------

/// Statistiques chargées
class UserStatsLoaded extends UserState {
  final UserStats stats;

  const UserStatsLoaded(this.stats);

  @override
  List<Object?> get props => [stats];
}

// ---------------------------------------------------------------------------
//                              UTILITAIRES
// ---------------------------------------------------------------------------

/// Résultat de vérification d'email
class UserEmailChecked extends UserState {
  final String email;
  final bool exists;

  const UserEmailChecked({required this.email, required this.exists});

  @override
  List<Object?> get props => [email, exists];
}
