// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'RubiTransfer';

  @override
  String get hello => 'Bonjour,';

  @override
  String get profile => 'Profil';

  @override
  String get editProfile => 'Modifier le profil';

  @override
  String get exchangeRates => 'Taux de change';

  @override
  String get rates => 'Taux';

  @override
  String get transfer => 'Transférer';

  @override
  String get updated => 'Mis à jour';

  @override
  String get recentTransactions => 'Transactions récentes';

  @override
  String get seeAll => 'Voir tout';

  @override
  String get account => 'COMPTE';

  @override
  String get personalInformation => 'Informations personnelles';

  @override
  String get manageYourData => 'Gérer vos données';

  @override
  String get security => 'Sécurité';

  @override
  String get passwordAndSecurity => 'Mot de passe et sécurité';

  @override
  String get paymentMethods => 'Moyens de paiement';

  @override
  String get cardsAndAccounts => 'Cartes et comptes';

  @override
  String get preferences => 'PRÉFÉRENCES';

  @override
  String get notifications => 'Notifications';

  @override
  String get customizeAlerts => 'Personnaliser les alertes';

  @override
  String get appearance => 'Apparence';

  @override
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get automatic => 'Automatique';

  @override
  String get chooseTheme => 'Choisir un thème';

  @override
  String get themeChangesAppliedImmediately =>
      'Les changements de thème s\'appliquent immédiatement.';

  @override
  String get lightThemeDescription =>
      'Thème lumineux pour une utilisation de jour';

  @override
  String get darkThemeDescription =>
      'Thème sombre pour réduire la fatigue oculaire';

  @override
  String get automaticThemeDescription =>
      'Suit les réglages de votre appareil et change selon l\'heure de la journée';

  @override
  String get language => 'Langue';

  @override
  String get currency => 'Devise';

  @override
  String get support => 'SUPPORT';

  @override
  String get helpCenter => 'Centre d\'aide';

  @override
  String get faqAndSupport => 'FAQ et assistance';

  @override
  String get supportMenu => 'Support';

  @override
  String get contactUs => 'Contactez-nous';

  @override
  String get about => 'À propos';

  @override
  String get version => 'Version 1.0.0';

  @override
  String get logout => 'Se déconnecter';

  @override
  String get logoutTitle => 'Déconnexion';

  @override
  String get logoutConfirmation => 'Voulez-vous vraiment vous déconnecter ?';

  @override
  String get cancel => 'Annuler';

  @override
  String get disconnect => 'Déconnecter';

  @override
  String get logoutSuccess => 'Déconnexion réussie';

  @override
  String comingSoon(String feature) {
    return '$feature • Bientôt disponible';
  }

  @override
  String get chooseLanguage => 'Choisissez votre langue';

  @override
  String get languageAppliedImmediately =>
      'La langue sera appliquée immédiatement à toute l\'application';

  @override
  String get french => 'Français';

  @override
  String get russian => 'Русский';

  @override
  String get english => 'English';

  @override
  String get frenchSubtitle => 'French';

  @override
  String get russianSubtitle => 'Russian';

  @override
  String get englishSubtitle => 'Anglais';

  @override
  String get transactionDetails => 'Détails de la transaction';

  @override
  String get statusCompleted => 'Terminé';

  @override
  String get statusPending => 'En cours';

  @override
  String get statusFailed => 'Échoué';

  @override
  String get statusCancelled => 'Annulé';

  @override
  String get youSent => 'Vous avez envoyé';

  @override
  String get received => 'A reçu';

  @override
  String get information => 'Informations';

  @override
  String get transactionId => 'ID de transaction';

  @override
  String get recipient => 'Bénéficiaire';

  @override
  String get country => 'Pays';

  @override
  String get status => 'Statut';

  @override
  String get sendingMethod => 'Méthode d\'envoi';

  @override
  String get receivingMethod => 'Méthode de réception';

  @override
  String get receipt => 'Reçu';

  @override
  String get share => 'Partager';

  @override
  String get receiptDownloaded => 'Reçu téléchargé';

  @override
  String get shared => 'Partagé';

  @override
  String get viewDetails => 'Voir détails';

  @override
  String get transactionHistory => 'Historique';

  @override
  String get allTransactions => 'Tous';

  @override
  String get completedTransactions => 'Terminés';

  @override
  String get pendingTransactions => 'En cours';

  @override
  String get failedTransactions => 'Échoués';

  @override
  String get noTransactions => 'Aucune transaction';

  @override
  String get noTransactionsYet => 'Vos transactions apparaîtront ici';

  @override
  String noFilteredTransactions(String filter) {
    return 'Aucune transaction $filter';
  }

  @override
  String get fromLabel => 'De';

  @override
  String get toLabel => 'Vers';

  @override
  String get sendMoneyTitle => 'Envoyer de l\'argent';

  @override
  String get youSend => 'Vous envoyez';

  @override
  String get recipientReceives => 'Le destinataire reçoit';

  @override
  String get enterAmount => 'Entrez le montant';

  @override
  String get minimumAmount => 'Minimum 1 000 RUB';

  @override
  String get maximumAmount => 'Maximum 600 000 RUB';

  @override
  String get amountToSend => 'Montant à envoyer';

  @override
  String get transferFees => 'Frais de transfert';

  @override
  String get totalToPay => 'Total à payer';

  @override
  String get continueButton => 'Continuer';

  @override
  String get exchangeRateGuaranteed =>
      'Le taux de change est garanti pendant 15 minutes';

  @override
  String get recipientDetailsTitle => 'Informations du destinataire';

  @override
  String get selectCountryError => 'Veuillez sélectionner un pays';

  @override
  String get selectMethodError => 'Veuillez sélectionner une méthode';

  @override
  String get continueToPayment => 'Continuer vers le paiement';

  @override
  String get amountToSendLabel => 'Montant à envoyer';

  @override
  String toCurrency(String currency) {
    return 'vers $currency';
  }

  @override
  String get destinationCountry => 'Pays de destination';

  @override
  String get selectCountry => 'Sélectionner un pays';

  @override
  String availableMethods(int count) {
    return '$count méthodes disponibles';
  }

  @override
  String get recipientNameLabel => 'Nom du destinataire';

  @override
  String get nameHint => 'Prénom & nom';

  @override
  String get nameExample => 'Jean Dupont';

  @override
  String get nameRequired => 'Requis';

  @override
  String get phoneNumberLabel => 'Numéro de téléphone';

  @override
  String get phoneHint => 'Numéro';

  @override
  String get phoneRequired => 'Numéro requis';

  @override
  String phoneInvalid(int current, int expected) {
    return 'Numéro invalide ($current/$expected)';
  }

  @override
  String get receiveMethodLabel => 'Méthode de réception';

  @override
  String get selectCountryTitle => 'Sélectionner le pays';

  @override
  String get searchHint => 'Rechercher un pays...';

  @override
  String get bceaoZone => 'Zone BCEAO (XOF)';

  @override
  String get russia => 'Russie (RUB)';

  @override
  String get beacZone => 'Zone BEAC (XAF)';

  @override
  String availableCountries(int count) {
    return '$count pays disponibles';
  }

  @override
  String get noCountryFound => 'Aucun pays trouvé';

  @override
  String get tryAnotherSearch => 'Essayez une autre recherche';

  @override
  String methodsCount(int count) {
    return '$count méthodes';
  }

  @override
  String get paymentMethodTitle => 'Mode de paiement';

  @override
  String get amountToPayLabel => 'Montant à payer';

  @override
  String get sendingCountry => 'Pays d\'envoi';

  @override
  String get selectSendingCountry => 'Sélectionner un pays';

  @override
  String availablePaymentMethods(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# méthodes disponibles',
      one: '# méthode disponible',
      zero: '0 méthode disponible',
    );
    return '$_temp0';
  }

  @override
  String get choosePaymentMethod =>
      'Choisissez votre méthode de paiement préférée';

  @override
  String get availablePaymentMethodsTitle => 'Méthodes de paiement disponibles';

  @override
  String get bankTransfers => 'Virements bancaires';

  @override
  String get cardPayments => 'Paiement par carte';

  @override
  String get mobileMoney => 'Mobile Money';

  @override
  String get selectSendingCountryPrompt => 'Sélectionnez un pays';

  @override
  String get selectSendingCountryMessage =>
      'Veuillez choisir un pays d\'envoi pour voir les méthodes de paiement disponibles';

  @override
  String get chooseSendingCountryButton => 'Choisir un pays';

  @override
  String get confirmPayment => 'Confirmer le paiement';

  @override
  String get selectPaymentMethodError =>
      'Veuillez sélectionner un mode de paiement';

  @override
  String paymentLimit(int min, int max, String currency) {
    return 'Limite: $min-${max}K $currency';
  }
}
