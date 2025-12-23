/// Bloc pour la gestion des utilisateurs
///
/// Gère toutes les opérations utilisateur via le repository
library;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';

import '../../../core/exceptions/app_exception.dart';
import '../../../data/repositories/user_repository.dart';
import 'user_event.dart';
import 'user_state.dart';

/// Bloc utilisateur
class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository _repository;
  final Logger _logger;

  UserBloc({UserRepository? repository})
    : _repository = repository ?? UserRepository(),
      _logger = Logger(
        printer: PrettyPrinter(methodCount: 0, colors: true, printEmojis: true),
      ),
      super(const UserInitial()) {
    // Enregistrer les handlers
    on<UserLoadProfile>(_onLoadProfile);
    on<UserUpdateProfile>(_onUpdateProfile);
    on<UserLoadStats>(_onLoadStats);
    on<ResetUserProfile>((event, emit) {
      emit(const UserInitial());
    });
  }

  // ---------------------------------------------------------------------------
  //                              PROFIL
  // ---------------------------------------------------------------------------

  /// Charger le profil de l'utilisateur connecté
  Future<void> _onLoadProfile(
    UserLoadProfile event,
    Emitter<UserState> emit,
  ) async {
    try {
      _logger.d('📥 Chargement du profil...');
      emit(const UserLoading());

      final user = await _repository.getMyProfile();

      emit(UserProfileLoaded(user));
      _logger.i('✅ Profil chargé: ${user.email}');
    } on AppException catch (e) {
      _logger.e('❌ Erreur: ${e.message}');
      emit(UserError(message: e.message, code: e.code));
    } catch (e) {
      _logger.e('❌ Erreur inattendue: $e');
      emit(const UserError(message: 'Une erreur inattendue est survenue'));
    }
  }

  /// Mettre à jour le profil
  Future<void> _onUpdateProfile(
    UserUpdateProfile event,
    Emitter<UserState> emit,
  ) async {
    try {
      _logger.d('📝 Mise à jour du profil...');
      emit(const UserLoading());

      final user = await _repository.updateMyProfile(event.request);

      emit(UserProfileUpdated(user));
      _logger.i('✅ Profil mis à jour: ${user.email}');

      // Recharger le profil complet après mise à jour
      await Future.delayed(const Duration(milliseconds: 500));
      add(UserLoadProfile());
    } on AppException catch (e) {
      _logger.e('❌ Erreur: ${e.message}');
      emit(UserError(message: e.message, code: e.code));
    } catch (e) {
      _logger.e('❌ Erreur inattendue: $e');
      emit(const UserError(message: 'Erreur lors de la mise à jour du profil'));
    }
  }

  // ---------------------------------------------------------------------------
  //                              STATISTIQUES
  // ---------------------------------------------------------------------------

  /// Charger les statistiques de l'utilisateur connecté
  Future<void> _onLoadStats(
    UserLoadStats event,
    Emitter<UserState> emit,
  ) async {
    try {
      _logger.d('📊 Chargement des statistiques...');
      emit(const UserLoading());

      final stats = await _repository.getMyStats();

      emit(UserStatsLoaded(stats));
      _logger.i('✅ Statistiques chargées');
    } on AppException catch (e) {
      _logger.e('❌ Erreur: ${e.message}');
      emit(UserError(message: e.message, code: e.code));
    } catch (e) {
      _logger.e('❌ Erreur inattendue: $e');
      emit(
        const UserError(message: 'Erreur lors du chargement des statistiques'),
      );
    }
  }

  // ---------------------------------------------------------------------------
  //                              UTILITAIRES
  // ---------------------------------------------------------------------------

  /// Vérifier si un email existe
  //   Future<void> _onCheckEmail(
  //     UserCheckEmail event,
  //     Emitter<UserState> emit,
  //   ) async {
  //     try {
  //       _logger.d('🔍 Vérification de l\'email: ${event.email}');

  //       final exists = await _repository.checkEmailExists(event.email);

  //       emit(UserEmailChecked(email: event.email, exists: exists));
  //       _logger.i('✅ Email existe: $exists');
  //     } on AppException catch (e) {
  //       _logger.e('❌ Erreur: ${e.message}');
  //       emit(UserError(message: e.message, code: e.code));
  //     } catch (e) {
  //       _logger.e('❌ Erreur inattendue: $e');
  //       emit(
  //         const UserError(message: 'Erreur lors de la vérification de l\'email'),
  //       );
  //     }
  //   }
}
