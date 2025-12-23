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
  String get manageYourData => 'Gérer vos données personnelles';

  @override
  String get security => 'Sécurité';

  @override
  String get passwordAndSecurity => 'Mot de passe et sécurité';

  @override
  String get paymentMethods => 'Mode de paiement';

  @override
  String get cardsAndAccounts => 'Cartes et comptes';

  @override
  String get preferences => 'Préférences';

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
  String get support => 'Support';

  @override
  String get helpCenter => 'Centre d\'aide';

  @override
  String get faqAndSupport => 'FAQ et support';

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
    return '$feature - Bientôt disponible';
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
  String get received => 'Reçu';

  @override
  String get information => 'Informations';

  @override
  String get transactionId => 'ID';

  @override
  String get recipient => 'Destinataire';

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
  String get receiptDownloaded => 'Reçu téléchargé !';

  @override
  String get shared => 'Transaction partagée !';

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
  String get exchangeRateGuaranteed => 'Taux de change garanti';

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
    return 'Numéro de téléphone invalide';
  }

  @override
  String get receiveMethodLabel => 'Méthode de réception';

  @override
  String get selectCountryTitle => 'Sélectionner un pays';

  @override
  String get searchHint => 'Rechercher un pays, code ou devise...';

  @override
  String get bceaoZone => 'Zone BCEAO (XOF)';

  @override
  String get russia => 'Russie';

  @override
  String get beacZone => 'Zone BEAC (XAF)';

  @override
  String availableCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pays disponibles',
      one: '1 pays disponible',
      zero: 'Aucun pays disponible',
    );
    return '$_temp0';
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

  @override
  String get statusUnknown => 'Inconnu';

  @override
  String get fees => 'Frais';

  @override
  String get processedAt => 'Traité le';

  @override
  String get unknown => 'Inconnu';

  @override
  String get whatsappDefaultMessage =>
      'Bonjour, j\'ai besoin d\'aide concernant mon compte RubbiTransfer.';

  @override
  String get whatsappNotInstalled =>
      'WhatsApp n\'est pas installé sur votre appareil';

  @override
  String get errorOpeningWhatsapp => 'Impossible d\'ouvrir WhatsApp';

  @override
  String get errorOpeningEmail => 'Impossible d\'ouvrir l\'application email';

  @override
  String get errorOpeningPhone =>
      'Impossible d\'ouvrir l\'application téléphone';

  @override
  String get supportEmailSubject => 'Support RubbiTransfer - Demande d\'aide';

  @override
  String get email => 'Email';

  @override
  String get phone => 'Téléphone';

  @override
  String get accountInformation => 'Informations du compte';

  @override
  String get edit => 'Modifier';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get fullName => 'Nom complet';

  @override
  String get fullNameRequired => 'Le nom complet est requis';

  @override
  String get fullNameTooShort => 'Le nom doit contenir au moins 2 caractères';

  @override
  String get accountStatistics => 'Statistiques du compte';

  @override
  String get memberSince => 'Membre depuis';

  @override
  String get verified => 'Vérifié';

  @override
  String get pending => 'En attente';

  @override
  String get profileUpdatedSuccess => 'Profil mis à jour avec succès';

  @override
  String get changePassword => 'Changer le mot de passe';

  @override
  String get currentPassword => 'Mot de passe actuel';

  @override
  String get newPassword => 'Nouveau mot de passe';

  @override
  String get confirmPassword => 'Confirmer le mot de passe';

  @override
  String get password => 'Mot de passe';

  @override
  String get updatePassword => 'Mettre à jour le mot de passe';

  @override
  String get passwordChangedSuccess => 'Mot de passe changé avec succès';

  @override
  String get securityOptions => 'Options de sécurité';

  @override
  String get biometricAuth => 'Authentification biométrique';

  @override
  String get biometricAuthDescription =>
      'Utiliser l\'empreinte digitale ou Face ID';

  @override
  String get activeSessions => 'Sessions actives';

  @override
  String get manageDevices => 'Gérer vos appareils connectés';

  @override
  String get securityTips => 'Conseils de sécurité';

  @override
  String get securityTip1 =>
      'Utilisez un mot de passe fort avec au moins 8 caractères';

  @override
  String get securityTip2 =>
      'Ne partagez jamais votre mot de passe avec qui que ce soit';

  @override
  String get securityTip3 => 'Changez votre mot de passe régulièrement';

  @override
  String get needHelp => 'Besoin d\'aide ?';

  @override
  String get weAreHereToHelp => 'Nous sommes là pour vous aider';

  @override
  String get contactSupport =>
      'Contactez notre support pour une assistance personnalisée';

  @override
  String get instantResponse => 'Réponse instantanée';

  @override
  String get frequentlyAskedQuestions => 'Questions fréquentes';

  @override
  String get guides => 'Guides';

  @override
  String get howToSendMoney => 'Comment envoyer de l\'argent';

  @override
  String get howToSendMoneyDescription => 'Guide étape par étape';

  @override
  String get accountVerification => 'Vérification du compte';

  @override
  String get accountVerificationDescription =>
      'Comment vérifier votre identité';

  @override
  String get paymentMethodsGuide => 'Méthodes de paiement';

  @override
  String get paymentMethodsGuideDescription =>
      'Ajouter et gérer vos moyens de paiement';

  @override
  String get termsAndConditions => 'Conditions d\'utilisation';

  @override
  String get readOurTerms => 'Lisez nos conditions';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get howWeProtectYourData => 'Comment nous protégeons vos données';

  @override
  String get website => 'Site web';

  @override
  String get faqQuestion1 => 'Comment créer un compte ?';

  @override
  String get faqAnswer1 =>
      'Pour créer un compte, cliquez sur \'S\'inscrire\' sur la page d\'accueil, entrez vos informations personnelles, votre email et créez un mot de passe sécurisé. Vous recevrez un email de confirmation.';

  @override
  String get faqQuestion2 => 'Combien de temps prend un transfert ?';

  @override
  String get faqAnswer2 =>
      'Les transferts sont généralement effectués en quelques minutes. Dans certains cas, cela peut prendre jusqu\'à 24 heures selon la destination et la méthode de paiement.';

  @override
  String get faqQuestion3 => 'Quels sont les frais de transfert ?';

  @override
  String get faqAnswer3 =>
      'Les frais varient selon le montant envoyé, la destination et la méthode de paiement. Vous pouvez voir les frais exacts avant de confirmer votre transfert.';

  @override
  String get faqQuestion4 => 'Comment suivre mon transfert ?';

  @override
  String get faqAnswer4 =>
      'Allez dans \'Mes transferts\', sélectionnez le transfert que vous souhaitez suivre. Vous verrez le statut en temps réel et un historique détaillé.';

  @override
  String get faqQuestion5 => 'Que faire si mon transfert échoue ?';

  @override
  String get faqAnswer5 =>
      'Si votre transfert échoue, l\'argent sera automatiquement remboursé sur votre compte dans les 24-48 heures. Contactez notre support si vous avez des questions.';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get joinRubiTransfer =>
      'Rejoignez RubiTransfer pour envoyer de l\'argent rapidement et en toute sécurité';

  @override
  String get veryWeak => 'Très faible';

  @override
  String get weak => 'Faible';

  @override
  String get medium => 'Moyen';

  @override
  String get good => 'Bon';

  @override
  String get strong => 'Fort';

  @override
  String get acceptTerms => 'J\'accepte les conditions générales';

  @override
  String get iAcceptThe => 'J\'accepte les';

  @override
  String get termsOfUse => 'conditions d\'utilisation';

  @override
  String get andThe => 'et la';

  @override
  String get createMyAccount => 'Créer mon compte';

  @override
  String get alreadyHaveAccount => 'Vous avez déjà un compte ?';

  @override
  String get registrationSuccess => 'Inscription réussie !';

  @override
  String get registrationSuccessMessage =>
      'Votre compte a été créé avec succès. Vous pouvez maintenant vous connecter.';

  @override
  String get phoneScreenTitleLogin => 'Connexion';

  @override
  String get phoneScreenTitleVerify => 'Vérification';

  @override
  String get phoneScreenSubtitlePhone => 'Entrez votre numéro de téléphone';

  @override
  String phoneScreenSubtitleOtp(Object dialCode, Object phone) {
    return 'Entrez le code reçu par SMS au $dialCode $phone';
  }

  @override
  String get phoneScreenDetectingCountry =>
      'Détection de votre pays en cours...';

  @override
  String phoneScreenCountryDetected(Object countryName) {
    return 'Pays détecté: $countryName';
  }

  @override
  String phoneScreenFormatHint(Object length, Object pattern) {
    return 'Format: $pattern ($length chiffres)';
  }

  @override
  String phoneScreenValidPrefixes(Object prefixes) {
    return 'Préfixes valides: $prefixes';
  }

  @override
  String phoneScreenResendIn(Object seconds) {
    return 'Renvoyer le code dans ${seconds}s';
  }

  @override
  String get phoneScreenResendCode => 'Renvoyer le code';

  @override
  String get phoneScreenContinueButton => 'Continuer';

  @override
  String get phoneScreenVerifyButton => 'Vérifier';

  @override
  String phoneScreenDevCode(Object code) {
    return 'DEV CODE: $code';
  }

  @override
  String get bottomNavHome => 'Home';

  @override
  String get bottomNavHistory => 'History';

  @override
  String get bottomNavSend => 'Send';

  @override
  String get bottomNavProfile => 'Profile';

  @override
  String get splashAppName => 'RubiPAY';

  @override
  String get splashTagline => 'De la Russie vers l\'Afrique';

  @override
  String get splashLoading => 'Chargement...';

  @override
  String splashVersion(Object version) {
    return 'Version $version';
  }

  @override
  String get estimatedTime => 'Temps estimé';

  @override
  String get legal => 'Légal';

  @override
  String get termsOfService => 'Conditions d\'utilisation';

  @override
  String get contact => 'Contact';

  @override
  String get allRightsReserved => 'Tous droits réservés';

  @override
  String get manageAccountInfo => 'Gérez vos informations de compte';

  @override
  String get save => 'Enregistrer';

  @override
  String get faq => 'FAQ';

  @override
  String get frequentQuestions => 'Questions fréquentes';

  @override
  String get findAnswersQuickly =>
      'Trouvez rapidement des réponses à vos questions';

  @override
  String get faqCreateAccount => 'Comment créer un compte ?';

  @override
  String get faqSendMoney => 'Comment envoyer de l\'argent ?';

  @override
  String get faqFees => 'Quels sont les frais appliqués ?';

  @override
  String get faqTransferTime => 'Combien de temps prend un transfert ?';

  @override
  String get faqWithdraw => 'Comment retirer l\'argent reçu ?';

  @override
  String get faqSecurity => 'Mon compte est-il sécurisé ?';

  @override
  String get faqSupport => 'Comment contacter le support ?';

  @override
  String get faqVerificationDocs => 'Quelles pièces pour vérifier mon compte ?';

  @override
  String get needMoreHelp => 'Besoin d\'aide supplémentaire ?';

  @override
  String quoteValidUntil(Object time) {
    return 'Devis valable jusqu\'à $time';
  }

  @override
  String get sendFromCountry => 'Pays d\'envoi';

  @override
  String get sendToCountry => 'Pays de destination';

  @override
  String get allCountries => 'Tous les pays';

  @override
  String get loadingCountries => 'Chargement des pays...';

  @override
  String get error => 'Erreur';

  @override
  String get retry => 'Réessayer';

  @override
  String get amountToPay => 'Montant à payer';

  @override
  String get paymentMethod => 'Méthode de paiement';

  @override
  String get noPaymentMethodAvailable => 'Aucune méthode disponible';

  @override
  String get loadingPaymentMethods => 'Chargement des méthodes...';

  @override
  String get pleaseSelectPaymentMethod =>
      'Veuillez sélectionner un mode de paiement';

  @override
  String get paymentAccountUnavailable => 'Compte de paiement non disponible';

  @override
  String get confirmTransfer => 'Confirmer le transfert';

  @override
  String get totalAmountToPay => 'Montant total à payer';

  @override
  String get accountToCredit => 'Compte à créditer';

  @override
  String get transferDetails => 'Détails du transfert';

  @override
  String get amountSent => 'Montant envoyé';

  @override
  String get amountReceived => 'Montant reçu';

  @override
  String get total => 'Total';

  @override
  String get payment => 'Paiement';

  @override
  String get reception => 'Réception';

  @override
  String get accountNumber => 'Numéro de compte';

  @override
  String get accountHolder => 'Titulaire';

  @override
  String get bankOrService => 'Banque / Service';

  @override
  String get iHaveMadePayment => 'J\'ai effectué le paiement';

  @override
  String get confirmAfterTransfer =>
      'Confirmez après avoir effectué le virement';

  @override
  String get important => 'Important';

  @override
  String get makePaymentToAccount =>
      'Effectuez le paiement sur le compte indiqué ci-dessus.';

  @override
  String get timeRemaining => 'Temps restant';

  @override
  String get transferExpired => 'Transfert expiré';

  @override
  String get transferExpiredMessage =>
      'Le délai de 15 minutes pour effectuer le paiement est écoulé.';

  @override
  String get transferAutoCancelled =>
      'Ce transfert a été annulé automatiquement.';

  @override
  String get retryTransfer => 'Refaire un transfert';

  @override
  String get quitConfirmation => 'Quitter la confirmation ?';

  @override
  String get transferSavedPending =>
      'Votre transfert est sauvegardé en attente de paiement.';

  @override
  String stillHaveTime(Object time) {
    return 'Vous avez encore $time pour effectuer le paiement.';
  }

  @override
  String get transferId => 'ID';

  @override
  String get stay => 'Rester';

  @override
  String get leave => 'Quitter';

  @override
  String get pleaseAcceptTerms => 'Veuillez accepter les conditions';

  @override
  String get pleaseConfirmPayment =>
      'Veuillez confirmer que vous avez effectué le paiement';

  @override
  String copied(Object value) {
    return '$value copié';
  }

  @override
  String get transferSuccess => 'Transfert effectué !';

  @override
  String get moneyOnTheWay => 'Votre argent est en route';

  @override
  String get details => 'Détails';

  @override
  String get success => 'Succès';

  @override
  String get idCopied => 'ID copié';

  @override
  String get sent => 'Envoyé';

  @override
  String get backToHome => 'Retour à l\'accueil';

  @override
  String get statusAwaitingPayment => 'En attente de paiement';

  @override
  String get statusProcessing => 'En cours de traitement';

  @override
  String get country_CI => 'Côte d\'Ivoire';

  @override
  String get country_SN => 'Sénégal';

  @override
  String get country_CM => 'Cameroun';

  @override
  String get country_ML => 'Mali';

  @override
  String get country_BF => 'Burkina Faso';

  @override
  String get country_NE => 'Niger';

  @override
  String get country_TG => 'Togo';

  @override
  String get country_BJ => 'Bénin';

  @override
  String get country_GN => 'Guinée';

  @override
  String get country_GA => 'Gabon';

  @override
  String get country_CG => 'Congo-Brazzaville';

  @override
  String get country_TD => 'Tchad';

  @override
  String get country_CF => 'République Centrafricaine';

  @override
  String get country_GQ => 'Guinée équatoriale';

  @override
  String get country_GW => 'Guinée-Bissau';

  @override
  String get country_RU => 'Russie';
}
