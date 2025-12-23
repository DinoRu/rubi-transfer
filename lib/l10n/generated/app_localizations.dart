import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
    Locale('ru'),
  ];

  /// Titre de l'application
  ///
  /// In fr, this message translates to:
  /// **'RubiTransfer'**
  String get appTitle;

  /// Salutation
  ///
  /// In fr, this message translates to:
  /// **'Bonjour,'**
  String get hello;

  /// Titre de la page profil
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get profile;

  /// Bouton pour modifier le profil
  ///
  /// In fr, this message translates to:
  /// **'Modifier le profil'**
  String get editProfile;

  /// Titre des taux de change
  ///
  /// In fr, this message translates to:
  /// **'Taux de change'**
  String get exchangeRates;

  /// Bouton taux
  ///
  /// In fr, this message translates to:
  /// **'Taux'**
  String get rates;

  /// Bouton transférer
  ///
  /// In fr, this message translates to:
  /// **'Transférer'**
  String get transfer;

  /// Statut mis à jour
  ///
  /// In fr, this message translates to:
  /// **'Mis à jour'**
  String get updated;

  /// Titre des transactions récentes
  ///
  /// In fr, this message translates to:
  /// **'Transactions récentes'**
  String get recentTransactions;

  /// Bouton voir tout
  ///
  /// In fr, this message translates to:
  /// **'Voir tout'**
  String get seeAll;

  /// Section compte
  ///
  /// In fr, this message translates to:
  /// **'COMPTE'**
  String get account;

  /// Titre des informations personnelles
  ///
  /// In fr, this message translates to:
  /// **'Informations personnelles'**
  String get personalInformation;

  /// Description des informations personnelles
  ///
  /// In fr, this message translates to:
  /// **'Gérer vos données personnelles'**
  String get manageYourData;

  /// Titre de la sécurité
  ///
  /// In fr, this message translates to:
  /// **'Sécurité'**
  String get security;

  /// Description de la sécurité
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe et sécurité'**
  String get passwordAndSecurity;

  /// Menu moyens de paiement
  ///
  /// In fr, this message translates to:
  /// **'Mode de paiement'**
  String get paymentMethods;

  /// Sous-titre moyens de paiement
  ///
  /// In fr, this message translates to:
  /// **'Cartes et comptes'**
  String get cardsAndAccounts;

  /// Section préférences
  ///
  /// In fr, this message translates to:
  /// **'Préférences'**
  String get preferences;

  /// Menu notifications
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// Sous-titre notifications
  ///
  /// In fr, this message translates to:
  /// **'Personnaliser les alertes'**
  String get customizeAlerts;

  /// Menu apparence
  ///
  /// In fr, this message translates to:
  /// **'Apparence'**
  String get appearance;

  /// Thème clair
  ///
  /// In fr, this message translates to:
  /// **'Clair'**
  String get light;

  /// Thème sombre
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get dark;

  /// Thème automatique
  ///
  /// In fr, this message translates to:
  /// **'Automatique'**
  String get automatic;

  /// Titre sélection thème
  ///
  /// In fr, this message translates to:
  /// **'Choisir un thème'**
  String get chooseTheme;

  /// Info changement thème
  ///
  /// In fr, this message translates to:
  /// **'Les changements de thème s\'appliquent immédiatement.'**
  String get themeChangesAppliedImmediately;

  /// Description thème clair
  ///
  /// In fr, this message translates to:
  /// **'Thème lumineux pour une utilisation de jour'**
  String get lightThemeDescription;

  /// Description thème sombre
  ///
  /// In fr, this message translates to:
  /// **'Thème sombre pour réduire la fatigue oculaire'**
  String get darkThemeDescription;

  /// Description thème automatique
  ///
  /// In fr, this message translates to:
  /// **'Suit les réglages de votre appareil et change selon l\'heure de la journée'**
  String get automaticThemeDescription;

  /// Menu langue
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get language;

  /// Menu devise
  ///
  /// In fr, this message translates to:
  /// **'Devise'**
  String get currency;

  /// Section support
  ///
  /// In fr, this message translates to:
  /// **'Support'**
  String get support;

  /// Titre du centre d'aide
  ///
  /// In fr, this message translates to:
  /// **'Centre d\'aide'**
  String get helpCenter;

  /// Description du centre d'aide
  ///
  /// In fr, this message translates to:
  /// **'FAQ et support'**
  String get faqAndSupport;

  /// Menu support
  ///
  /// In fr, this message translates to:
  /// **'Support'**
  String get supportMenu;

  /// Sous-titre support
  ///
  /// In fr, this message translates to:
  /// **'Contactez-nous'**
  String get contactUs;

  /// Menu à propos
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get about;

  /// Numéro de version
  ///
  /// In fr, this message translates to:
  /// **'Version 1.0.0'**
  String get version;

  /// Bouton déconnexion
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get logout;

  /// Titre modal déconnexion
  ///
  /// In fr, this message translates to:
  /// **'Déconnexion'**
  String get logoutTitle;

  /// Message de confirmation déconnexion
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous vraiment vous déconnecter ?'**
  String get logoutConfirmation;

  /// Bouton annuler
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// Bouton confirmer déconnexion
  ///
  /// In fr, this message translates to:
  /// **'Déconnecter'**
  String get disconnect;

  /// Message succès déconnexion
  ///
  /// In fr, this message translates to:
  /// **'Déconnexion réussie'**
  String get logoutSuccess;

  /// Message pour les fonctionnalités à venir
  ///
  /// In fr, this message translates to:
  /// **'{feature} - Bientôt disponible'**
  String comingSoon(String feature);

  /// Titre sélection langue
  ///
  /// In fr, this message translates to:
  /// **'Choisissez votre langue'**
  String get chooseLanguage;

  /// Info changement langue
  ///
  /// In fr, this message translates to:
  /// **'La langue sera appliquée immédiatement à toute l\'application'**
  String get languageAppliedImmediately;

  /// Langue française
  ///
  /// In fr, this message translates to:
  /// **'Français'**
  String get french;

  /// Langue russe
  ///
  /// In fr, this message translates to:
  /// **'Русский'**
  String get russian;

  /// Langue anglaise
  ///
  /// In fr, this message translates to:
  /// **'English'**
  String get english;

  /// Sous-titre français
  ///
  /// In fr, this message translates to:
  /// **'French'**
  String get frenchSubtitle;

  /// Sous-titre russe
  ///
  /// In fr, this message translates to:
  /// **'Russian'**
  String get russianSubtitle;

  /// Sous-titre anglais
  ///
  /// In fr, this message translates to:
  /// **'Anglais'**
  String get englishSubtitle;

  /// Titre des détails de transaction
  ///
  /// In fr, this message translates to:
  /// **'Détails de la transaction'**
  String get transactionDetails;

  /// Statut transaction terminée
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get statusCompleted;

  /// Statut transaction en cours
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get statusPending;

  /// Statut transaction échouée
  ///
  /// In fr, this message translates to:
  /// **'Échoué'**
  String get statusFailed;

  /// Statut transaction annulée
  ///
  /// In fr, this message translates to:
  /// **'Annulé'**
  String get statusCancelled;

  /// Montant envoyé
  ///
  /// In fr, this message translates to:
  /// **'Vous avez envoyé'**
  String get youSent;

  /// Montant reçu
  ///
  /// In fr, this message translates to:
  /// **'Reçu'**
  String get received;

  /// Section informations
  ///
  /// In fr, this message translates to:
  /// **'Informations'**
  String get information;

  /// Identifiant de transaction
  ///
  /// In fr, this message translates to:
  /// **'ID'**
  String get transactionId;

  /// Destinataire du transfert
  ///
  /// In fr, this message translates to:
  /// **'Destinataire'**
  String get recipient;

  /// Pays du destinataire
  ///
  /// In fr, this message translates to:
  /// **'Pays'**
  String get country;

  /// Statut de la transaction
  ///
  /// In fr, this message translates to:
  /// **'Statut'**
  String get status;

  /// Méthode de paiement utilisée
  ///
  /// In fr, this message translates to:
  /// **'Méthode d\'envoi'**
  String get sendingMethod;

  /// Méthode de réception du bénéficiaire
  ///
  /// In fr, this message translates to:
  /// **'Méthode de réception'**
  String get receivingMethod;

  /// Bouton télécharger reçu
  ///
  /// In fr, this message translates to:
  /// **'Reçu'**
  String get receipt;

  /// Bouton partager
  ///
  /// In fr, this message translates to:
  /// **'Partager'**
  String get share;

  /// Message reçu téléchargé
  ///
  /// In fr, this message translates to:
  /// **'Reçu téléchargé !'**
  String get receiptDownloaded;

  /// Message partagé avec succès
  ///
  /// In fr, this message translates to:
  /// **'Transaction partagée !'**
  String get shared;

  /// Lien pour voir les détails
  ///
  /// In fr, this message translates to:
  /// **'Voir détails'**
  String get viewDetails;

  /// Titre de l'historique des transactions
  ///
  /// In fr, this message translates to:
  /// **'Historique'**
  String get transactionHistory;

  /// Filtre pour toutes les transactions
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get allTransactions;

  /// Filtre pour transactions terminées
  ///
  /// In fr, this message translates to:
  /// **'Terminés'**
  String get completedTransactions;

  /// Filtre pour transactions en cours
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get pendingTransactions;

  /// Filtre pour transactions échouées
  ///
  /// In fr, this message translates to:
  /// **'Échoués'**
  String get failedTransactions;

  /// Message pas de transactions
  ///
  /// In fr, this message translates to:
  /// **'Aucune transaction'**
  String get noTransactions;

  /// Message pas encore de transactions
  ///
  /// In fr, this message translates to:
  /// **'Vos transactions apparaîtront ici'**
  String get noTransactionsYet;

  /// Message pas de transactions filtrées
  ///
  /// In fr, this message translates to:
  /// **'Aucune transaction {filter}'**
  String noFilteredTransactions(String filter);

  /// Étiquette pour la devise source dans les taux de change
  ///
  /// In fr, this message translates to:
  /// **'De'**
  String get fromLabel;

  /// Étiquette pour la devise cible dans les taux de change
  ///
  /// In fr, this message translates to:
  /// **'Vers'**
  String get toLabel;

  /// Titre de l'écran d'envoi d'argent
  ///
  /// In fr, this message translates to:
  /// **'Envoyer de l\'argent'**
  String get sendMoneyTitle;

  /// Section vous envoyez
  ///
  /// In fr, this message translates to:
  /// **'Vous envoyez'**
  String get youSend;

  /// Section destinataire reçoit
  ///
  /// In fr, this message translates to:
  /// **'Le destinataire reçoit'**
  String get recipientReceives;

  /// Message d'erreur pour montant vide
  ///
  /// In fr, this message translates to:
  /// **'Entrez le montant'**
  String get enterAmount;

  /// Message d'erreur pour montant minimum
  ///
  /// In fr, this message translates to:
  /// **'Minimum 1 000 RUB'**
  String get minimumAmount;

  /// Message d'erreur pour montant maximum
  ///
  /// In fr, this message translates to:
  /// **'Maximum 600 000 RUB'**
  String get maximumAmount;

  /// Détail montant à envoyer
  ///
  /// In fr, this message translates to:
  /// **'Montant à envoyer'**
  String get amountToSend;

  /// Détail frais de transfert
  ///
  /// In fr, this message translates to:
  /// **'Frais de transfert'**
  String get transferFees;

  /// Détail total à payer
  ///
  /// In fr, this message translates to:
  /// **'Total à payer'**
  String get totalToPay;

  /// Bouton continuer
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get continueButton;

  /// Info taux de change garanti
  ///
  /// In fr, this message translates to:
  /// **'Taux de change garanti'**
  String get exchangeRateGuaranteed;

  /// Titre de l'écran des détails du destinataire
  ///
  /// In fr, this message translates to:
  /// **'Informations du destinataire'**
  String get recipientDetailsTitle;

  /// Erreur sélection pays
  ///
  /// In fr, this message translates to:
  /// **'Veuillez sélectionner un pays'**
  String get selectCountryError;

  /// Erreur sélection méthode
  ///
  /// In fr, this message translates to:
  /// **'Veuillez sélectionner une méthode'**
  String get selectMethodError;

  /// Bouton continuer vers paiement
  ///
  /// In fr, this message translates to:
  /// **'Continuer vers le paiement'**
  String get continueToPayment;

  /// Label montant à envoyer
  ///
  /// In fr, this message translates to:
  /// **'Montant à envoyer'**
  String get amountToSendLabel;

  /// Label vers devise
  ///
  /// In fr, this message translates to:
  /// **'vers {currency}'**
  String toCurrency(String currency);

  /// Label pays de destination
  ///
  /// In fr, this message translates to:
  /// **'Pays de destination'**
  String get destinationCountry;

  /// Texte sélectionner pays
  ///
  /// In fr, this message translates to:
  /// **'Sélectionner un pays'**
  String get selectCountry;

  /// Nombre de méthodes disponibles
  ///
  /// In fr, this message translates to:
  /// **'{count} méthodes disponibles'**
  String availableMethods(int count);

  /// Label nom destinataire
  ///
  /// In fr, this message translates to:
  /// **'Nom du destinataire'**
  String get recipientNameLabel;

  /// Hint nom
  ///
  /// In fr, this message translates to:
  /// **'Prénom & nom'**
  String get nameHint;

  /// Exemple nom
  ///
  /// In fr, this message translates to:
  /// **'Jean Dupont'**
  String get nameExample;

  /// Erreur nom requis
  ///
  /// In fr, this message translates to:
  /// **'Requis'**
  String get nameRequired;

  /// Label numéro téléphone
  ///
  /// In fr, this message translates to:
  /// **'Numéro de téléphone'**
  String get phoneNumberLabel;

  /// Hint numéro
  ///
  /// In fr, this message translates to:
  /// **'Numéro'**
  String get phoneHint;

  /// Erreur numéro requis
  ///
  /// In fr, this message translates to:
  /// **'Numéro requis'**
  String get phoneRequired;

  /// Erreur numéro invalide
  ///
  /// In fr, this message translates to:
  /// **'Numéro de téléphone invalide'**
  String phoneInvalid(int current, int expected);

  /// Label méthode réception
  ///
  /// In fr, this message translates to:
  /// **'Méthode de réception'**
  String get receiveMethodLabel;

  /// Titre sélection pays
  ///
  /// In fr, this message translates to:
  /// **'Sélectionner un pays'**
  String get selectCountryTitle;

  /// Hint recherche pays
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un pays, code ou devise...'**
  String get searchHint;

  /// Zone BCEAO
  ///
  /// In fr, this message translates to:
  /// **'Zone BCEAO (XOF)'**
  String get bceaoZone;

  /// Russie
  ///
  /// In fr, this message translates to:
  /// **'Russie'**
  String get russia;

  /// Zone BEAC
  ///
  /// In fr, this message translates to:
  /// **'Zone BEAC (XAF)'**
  String get beacZone;

  /// Nombre pays disponibles
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun pays disponible} =1{1 pays disponible} other{{count} pays disponibles}}'**
  String availableCountries(int count);

  /// Aucun pays trouvé
  ///
  /// In fr, this message translates to:
  /// **'Aucun pays trouvé'**
  String get noCountryFound;

  /// Essayez autre recherche
  ///
  /// In fr, this message translates to:
  /// **'Essayez une autre recherche'**
  String get tryAnotherSearch;

  /// Nombre méthodes
  ///
  /// In fr, this message translates to:
  /// **'{count} méthodes'**
  String methodsCount(int count);

  /// Titre écran mode de paiement
  ///
  /// In fr, this message translates to:
  /// **'Mode de paiement'**
  String get paymentMethodTitle;

  /// Label montant à payer
  ///
  /// In fr, this message translates to:
  /// **'Montant à payer'**
  String get amountToPayLabel;

  /// Label pays d'envoi
  ///
  /// In fr, this message translates to:
  /// **'Pays d\'envoi'**
  String get sendingCountry;

  /// Texte sélectionner pays d'envoi
  ///
  /// In fr, this message translates to:
  /// **'Sélectionner un pays'**
  String get selectSendingCountry;

  /// Méthodes de paiement disponibles
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0 {0 méthode disponible} one {# méthode disponible} other {# méthodes disponibles}}'**
  String availablePaymentMethods(int count);

  /// Info bannière choix méthode
  ///
  /// In fr, this message translates to:
  /// **'Choisissez votre méthode de paiement préférée'**
  String get choosePaymentMethod;

  /// Titre méthodes de paiement
  ///
  /// In fr, this message translates to:
  /// **'Méthodes de paiement disponibles'**
  String get availablePaymentMethodsTitle;

  /// Section virements bancaires
  ///
  /// In fr, this message translates to:
  /// **'Virements bancaires'**
  String get bankTransfers;

  /// Section paiement par carte
  ///
  /// In fr, this message translates to:
  /// **'Paiement par carte'**
  String get cardPayments;

  /// Section Mobile Money
  ///
  /// In fr, this message translates to:
  /// **'Mobile Money'**
  String get mobileMoney;

  /// Prompt sélection pays d'envoi
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez un pays'**
  String get selectSendingCountryPrompt;

  /// Message sélection pays d'envoi
  ///
  /// In fr, this message translates to:
  /// **'Veuillez choisir un pays d\'envoi pour voir les méthodes de paiement disponibles'**
  String get selectSendingCountryMessage;

  /// Bouton choisir pays d'envoi
  ///
  /// In fr, this message translates to:
  /// **'Choisir un pays'**
  String get chooseSendingCountryButton;

  /// Bouton confirmer paiement
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le paiement'**
  String get confirmPayment;

  /// Erreur sélection mode de paiement
  ///
  /// In fr, this message translates to:
  /// **'Veuillez sélectionner un mode de paiement'**
  String get selectPaymentMethodError;

  /// Limite de paiement
  ///
  /// In fr, this message translates to:
  /// **'Limite: {min}-{max}K {currency}'**
  String paymentLimit(int min, int max, String currency);

  /// No description provided for @statusUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Inconnu'**
  String get statusUnknown;

  /// No description provided for @fees.
  ///
  /// In fr, this message translates to:
  /// **'Frais'**
  String get fees;

  /// No description provided for @processedAt.
  ///
  /// In fr, this message translates to:
  /// **'Traité le'**
  String get processedAt;

  /// No description provided for @unknown.
  ///
  /// In fr, this message translates to:
  /// **'Inconnu'**
  String get unknown;

  /// Message par défaut pour WhatsApp
  ///
  /// In fr, this message translates to:
  /// **'Bonjour, j\'ai besoin d\'aide concernant mon compte RubbiTransfer.'**
  String get whatsappDefaultMessage;

  /// Message d'erreur si WhatsApp n'est pas installé
  ///
  /// In fr, this message translates to:
  /// **'WhatsApp n\'est pas installé sur votre appareil'**
  String get whatsappNotInstalled;

  /// Erreur lors de l'ouverture de WhatsApp
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ouvrir WhatsApp'**
  String get errorOpeningWhatsapp;

  /// Erreur lors de l'ouverture de l'email
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ouvrir l\'application email'**
  String get errorOpeningEmail;

  /// Erreur lors de l'ouverture du téléphone
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ouvrir l\'application téléphone'**
  String get errorOpeningPhone;

  /// Sujet de l'email de support
  ///
  /// In fr, this message translates to:
  /// **'Support RubbiTransfer - Demande d\'aide'**
  String get supportEmailSubject;

  /// Label pour email
  ///
  /// In fr, this message translates to:
  /// **'Email'**
  String get email;

  /// Label pour téléphone
  ///
  /// In fr, this message translates to:
  /// **'Téléphone'**
  String get phone;

  /// No description provided for @accountInformation.
  ///
  /// In fr, this message translates to:
  /// **'Informations du compte'**
  String get accountInformation;

  /// No description provided for @edit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get edit;

  /// No description provided for @saveChanges.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer les modifications'**
  String get saveChanges;

  /// No description provided for @fullName.
  ///
  /// In fr, this message translates to:
  /// **'Nom complet'**
  String get fullName;

  /// No description provided for @fullNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Le nom complet est requis'**
  String get fullNameRequired;

  /// No description provided for @fullNameTooShort.
  ///
  /// In fr, this message translates to:
  /// **'Le nom doit contenir au moins 2 caractères'**
  String get fullNameTooShort;

  /// No description provided for @accountStatistics.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques du compte'**
  String get accountStatistics;

  /// No description provided for @memberSince.
  ///
  /// In fr, this message translates to:
  /// **'Membre depuis'**
  String get memberSince;

  /// No description provided for @verified.
  ///
  /// In fr, this message translates to:
  /// **'Vérifié'**
  String get verified;

  /// No description provided for @pending.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get pending;

  /// No description provided for @profileUpdatedSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Profil mis à jour avec succès'**
  String get profileUpdatedSuccess;

  /// No description provided for @changePassword.
  ///
  /// In fr, this message translates to:
  /// **'Changer le mot de passe'**
  String get changePassword;

  /// No description provided for @currentPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe actuel'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau mot de passe'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le mot de passe'**
  String get confirmPassword;

  /// No description provided for @password.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get password;

  /// No description provided for @updatePassword.
  ///
  /// In fr, this message translates to:
  /// **'Mettre à jour le mot de passe'**
  String get updatePassword;

  /// No description provided for @passwordChangedSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe changé avec succès'**
  String get passwordChangedSuccess;

  /// No description provided for @securityOptions.
  ///
  /// In fr, this message translates to:
  /// **'Options de sécurité'**
  String get securityOptions;

  /// No description provided for @biometricAuth.
  ///
  /// In fr, this message translates to:
  /// **'Authentification biométrique'**
  String get biometricAuth;

  /// No description provided for @biometricAuthDescription.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser l\'empreinte digitale ou Face ID'**
  String get biometricAuthDescription;

  /// No description provided for @activeSessions.
  ///
  /// In fr, this message translates to:
  /// **'Sessions actives'**
  String get activeSessions;

  /// No description provided for @manageDevices.
  ///
  /// In fr, this message translates to:
  /// **'Gérer vos appareils connectés'**
  String get manageDevices;

  /// No description provided for @securityTips.
  ///
  /// In fr, this message translates to:
  /// **'Conseils de sécurité'**
  String get securityTips;

  /// No description provided for @securityTip1.
  ///
  /// In fr, this message translates to:
  /// **'Utilisez un mot de passe fort avec au moins 8 caractères'**
  String get securityTip1;

  /// No description provided for @securityTip2.
  ///
  /// In fr, this message translates to:
  /// **'Ne partagez jamais votre mot de passe avec qui que ce soit'**
  String get securityTip2;

  /// No description provided for @securityTip3.
  ///
  /// In fr, this message translates to:
  /// **'Changez votre mot de passe régulièrement'**
  String get securityTip3;

  /// No description provided for @needHelp.
  ///
  /// In fr, this message translates to:
  /// **'Besoin d\'aide ?'**
  String get needHelp;

  /// No description provided for @weAreHereToHelp.
  ///
  /// In fr, this message translates to:
  /// **'Nous sommes là pour vous aider'**
  String get weAreHereToHelp;

  /// No description provided for @contactSupport.
  ///
  /// In fr, this message translates to:
  /// **'Contactez notre support pour une assistance personnalisée'**
  String get contactSupport;

  /// No description provided for @instantResponse.
  ///
  /// In fr, this message translates to:
  /// **'Réponse instantanée'**
  String get instantResponse;

  /// No description provided for @frequentlyAskedQuestions.
  ///
  /// In fr, this message translates to:
  /// **'Questions fréquentes'**
  String get frequentlyAskedQuestions;

  /// No description provided for @guides.
  ///
  /// In fr, this message translates to:
  /// **'Guides'**
  String get guides;

  /// No description provided for @howToSendMoney.
  ///
  /// In fr, this message translates to:
  /// **'Comment envoyer de l\'argent'**
  String get howToSendMoney;

  /// No description provided for @howToSendMoneyDescription.
  ///
  /// In fr, this message translates to:
  /// **'Guide étape par étape'**
  String get howToSendMoneyDescription;

  /// No description provided for @accountVerification.
  ///
  /// In fr, this message translates to:
  /// **'Vérification du compte'**
  String get accountVerification;

  /// No description provided for @accountVerificationDescription.
  ///
  /// In fr, this message translates to:
  /// **'Comment vérifier votre identité'**
  String get accountVerificationDescription;

  /// No description provided for @paymentMethodsGuide.
  ///
  /// In fr, this message translates to:
  /// **'Méthodes de paiement'**
  String get paymentMethodsGuide;

  /// No description provided for @paymentMethodsGuideDescription.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter et gérer vos moyens de paiement'**
  String get paymentMethodsGuideDescription;

  /// No description provided for @termsAndConditions.
  ///
  /// In fr, this message translates to:
  /// **'Conditions d\'utilisation'**
  String get termsAndConditions;

  /// No description provided for @readOurTerms.
  ///
  /// In fr, this message translates to:
  /// **'Lisez nos conditions'**
  String get readOurTerms;

  /// No description provided for @privacyPolicy.
  ///
  /// In fr, this message translates to:
  /// **'Politique de confidentialité'**
  String get privacyPolicy;

  /// No description provided for @howWeProtectYourData.
  ///
  /// In fr, this message translates to:
  /// **'Comment nous protégeons vos données'**
  String get howWeProtectYourData;

  /// No description provided for @website.
  ///
  /// In fr, this message translates to:
  /// **'Site web'**
  String get website;

  /// No description provided for @faqQuestion1.
  ///
  /// In fr, this message translates to:
  /// **'Comment créer un compte ?'**
  String get faqQuestion1;

  /// No description provided for @faqAnswer1.
  ///
  /// In fr, this message translates to:
  /// **'Pour créer un compte, cliquez sur \'S\'inscrire\' sur la page d\'accueil, entrez vos informations personnelles, votre email et créez un mot de passe sécurisé. Vous recevrez un email de confirmation.'**
  String get faqAnswer1;

  /// No description provided for @faqQuestion2.
  ///
  /// In fr, this message translates to:
  /// **'Combien de temps prend un transfert ?'**
  String get faqQuestion2;

  /// No description provided for @faqAnswer2.
  ///
  /// In fr, this message translates to:
  /// **'Les transferts sont généralement effectués en quelques minutes. Dans certains cas, cela peut prendre jusqu\'à 24 heures selon la destination et la méthode de paiement.'**
  String get faqAnswer2;

  /// No description provided for @faqQuestion3.
  ///
  /// In fr, this message translates to:
  /// **'Quels sont les frais de transfert ?'**
  String get faqQuestion3;

  /// No description provided for @faqAnswer3.
  ///
  /// In fr, this message translates to:
  /// **'Les frais varient selon le montant envoyé, la destination et la méthode de paiement. Vous pouvez voir les frais exacts avant de confirmer votre transfert.'**
  String get faqAnswer3;

  /// No description provided for @faqQuestion4.
  ///
  /// In fr, this message translates to:
  /// **'Comment suivre mon transfert ?'**
  String get faqQuestion4;

  /// No description provided for @faqAnswer4.
  ///
  /// In fr, this message translates to:
  /// **'Allez dans \'Mes transferts\', sélectionnez le transfert que vous souhaitez suivre. Vous verrez le statut en temps réel et un historique détaillé.'**
  String get faqAnswer4;

  /// No description provided for @faqQuestion5.
  ///
  /// In fr, this message translates to:
  /// **'Que faire si mon transfert échoue ?'**
  String get faqQuestion5;

  /// No description provided for @faqAnswer5.
  ///
  /// In fr, this message translates to:
  /// **'Si votre transfert échoue, l\'argent sera automatiquement remboursé sur votre compte dans les 24-48 heures. Contactez notre support si vous avez des questions.'**
  String get faqAnswer5;

  /// No description provided for @createAccount.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get createAccount;

  /// No description provided for @joinRubiTransfer.
  ///
  /// In fr, this message translates to:
  /// **'Rejoignez RubiTransfer pour envoyer de l\'argent rapidement et en toute sécurité'**
  String get joinRubiTransfer;

  /// No description provided for @veryWeak.
  ///
  /// In fr, this message translates to:
  /// **'Très faible'**
  String get veryWeak;

  /// No description provided for @weak.
  ///
  /// In fr, this message translates to:
  /// **'Faible'**
  String get weak;

  /// No description provided for @medium.
  ///
  /// In fr, this message translates to:
  /// **'Moyen'**
  String get medium;

  /// No description provided for @good.
  ///
  /// In fr, this message translates to:
  /// **'Bon'**
  String get good;

  /// No description provided for @strong.
  ///
  /// In fr, this message translates to:
  /// **'Fort'**
  String get strong;

  /// No description provided for @acceptTerms.
  ///
  /// In fr, this message translates to:
  /// **'J\'accepte les conditions générales'**
  String get acceptTerms;

  /// No description provided for @iAcceptThe.
  ///
  /// In fr, this message translates to:
  /// **'J\'accepte les'**
  String get iAcceptThe;

  /// No description provided for @termsOfUse.
  ///
  /// In fr, this message translates to:
  /// **'conditions d\'utilisation'**
  String get termsOfUse;

  /// No description provided for @andThe.
  ///
  /// In fr, this message translates to:
  /// **'et la'**
  String get andThe;

  /// No description provided for @createMyAccount.
  ///
  /// In fr, this message translates to:
  /// **'Créer mon compte'**
  String get createMyAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez déjà un compte ?'**
  String get alreadyHaveAccount;

  /// No description provided for @registrationSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Inscription réussie !'**
  String get registrationSuccess;

  /// No description provided for @registrationSuccessMessage.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte a été créé avec succès. Vous pouvez maintenant vous connecter.'**
  String get registrationSuccessMessage;

  /// No description provided for @phoneScreenTitleLogin.
  ///
  /// In fr, this message translates to:
  /// **'Connexion'**
  String get phoneScreenTitleLogin;

  /// No description provided for @phoneScreenTitleVerify.
  ///
  /// In fr, this message translates to:
  /// **'Vérification'**
  String get phoneScreenTitleVerify;

  /// No description provided for @phoneScreenSubtitlePhone.
  ///
  /// In fr, this message translates to:
  /// **'Entrez votre numéro de téléphone'**
  String get phoneScreenSubtitlePhone;

  /// No description provided for @phoneScreenSubtitleOtp.
  ///
  /// In fr, this message translates to:
  /// **'Entrez le code reçu par SMS au {dialCode} {phone}'**
  String phoneScreenSubtitleOtp(Object dialCode, Object phone);

  /// No description provided for @phoneScreenDetectingCountry.
  ///
  /// In fr, this message translates to:
  /// **'Détection de votre pays en cours...'**
  String get phoneScreenDetectingCountry;

  /// No description provided for @phoneScreenCountryDetected.
  ///
  /// In fr, this message translates to:
  /// **'Pays détecté: {countryName}'**
  String phoneScreenCountryDetected(Object countryName);

  /// No description provided for @phoneScreenFormatHint.
  ///
  /// In fr, this message translates to:
  /// **'Format: {pattern} ({length} chiffres)'**
  String phoneScreenFormatHint(Object length, Object pattern);

  /// No description provided for @phoneScreenValidPrefixes.
  ///
  /// In fr, this message translates to:
  /// **'Préfixes valides: {prefixes}'**
  String phoneScreenValidPrefixes(Object prefixes);

  /// No description provided for @phoneScreenResendIn.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer le code dans {seconds}s'**
  String phoneScreenResendIn(Object seconds);

  /// No description provided for @phoneScreenResendCode.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer le code'**
  String get phoneScreenResendCode;

  /// No description provided for @phoneScreenContinueButton.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get phoneScreenContinueButton;

  /// No description provided for @phoneScreenVerifyButton.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier'**
  String get phoneScreenVerifyButton;

  /// No description provided for @phoneScreenDevCode.
  ///
  /// In fr, this message translates to:
  /// **'DEV CODE: {code}'**
  String phoneScreenDevCode(Object code);

  /// No description provided for @bottomNavHome.
  ///
  /// In fr, this message translates to:
  /// **'Home'**
  String get bottomNavHome;

  /// No description provided for @bottomNavHistory.
  ///
  /// In fr, this message translates to:
  /// **'History'**
  String get bottomNavHistory;

  /// No description provided for @bottomNavSend.
  ///
  /// In fr, this message translates to:
  /// **'Send'**
  String get bottomNavSend;

  /// No description provided for @bottomNavProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profile'**
  String get bottomNavProfile;

  /// No description provided for @splashAppName.
  ///
  /// In fr, this message translates to:
  /// **'RubiPAY'**
  String get splashAppName;

  /// No description provided for @splashTagline.
  ///
  /// In fr, this message translates to:
  /// **'De la Russie vers l\'Afrique'**
  String get splashTagline;

  /// No description provided for @splashLoading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement...'**
  String get splashLoading;

  /// No description provided for @splashVersion.
  ///
  /// In fr, this message translates to:
  /// **'Version {version}'**
  String splashVersion(Object version);

  /// No description provided for @estimatedTime.
  ///
  /// In fr, this message translates to:
  /// **'Temps estimé'**
  String get estimatedTime;

  /// No description provided for @legal.
  ///
  /// In fr, this message translates to:
  /// **'Légal'**
  String get legal;

  /// No description provided for @termsOfService.
  ///
  /// In fr, this message translates to:
  /// **'Conditions d\'utilisation'**
  String get termsOfService;

  /// No description provided for @contact.
  ///
  /// In fr, this message translates to:
  /// **'Contact'**
  String get contact;

  /// No description provided for @allRightsReserved.
  ///
  /// In fr, this message translates to:
  /// **'Tous droits réservés'**
  String get allRightsReserved;

  /// No description provided for @manageAccountInfo.
  ///
  /// In fr, this message translates to:
  /// **'Gérez vos informations de compte'**
  String get manageAccountInfo;

  /// No description provided for @save.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get save;

  /// No description provided for @faq.
  ///
  /// In fr, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @frequentQuestions.
  ///
  /// In fr, this message translates to:
  /// **'Questions fréquentes'**
  String get frequentQuestions;

  /// No description provided for @findAnswersQuickly.
  ///
  /// In fr, this message translates to:
  /// **'Trouvez rapidement des réponses à vos questions'**
  String get findAnswersQuickly;

  /// No description provided for @faqCreateAccount.
  ///
  /// In fr, this message translates to:
  /// **'Comment créer un compte ?'**
  String get faqCreateAccount;

  /// No description provided for @faqSendMoney.
  ///
  /// In fr, this message translates to:
  /// **'Comment envoyer de l\'argent ?'**
  String get faqSendMoney;

  /// No description provided for @faqFees.
  ///
  /// In fr, this message translates to:
  /// **'Quels sont les frais appliqués ?'**
  String get faqFees;

  /// No description provided for @faqTransferTime.
  ///
  /// In fr, this message translates to:
  /// **'Combien de temps prend un transfert ?'**
  String get faqTransferTime;

  /// No description provided for @faqWithdraw.
  ///
  /// In fr, this message translates to:
  /// **'Comment retirer l\'argent reçu ?'**
  String get faqWithdraw;

  /// No description provided for @faqSecurity.
  ///
  /// In fr, this message translates to:
  /// **'Mon compte est-il sécurisé ?'**
  String get faqSecurity;

  /// No description provided for @faqSupport.
  ///
  /// In fr, this message translates to:
  /// **'Comment contacter le support ?'**
  String get faqSupport;

  /// No description provided for @faqVerificationDocs.
  ///
  /// In fr, this message translates to:
  /// **'Quelles pièces pour vérifier mon compte ?'**
  String get faqVerificationDocs;

  /// No description provided for @needMoreHelp.
  ///
  /// In fr, this message translates to:
  /// **'Besoin d\'aide supplémentaire ?'**
  String get needMoreHelp;

  /// No description provided for @quoteValidUntil.
  ///
  /// In fr, this message translates to:
  /// **'Devis valable jusqu\'à {time}'**
  String quoteValidUntil(Object time);

  /// No description provided for @sendFromCountry.
  ///
  /// In fr, this message translates to:
  /// **'Pays d\'envoi'**
  String get sendFromCountry;

  /// No description provided for @sendToCountry.
  ///
  /// In fr, this message translates to:
  /// **'Pays de destination'**
  String get sendToCountry;

  /// No description provided for @allCountries.
  ///
  /// In fr, this message translates to:
  /// **'Tous les pays'**
  String get allCountries;

  /// No description provided for @loadingCountries.
  ///
  /// In fr, this message translates to:
  /// **'Chargement des pays...'**
  String get loadingCountries;

  /// No description provided for @error.
  ///
  /// In fr, this message translates to:
  /// **'Erreur'**
  String get error;

  /// No description provided for @retry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get retry;

  /// No description provided for @amountToPay.
  ///
  /// In fr, this message translates to:
  /// **'Montant à payer'**
  String get amountToPay;

  /// No description provided for @paymentMethod.
  ///
  /// In fr, this message translates to:
  /// **'Méthode de paiement'**
  String get paymentMethod;

  /// No description provided for @noPaymentMethodAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Aucune méthode disponible'**
  String get noPaymentMethodAvailable;

  /// No description provided for @loadingPaymentMethods.
  ///
  /// In fr, this message translates to:
  /// **'Chargement des méthodes...'**
  String get loadingPaymentMethods;

  /// No description provided for @pleaseSelectPaymentMethod.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez sélectionner un mode de paiement'**
  String get pleaseSelectPaymentMethod;

  /// No description provided for @paymentAccountUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Compte de paiement non disponible'**
  String get paymentAccountUnavailable;

  /// No description provided for @confirmTransfer.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le transfert'**
  String get confirmTransfer;

  /// No description provided for @totalAmountToPay.
  ///
  /// In fr, this message translates to:
  /// **'Montant total à payer'**
  String get totalAmountToPay;

  /// No description provided for @accountToCredit.
  ///
  /// In fr, this message translates to:
  /// **'Compte à créditer'**
  String get accountToCredit;

  /// No description provided for @transferDetails.
  ///
  /// In fr, this message translates to:
  /// **'Détails du transfert'**
  String get transferDetails;

  /// No description provided for @amountSent.
  ///
  /// In fr, this message translates to:
  /// **'Montant envoyé'**
  String get amountSent;

  /// No description provided for @amountReceived.
  ///
  /// In fr, this message translates to:
  /// **'Montant reçu'**
  String get amountReceived;

  /// No description provided for @total.
  ///
  /// In fr, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @payment.
  ///
  /// In fr, this message translates to:
  /// **'Paiement'**
  String get payment;

  /// No description provided for @reception.
  ///
  /// In fr, this message translates to:
  /// **'Réception'**
  String get reception;

  /// No description provided for @accountNumber.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de compte'**
  String get accountNumber;

  /// No description provided for @accountHolder.
  ///
  /// In fr, this message translates to:
  /// **'Titulaire'**
  String get accountHolder;

  /// No description provided for @bankOrService.
  ///
  /// In fr, this message translates to:
  /// **'Banque / Service'**
  String get bankOrService;

  /// No description provided for @iHaveMadePayment.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai effectué le paiement'**
  String get iHaveMadePayment;

  /// No description provided for @confirmAfterTransfer.
  ///
  /// In fr, this message translates to:
  /// **'Confirmez après avoir effectué le virement'**
  String get confirmAfterTransfer;

  /// No description provided for @important.
  ///
  /// In fr, this message translates to:
  /// **'Important'**
  String get important;

  /// No description provided for @makePaymentToAccount.
  ///
  /// In fr, this message translates to:
  /// **'Effectuez le paiement sur le compte indiqué ci-dessus.'**
  String get makePaymentToAccount;

  /// No description provided for @timeRemaining.
  ///
  /// In fr, this message translates to:
  /// **'Temps restant'**
  String get timeRemaining;

  /// No description provided for @transferExpired.
  ///
  /// In fr, this message translates to:
  /// **'Transfert expiré'**
  String get transferExpired;

  /// No description provided for @transferExpiredMessage.
  ///
  /// In fr, this message translates to:
  /// **'Le délai de 15 minutes pour effectuer le paiement est écoulé.'**
  String get transferExpiredMessage;

  /// No description provided for @transferAutoCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Ce transfert a été annulé automatiquement.'**
  String get transferAutoCancelled;

  /// No description provided for @retryTransfer.
  ///
  /// In fr, this message translates to:
  /// **'Refaire un transfert'**
  String get retryTransfer;

  /// No description provided for @quitConfirmation.
  ///
  /// In fr, this message translates to:
  /// **'Quitter la confirmation ?'**
  String get quitConfirmation;

  /// No description provided for @transferSavedPending.
  ///
  /// In fr, this message translates to:
  /// **'Votre transfert est sauvegardé en attente de paiement.'**
  String get transferSavedPending;

  /// No description provided for @stillHaveTime.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez encore {time} pour effectuer le paiement.'**
  String stillHaveTime(Object time);

  /// No description provided for @transferId.
  ///
  /// In fr, this message translates to:
  /// **'ID'**
  String get transferId;

  /// No description provided for @stay.
  ///
  /// In fr, this message translates to:
  /// **'Rester'**
  String get stay;

  /// No description provided for @leave.
  ///
  /// In fr, this message translates to:
  /// **'Quitter'**
  String get leave;

  /// No description provided for @pleaseAcceptTerms.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez accepter les conditions'**
  String get pleaseAcceptTerms;

  /// No description provided for @pleaseConfirmPayment.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez confirmer que vous avez effectué le paiement'**
  String get pleaseConfirmPayment;

  /// No description provided for @copied.
  ///
  /// In fr, this message translates to:
  /// **'{value} copié'**
  String copied(Object value);

  /// No description provided for @transferSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Transfert effectué !'**
  String get transferSuccess;

  /// No description provided for @moneyOnTheWay.
  ///
  /// In fr, this message translates to:
  /// **'Votre argent est en route'**
  String get moneyOnTheWay;

  /// No description provided for @details.
  ///
  /// In fr, this message translates to:
  /// **'Détails'**
  String get details;

  /// No description provided for @success.
  ///
  /// In fr, this message translates to:
  /// **'Succès'**
  String get success;

  /// No description provided for @idCopied.
  ///
  /// In fr, this message translates to:
  /// **'ID copié'**
  String get idCopied;

  /// No description provided for @sent.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé'**
  String get sent;

  /// No description provided for @backToHome.
  ///
  /// In fr, this message translates to:
  /// **'Retour à l\'accueil'**
  String get backToHome;

  /// No description provided for @statusAwaitingPayment.
  ///
  /// In fr, this message translates to:
  /// **'En attente de paiement'**
  String get statusAwaitingPayment;

  /// No description provided for @statusProcessing.
  ///
  /// In fr, this message translates to:
  /// **'En cours de traitement'**
  String get statusProcessing;

  /// No description provided for @country_CI.
  ///
  /// In fr, this message translates to:
  /// **'Côte d\'Ivoire'**
  String get country_CI;

  /// No description provided for @country_SN.
  ///
  /// In fr, this message translates to:
  /// **'Sénégal'**
  String get country_SN;

  /// No description provided for @country_CM.
  ///
  /// In fr, this message translates to:
  /// **'Cameroun'**
  String get country_CM;

  /// No description provided for @country_ML.
  ///
  /// In fr, this message translates to:
  /// **'Mali'**
  String get country_ML;

  /// No description provided for @country_BF.
  ///
  /// In fr, this message translates to:
  /// **'Burkina Faso'**
  String get country_BF;

  /// No description provided for @country_NE.
  ///
  /// In fr, this message translates to:
  /// **'Niger'**
  String get country_NE;

  /// No description provided for @country_TG.
  ///
  /// In fr, this message translates to:
  /// **'Togo'**
  String get country_TG;

  /// No description provided for @country_BJ.
  ///
  /// In fr, this message translates to:
  /// **'Bénin'**
  String get country_BJ;

  /// No description provided for @country_GN.
  ///
  /// In fr, this message translates to:
  /// **'Guinée'**
  String get country_GN;

  /// No description provided for @country_GA.
  ///
  /// In fr, this message translates to:
  /// **'Gabon'**
  String get country_GA;

  /// No description provided for @country_CG.
  ///
  /// In fr, this message translates to:
  /// **'Congo-Brazzaville'**
  String get country_CG;

  /// No description provided for @country_TD.
  ///
  /// In fr, this message translates to:
  /// **'Tchad'**
  String get country_TD;

  /// No description provided for @country_CF.
  ///
  /// In fr, this message translates to:
  /// **'République Centrafricaine'**
  String get country_CF;

  /// No description provided for @country_GQ.
  ///
  /// In fr, this message translates to:
  /// **'Guinée équatoriale'**
  String get country_GQ;

  /// No description provided for @country_GW.
  ///
  /// In fr, this message translates to:
  /// **'Guinée-Bissau'**
  String get country_GW;

  /// No description provided for @country_RU.
  ///
  /// In fr, this message translates to:
  /// **'Russie'**
  String get country_RU;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
