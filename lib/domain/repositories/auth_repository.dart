import 'package:dartz/dartz.dart';
import 'package:rubbi_transfer_app/core/error/failures.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  /// Connexion avec email et mot de passe
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  });

  /// Inscription d'un nouvel utilisateur
  Future<Either<Failure, User>> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String countryCode,
  });

  /// Déconnexion
  Future<Either<Failure, void>> logout();

  /// Vérification du code OTP
  Future<Either<Failure, void>> verifyOTP({
    required String code,
    required String type, // 'email' or 'phone'
  });

  /// Renvoi du code OTP
  Future<Either<Failure, void>> resendOTP({required String type});

  /// Réinitialisation du mot de passe
  Future<Either<Failure, void>> resetPassword({required String email});

  /// Changement du mot de passe
  Future<Either<Failure, void>> changePassword({
    required String oldPassword,
    required String newPassword,
  });

  /// Récupération de l'utilisateur courant
  Future<Either<Failure, User>> getCurrentUser();

  /// Vérification si l'utilisateur est connecté
  Future<bool> isLoggedIn();

  /// Récupération du token d'authentification
  Future<String?> getAuthToken();

  /// Sauvegarde du token d'authentification
  Future<void> saveAuthToken(String token);

  /// Suppression du token d'authentification
  Future<void> deleteAuthToken();
}
