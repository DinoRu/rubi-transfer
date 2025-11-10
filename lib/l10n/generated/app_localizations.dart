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

  /// Menu informations personnelles
  ///
  /// In fr, this message translates to:
  /// **'Informations personnelles'**
  String get personalInformation;

  /// Sous-titre informations personnelles
  ///
  /// In fr, this message translates to:
  /// **'Gérer vos données'**
  String get manageYourData;

  /// Menu sécurité
  ///
  /// In fr, this message translates to:
  /// **'Sécurité'**
  String get security;

  /// Sous-titre sécurité
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe et sécurité'**
  String get passwordAndSecurity;

  /// Menu moyens de paiement
  ///
  /// In fr, this message translates to:
  /// **'Moyens de paiement'**
  String get paymentMethods;

  /// Sous-titre moyens de paiement
  ///
  /// In fr, this message translates to:
  /// **'Cartes et comptes'**
  String get cardsAndAccounts;

  /// Section préférences
  ///
  /// In fr, this message translates to:
  /// **'PRÉFÉRENCES'**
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
  /// **'SUPPORT'**
  String get support;

  /// Menu centre d'aide
  ///
  /// In fr, this message translates to:
  /// **'Centre d\'aide'**
  String get helpCenter;

  /// Sous-titre centre d'aide
  ///
  /// In fr, this message translates to:
  /// **'FAQ et assistance'**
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

  /// Message fonctionnalité à venir
  ///
  /// In fr, this message translates to:
  /// **'{feature} • Bientôt disponible'**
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
  /// **'A reçu'**
  String get received;

  /// Section informations
  ///
  /// In fr, this message translates to:
  /// **'Informations'**
  String get information;

  /// Identifiant de transaction
  ///
  /// In fr, this message translates to:
  /// **'ID de transaction'**
  String get transactionId;

  /// Destinataire du transfert
  ///
  /// In fr, this message translates to:
  /// **'Bénéficiaire'**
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
  /// **'Reçu téléchargé'**
  String get receiptDownloaded;

  /// Message partagé avec succès
  ///
  /// In fr, this message translates to:
  /// **'Partagé'**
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
  /// **'Le taux de change est garanti pendant 15 minutes'**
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
  /// **'Numéro invalide ({current}/{expected})'**
  String phoneInvalid(int current, int expected);

  /// Label méthode réception
  ///
  /// In fr, this message translates to:
  /// **'Méthode de réception'**
  String get receiveMethodLabel;

  /// Titre sélection pays
  ///
  /// In fr, this message translates to:
  /// **'Sélectionner le pays'**
  String get selectCountryTitle;

  /// Hint recherche pays
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un pays...'**
  String get searchHint;

  /// Zone BCEAO
  ///
  /// In fr, this message translates to:
  /// **'Zone BCEAO (XOF)'**
  String get bceaoZone;

  /// Russie
  ///
  /// In fr, this message translates to:
  /// **'Russie (RUB)'**
  String get russia;

  /// Zone BEAC
  ///
  /// In fr, this message translates to:
  /// **'Zone BEAC (XAF)'**
  String get beacZone;

  /// Nombre pays disponibles
  ///
  /// In fr, this message translates to:
  /// **'{count} pays disponibles'**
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
