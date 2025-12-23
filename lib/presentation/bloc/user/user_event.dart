import 'package:equatable/equatable.dart';

import '../../../data/models/user_model.dart';

/// 🎯 Événements du User Bloc
abstract class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object?> get props => [];
}

/// Charger le profil de l'utilisateur
class UserLoadProfile extends UserEvent {}

/// Mettre à jour le profil
class UserUpdateProfile extends UserEvent {
  final UpdateProfileRequest request;
  const UserUpdateProfile(this.request);

  @override
  List<Object?> get props => [request];
}

/// Charger les statistiques de l'utilisateur connecté
class UserLoadStats extends UserEvent {
  const UserLoadStats();
}

class ResetUserProfile extends UserEvent {}
