import 'package:dartz/dartz.dart';
import '../entities/recipient.dart';
import '../../core/error/failures.dart';

abstract class RecipientRepository {
  /// Récupérer tous les destinataires de l'utilisateur
  Future<Either<Failure, List<Recipient>>> getRecipients({
    int page = 1,
    int limit = 50,
  });

  /// Récupérer un destinataire par ID
  Future<Either<Failure, Recipient>> getRecipientById(String id);

  /// Créer un nouveau destinataire
  Future<Either<Failure, Recipient>> createRecipient({
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String countryCode,
    required String currency,
    required RecipientMethod receivingMethod,
    String? email,
    String? bankName,
    String? accountNumber,
    String? cardNumber,
    String? walletId,
  });

  /// Mettre à jour un destinataire
  Future<Either<Failure, Recipient>> updateRecipient({
    required String id,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? email,
    String? bankName,
    String? accountNumber,
    String? cardNumber,
    String? walletId,
    bool? isFavorite,
  });

  /// Supprimer un destinataire
  Future<Either<Failure, void>> deleteRecipient(String id);

  /// Récupérer les destinataires favoris
  Future<Either<Failure, List<Recipient>>> getFavoriteRecipients();

  /// Ajouter/Retirer un destinataire des favoris
  Future<Either<Failure, Recipient>> toggleFavorite(String id);

  /// Rechercher un destinataire
  Future<Either<Failure, List<Recipient>>> searchRecipients(String query);
}
