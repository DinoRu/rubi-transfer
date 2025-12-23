/// Service OneSignal
///
/// Gère toutes les notifications push via OneSignal (initialisation,
/// gestion utilisateur, tags, permissions, handlers, etc.)
///
/// Utilisation :
/// ```dart
/// await OneSignalService.initialize('your-app-id');
/// OneSignalService().setNotificationReceivedHandler((notif) => ...);
/// ```
library;

import 'package:logger/logger.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

class OneSignalService {
  // Singleton
  static final OneSignalService _instance = OneSignalService._internal();
  factory OneSignalService() => _instance;
  OneSignalService._internal();

  // Logger
  static final _logger = Logger();

  // Handlers
  Function(OSNotification)? _onNotificationReceived;
  Function(OSNotificationClickEvent)? _onNotificationClicked;

  // ===========================================================================
  // INITIALIZATION
  // ===========================================================================

  /// Initialise OneSignal
  ///
  /// À appeler **dans `main()` avant `runApp()`**.
  static Future<void> initialize(String appId) async {
    try {
      _logger.d('Initialisation de OneSignal...');

      // Debug uniquement en développement
      OneSignal.Debug.setLogLevel(OSLogLevel.verbose);

      // Initialisation
      OneSignal.initialize(appId);

      // Demande de permission
      final granted = await OneSignal.Notifications.requestPermission(true);

      if (granted) {
        _logger.i('OneSignal initialisé - Permission accordée');
      } else {
        _logger.w('OneSignal initialisé - Permission refusée');
      }
    } catch (e) {
      _logger.e('Erreur lors de l’initialisation OneSignal : $e');
    }
  }

  // ===========================================================================
  // USER MANAGEMENT
  // ===========================================================================

  /// Associe un utilisateur externe (ID backend)
  Future<void> setExternalUserId(String userId) async {
    try {
      _logger.d('Association utilisateur externe : $userId');
      OneSignal.login(userId);
      _logger.i('Utilisateur externe associé : $userId');
    } catch (e) {
      _logger.e('Erreur lors de l’association : $e');
    }
  }

  /// Supprime l’association utilisateur externe
  Future<void> removeExternalUserId() async {
    try {
      _logger.d('Suppression de l’utilisateur externe');
      OneSignal.logout();
      _logger.i('Utilisateur externe supprimé');
    } catch (e) {
      _logger.e('Erreur lors de la suppression : $e');
    }
  }

  // ===========================================================================
  // TAGS
  // ===========================================================================

  /// Envoie des tags à OneSignal
  Future<void> sendTags(Map<String, String> tags) async {
    if (tags.isEmpty) return;
    try {
      _logger.d('Envoi des tags : $tags');
      OneSignal.User.addTags(tags);
      _logger.i('Tags envoyés avec succès');
    } catch (e) {
      _logger.e('Erreur envoi tags : $e');
    }
  }

  /// Supprime des tags
  Future<void> removeTags(List<String> keys) async {
    if (keys.isEmpty) return;
    try {
      _logger.d('Suppression des tags : $keys');
      OneSignal.User.removeTags(keys);
      _logger.i('Tags supprimés');
    } catch (e) {
      _logger.e('Erreur suppression tags : $e');
    }
  }

  // ===========================================================================
  // EMAIL & SMS
  // ===========================================================================

  Future<void> setEmail(String email) async {
    try {
      _logger.d('Ajout email : $email');
      OneSignal.User.addEmail(email);
      _logger.i('Email ajouté');
    } catch (e) {
      _logger.e('Erreur ajout email : $e');
    }
  }

  Future<void> removeEmail(String email) async {
    try {
      _logger.d('Suppression email : $email');
      OneSignal.User.removeEmail(email);
      _logger.i('Email supprimé');
    } catch (e) {
      _logger.e('Erreur suppression email : $e');
    }
  }

  Future<void> setSmsNumber(String phoneNumber) async {
    try {
      _logger.d('Ajout numéro SMS : $phoneNumber');
      OneSignal.User.addSms(phoneNumber);
      _logger.i('Numéro SMS ajouté');
    } catch (e) {
      _logger.e('Erreur ajout SMS : $e');
    }
  }

  Future<void> removeSmsNumber(String phoneNumber) async {
    try {
      _logger.d('Suppression numéro SMS : $phoneNumber');
      OneSignal.User.removeSms(phoneNumber);
      _logger.i('Numéro SMS supprimé');
    } catch (e) {
      _logger.e('Erreur suppression SMS : $e');
    }
  }

  // ===========================================================================
  // NOTIFICATION HANDLERS
  // ===========================================================================

  /// Handler : notification reçue (en premier plan)
  void setNotificationReceivedHandler(Function(OSNotification) handler) {
    _logger.d('Handler notification reçue configuré');
    _onNotificationReceived = handler;

    OneSignal.Notifications.addForegroundWillDisplayListener((event) {
      final notif = event.notification;
      _logger.d('Notification reçue (foreground)');
      _logger.d(' • Titre : ${notif.title}');
      _logger.d(' • Corps : ${notif.body}');
      _logger.d(' • Données : ${notif.additionalData}');

      // Appelle le callback personnalisé
      _onNotificationReceived?.call(notif);

      // Affiche la notification
      event.preventDefault();
      event.notification.display();
    });
  }

  /// Handler : clic sur notification
  void setNotificationClickedHandler(
    Function(OSNotificationClickEvent) handler,
  ) {
    _logger.d('Handler clic notification configuré');
    _onNotificationClicked = handler;

    OneSignal.Notifications.addClickListener((event) {
      final notif = event.notification;
      _logger.d('Notification cliquée');
      //   _logger.d(' • Action ID : ${notif.actionId}');
      _logger.d(' • Données : ${notif.additionalData}');

      _onNotificationClicked?.call(event);
    });
  }

  // ===========================================================================
  // PERMISSIONS
  // ===========================================================================

  Future<bool> requestPermission() async {
    try {
      _logger.d('Demande permission notifications');
      final granted = await OneSignal.Notifications.requestPermission(true);
      granted
          ? _logger.i('Permission accordée')
          : _logger.w('Permission refusée');
      return granted;
    } catch (e) {
      _logger.e('Erreur permission : $e');
      return false;
    }
  }

  Future<bool> hasPermission() async {
    try {
      final permission = OneSignal.Notifications.permission;
      _logger.d('Permission actuelle : $permission');
      return permission;
    } catch (e) {
      _logger.e('Erreur vérification permission : $e');
      return false;
    }
  }

  // ===========================================================================
  // DEVICE & TOKEN
  // ===========================================================================

  String? getDeviceId() {
    try {
      final id = OneSignal.User.pushSubscription.id;
      _logger.d('Device ID (Player ID) : $id');
      return id;
    } catch (e) {
      _logger.e('Erreur récupération Device ID : $e');
      return null;
    }
  }

  String? getPushToken() {
    try {
      final token = OneSignal.User.pushSubscription.token;
      _logger.d('Push Token : $token');
      return token;
    } catch (e) {
      _logger.e('Erreur récupération token : $e');
      return null;
    }
  }

  // ===========================================================================
  // OPT IN / OUT
  // ===========================================================================

  Future<void> optIn() async {
    try {
      _logger.d('Activation notifications push');
      OneSignal.User.pushSubscription.optIn();
      _logger.i('Notifications activées');
    } catch (e) {
      _logger.e('Erreur opt-in : $e');
    }
  }

  Future<void> optOut() async {
    try {
      _logger.d('Désactivation notifications push');
      OneSignal.User.pushSubscription.optOut();
      _logger.i('Notifications désactivées');
    } catch (e) {
      _logger.e('Erreur opt-out : $e');
    }
  }

  // ===========================================================================
  // IN-APP MESSAGES
  // ===========================================================================

  void setInAppMessagesPaused(bool paused) {
    try {
      _logger.d('In-app messages paused : $paused');
      OneSignal.InAppMessages.paused(paused);
      _logger.i('In-app messages mis en pause : $paused');
    } catch (e) {
      _logger.e('Erreur pause in-app : $e');
    }
  }

  void addTrigger(String key, String value) {
    try {
      _logger.d('Trigger ajouté : $key = $value');
      OneSignal.InAppMessages.addTrigger(key, value);
      _logger.i('Trigger ajouté');
    } catch (e) {
      _logger.e('Erreur ajout trigger : $e');
    }
  }

  void removeTrigger(String key) {
    try {
      _logger.d('Trigger supprimé : $key');
      OneSignal.InAppMessages.removeTrigger(key);
      _logger.i('Trigger supprimé');
    } catch (e) {
      _logger.e('Erreur suppression trigger : $e');
    }
  }

  // ===========================================================================
  // LOCATION
  // ===========================================================================

  void setLocationShared(bool shared) {
    try {
      _logger.d('Partage localisation : $shared');
      OneSignal.Location.setShared(shared);
      _logger.i('Localisation partagée : $shared');
    } catch (e) {
      _logger.e('Erreur partage localisation : $e');
    }
  }

  // Note : OneSignal ne gère pas directement la permission de localisation
  // Utilise `permission_handler` si besoin

  // ===========================================================================
  // UTILS : CONFIGURATION COMPLÈTE
  // ===========================================================================

  /// Configure un utilisateur complet après login
  Future<void> configureUser({
    required String userId,
    required String email,
    String? phone,
    Map<String, String>? tags,
  }) async {
    try {
      _logger.d('Configuration utilisateur complet : $userId');
      await setExternalUserId(userId);
      await setEmail(email);
      if (phone != null && phone.isNotEmpty) await setSmsNumber(phone);
      if (tags != null && tags.isNotEmpty) await sendTags(tags);
      _logger.i('Utilisateur configuré avec succès');
    } catch (e) {
      _logger.e('Erreur configuration utilisateur : $e');
    }
  }

  /// Nettoie les données utilisateur (logout)
  Future<void> clearUser() async {
    try {
      _logger.d('Nettoyage données utilisateur');
      await removeExternalUserId();
      _logger.i('Données utilisateur nettoyées');
    } catch (e) {
      _logger.e('Erreur nettoyage utilisateur : $e');
    }
  }
}
