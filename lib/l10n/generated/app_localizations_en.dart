// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'RubiTransfer';

  @override
  String get hello => 'Hello,';

  @override
  String get profile => 'Profile';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get exchangeRates => 'Exchange rates';

  @override
  String get rates => 'Rates';

  @override
  String get transfer => 'Transfer';

  @override
  String get updated => 'Updated';

  @override
  String get recentTransactions => 'Recent transactions';

  @override
  String get seeAll => 'See all';

  @override
  String get account => 'ACCOUNT';

  @override
  String get personalInformation => 'Personal information';

  @override
  String get manageYourData => 'Manage your personal data';

  @override
  String get security => 'Security';

  @override
  String get passwordAndSecurity => 'Password and security';

  @override
  String get paymentMethods => 'Payment method';

  @override
  String get cardsAndAccounts => 'Cards and accounts';

  @override
  String get preferences => 'Preferences';

  @override
  String get notifications => 'Notifications';

  @override
  String get customizeAlerts => 'Customize alerts';

  @override
  String get appearance => 'Appearance';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get automatic => 'Automatic';

  @override
  String get chooseTheme => 'Choose a theme';

  @override
  String get themeChangesAppliedImmediately =>
      'Theme changes will be applied immediately.';

  @override
  String get lightThemeDescription => 'Light theme for daytime use';

  @override
  String get darkThemeDescription => 'Dark theme to reduce eye strain';

  @override
  String get automaticThemeDescription =>
      'Follows your device settings and changes based on the time of day';

  @override
  String get language => 'Language';

  @override
  String get currency => 'Currency';

  @override
  String get support => 'Support';

  @override
  String get helpCenter => 'Help Center';

  @override
  String get faqAndSupport => 'FAQ and support';

  @override
  String get supportMenu => 'Support';

  @override
  String get contactUs => 'Contact us';

  @override
  String get about => 'About';

  @override
  String get version => 'Version 1.0.0';

  @override
  String get logout => 'Log out';

  @override
  String get logoutTitle => 'Logout';

  @override
  String get logoutConfirmation => 'Do you really want to log out?';

  @override
  String get cancel => 'Cancel';

  @override
  String get disconnect => 'Log out';

  @override
  String get logoutSuccess => 'Logged out successfully';

  @override
  String comingSoon(String feature) {
    return '$feature • Coming soon';
  }

  @override
  String get chooseLanguage => 'Choose your language';

  @override
  String get languageAppliedImmediately =>
      'The language will be applied immediately to the entire application';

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
  String get englishSubtitle => 'English';

  @override
  String get transactionDetails => 'Transaction details';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusFailed => 'Failed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get youSent => 'You sent';

  @override
  String get received => 'Received';

  @override
  String get information => 'Information';

  @override
  String get transactionId => 'ID';

  @override
  String get recipient => 'Recipient';

  @override
  String get country => 'Country';

  @override
  String get status => 'Status';

  @override
  String get sendingMethod => 'Sending method';

  @override
  String get receivingMethod => 'Receiving method';

  @override
  String get receipt => 'Receipt';

  @override
  String get share => 'Share';

  @override
  String get receiptDownloaded => 'Receipt downloaded!';

  @override
  String get shared => 'Transaction shared!';

  @override
  String get viewDetails => 'View details';

  @override
  String get transactionHistory => 'Transaction History';

  @override
  String get allTransactions => 'All';

  @override
  String get completedTransactions => 'Completed';

  @override
  String get pendingTransactions => 'Pending';

  @override
  String get failedTransactions => 'Failed';

  @override
  String get noTransactions => 'No transactions';

  @override
  String get noTransactionsYet => 'Your transactions will appear here';

  @override
  String noFilteredTransactions(String filter) {
    return 'No $filter transactions';
  }

  @override
  String get fromLabel => 'From';

  @override
  String get toLabel => 'To';

  @override
  String get sendMoneyTitle => 'Send Money';

  @override
  String get youSend => 'You Send';

  @override
  String get recipientReceives => 'Recipient Receives';

  @override
  String get enterAmount => 'Enter amount';

  @override
  String get minimumAmount => 'Minimum 1,000 RUB';

  @override
  String get maximumAmount => 'Maximum 600,000 RUB';

  @override
  String get amountToSend => 'Amount to send';

  @override
  String get transferFees => 'Transfer fees';

  @override
  String get totalToPay => 'Total to pay';

  @override
  String get continueButton => 'Continue';

  @override
  String get exchangeRateGuaranteed => 'Exchange rate guaranteed';

  @override
  String get recipientDetailsTitle => 'Recipient Details';

  @override
  String get selectCountryError => 'Please select a country';

  @override
  String get selectMethodError => 'Please select a method';

  @override
  String get continueToPayment => 'Continue to Payment';

  @override
  String get amountToSendLabel => 'Amount to Send';

  @override
  String toCurrency(String currency) {
    return 'to $currency';
  }

  @override
  String get destinationCountry => 'Destination Country';

  @override
  String get selectCountry => 'Select a country';

  @override
  String availableMethods(int count) {
    return '$count methods available';
  }

  @override
  String get recipientNameLabel => 'Recipient Name';

  @override
  String get nameHint => 'First & Last Name';

  @override
  String get nameExample => 'John Doe';

  @override
  String get nameRequired => 'Required';

  @override
  String get phoneNumberLabel => 'Phone Number';

  @override
  String get phoneHint => 'Number';

  @override
  String get phoneRequired => 'Phone number required';

  @override
  String phoneInvalid(int current, int expected) {
    return 'Invalid phone number';
  }

  @override
  String get receiveMethodLabel => 'Receive Method';

  @override
  String get selectCountryTitle => 'Select a country';

  @override
  String get searchHint => 'Search country, code or currency...';

  @override
  String get bceaoZone => 'BCEAO Zone (XOF)';

  @override
  String get russia => 'Russia';

  @override
  String get beacZone => 'BEAC Zone (XAF)';

  @override
  String availableCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count countries available',
      one: '1 country available',
      zero: 'No country available',
    );
    return '$_temp0';
  }

  @override
  String get noCountryFound => 'No country found';

  @override
  String get tryAnotherSearch => 'Try another search';

  @override
  String methodsCount(int count) {
    return '$count methods';
  }

  @override
  String get paymentMethodTitle => 'Payment Method';

  @override
  String get amountToPayLabel => 'Amount to Pay';

  @override
  String get sendingCountry => 'Sending country';

  @override
  String get selectSendingCountry => 'Select a Country';

  @override
  String availablePaymentMethods(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# methods available',
      one: '# method available',
      zero: '0 method available',
    );
    return '$_temp0';
  }

  @override
  String get choosePaymentMethod => 'Choose your preferred payment method';

  @override
  String get availablePaymentMethodsTitle => 'Available Payment Methods';

  @override
  String get bankTransfers => 'Bank Transfers';

  @override
  String get cardPayments => 'Card Payments';

  @override
  String get mobileMoney => 'Mobile Money';

  @override
  String get selectSendingCountryPrompt => 'Select a Country';

  @override
  String get selectSendingCountryMessage =>
      'Please choose a sending country to see available payment methods';

  @override
  String get chooseSendingCountryButton => 'Choose Country';

  @override
  String get confirmPayment => 'Confirm payment';

  @override
  String get selectPaymentMethodError => 'Please select a payment method';

  @override
  String paymentLimit(int min, int max, String currency) {
    return 'Limit: $min-${max}K $currency';
  }

  @override
  String get statusUnknown => 'Unknown';

  @override
  String get fees => 'Fees';

  @override
  String get processedAt => 'Processed on';

  @override
  String get unknown => 'Unknown';

  @override
  String get whatsappDefaultMessage =>
      'Hello, I need help with my RubbiTransfer account.';

  @override
  String get whatsappNotInstalled => 'WhatsApp is not installed on your device';

  @override
  String get errorOpeningWhatsapp => 'Unable to open WhatsApp';

  @override
  String get errorOpeningEmail => 'Unable to open email app';

  @override
  String get errorOpeningPhone => 'Unable to open phone app';

  @override
  String get supportEmailSubject => 'RubbiTransfer Support - Help Request';

  @override
  String get email => 'Email';

  @override
  String get phone => 'Phone';

  @override
  String get accountInformation => 'Account Information';

  @override
  String get edit => 'Edit';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get fullName => 'Full name';

  @override
  String get fullNameRequired => 'Full name is required';

  @override
  String get fullNameTooShort => 'Name must be at least 2 characters';

  @override
  String get accountStatistics => 'Account Statistics';

  @override
  String get memberSince => 'Member since';

  @override
  String get verified => 'Verified';

  @override
  String get pending => 'Pending';

  @override
  String get profileUpdatedSuccess => 'Profile updated successfully';

  @override
  String get changePassword => 'Change Password';

  @override
  String get currentPassword => 'Current Password';

  @override
  String get newPassword => 'New Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get password => 'Password';

  @override
  String get updatePassword => 'Update Password';

  @override
  String get passwordChangedSuccess => 'Password changed successfully';

  @override
  String get securityOptions => 'Security Options';

  @override
  String get biometricAuth => 'Biometric Authentication';

  @override
  String get biometricAuthDescription => 'Use fingerprint or Face ID';

  @override
  String get activeSessions => 'Active Sessions';

  @override
  String get manageDevices => 'Manage your connected devices';

  @override
  String get securityTips => 'Security Tips';

  @override
  String get securityTip1 => 'Use a strong password with at least 8 characters';

  @override
  String get securityTip2 => 'Never share your password with anyone';

  @override
  String get securityTip3 => 'Change your password regularly';

  @override
  String get needHelp => 'Need Help?';

  @override
  String get weAreHereToHelp => 'We\'re here to help you';

  @override
  String get contactSupport =>
      'Contact our support for personalized assistance';

  @override
  String get instantResponse => 'Instant response';

  @override
  String get frequentlyAskedQuestions => 'Frequently Asked Questions';

  @override
  String get guides => 'Guides';

  @override
  String get howToSendMoney => 'How to Send Money';

  @override
  String get howToSendMoneyDescription => 'Step-by-step guide';

  @override
  String get accountVerification => 'Account Verification';

  @override
  String get accountVerificationDescription => 'How to verify your identity';

  @override
  String get paymentMethodsGuide => 'Payment Methods';

  @override
  String get paymentMethodsGuideDescription =>
      'Add and manage your payment methods';

  @override
  String get termsAndConditions => 'Terms and Conditions';

  @override
  String get readOurTerms => 'Read our terms';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get howWeProtectYourData => 'How we protect your data';

  @override
  String get website => 'Website';

  @override
  String get faqQuestion1 => 'How do I create an account?';

  @override
  String get faqAnswer1 =>
      'To create an account, click \'Sign up\' on the home page, enter your personal information, email, and create a secure password. You\'ll receive a confirmation email.';

  @override
  String get faqQuestion2 => 'How long does a transfer take?';

  @override
  String get faqAnswer2 =>
      'Transfers are usually completed within minutes. In some cases, it may take up to 24 hours depending on the destination and payment method.';

  @override
  String get faqQuestion3 => 'What are the transfer fees?';

  @override
  String get faqAnswer3 =>
      'Fees vary depending on the amount sent, destination, and payment method. You can see the exact fees before confirming your transfer.';

  @override
  String get faqQuestion4 => 'How do I track my transfer?';

  @override
  String get faqAnswer4 =>
      'Go to \'My Transfers\', select the transfer you want to track. You\'ll see real-time status and detailed history.';

  @override
  String get faqQuestion5 => 'What if my transfer fails?';

  @override
  String get faqAnswer5 =>
      'If your transfer fails, the money will be automatically refunded to your account within 24-48 hours. Contact our support if you have questions.';

  @override
  String get createAccount => 'Create an account';

  @override
  String get joinRubiTransfer =>
      'Join RubiTransfer to send money quickly and securely';

  @override
  String get veryWeak => 'Very weak';

  @override
  String get weak => 'Weak';

  @override
  String get medium => 'Medium';

  @override
  String get good => 'Good';

  @override
  String get strong => 'Strong';

  @override
  String get acceptTerms => 'I accept the general terms';

  @override
  String get iAcceptThe => 'I accept the';

  @override
  String get termsOfUse => 'terms of use';

  @override
  String get andThe => 'and the';

  @override
  String get createMyAccount => 'Create my account';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get registrationSuccess => 'Registration successful!';

  @override
  String get registrationSuccessMessage =>
      'Your account has been successfully created. You can now log in.';

  @override
  String get phoneScreenTitleLogin => 'Sign in';

  @override
  String get phoneScreenTitleVerify => 'Verification';

  @override
  String get phoneScreenSubtitlePhone => 'Enter your phone number';

  @override
  String phoneScreenSubtitleOtp(Object dialCode, Object phone) {
    return 'Enter the code sent to $dialCode $phone';
  }

  @override
  String get phoneScreenDetectingCountry => 'Detecting your country...';

  @override
  String phoneScreenCountryDetected(Object countryName) {
    return 'Country detected: $countryName';
  }

  @override
  String phoneScreenFormatHint(Object length, Object pattern) {
    return 'Format: $pattern ($length digits)';
  }

  @override
  String phoneScreenValidPrefixes(Object prefixes) {
    return 'Valid prefixes: $prefixes';
  }

  @override
  String phoneScreenResendIn(Object seconds) {
    return 'Resend code in ${seconds}s';
  }

  @override
  String get phoneScreenResendCode => 'Resend code';

  @override
  String get phoneScreenContinueButton => 'Continue';

  @override
  String get phoneScreenVerifyButton => 'Verify';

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
  String get splashTagline => 'From Russia to Africa';

  @override
  String get splashLoading => 'Loading...';

  @override
  String splashVersion(Object version) {
    return 'Version $version';
  }

  @override
  String get estimatedTime => 'Estimated time';

  @override
  String get legal => 'Legal';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get contact => 'Contact';

  @override
  String get allRightsReserved => 'All rights reserved';

  @override
  String get manageAccountInfo => 'Manage your account information';

  @override
  String get save => 'Save';

  @override
  String get faq => 'FAQ';

  @override
  String get frequentQuestions => 'Frequently Asked Questions';

  @override
  String get findAnswersQuickly => 'Find answers to your questions quickly';

  @override
  String get faqCreateAccount => 'How to create an account?';

  @override
  String get faqSendMoney => 'How to send money?';

  @override
  String get faqFees => 'What are the fees?';

  @override
  String get faqTransferTime => 'How long does a transfer take?';

  @override
  String get faqWithdraw => 'How to withdraw received money?';

  @override
  String get faqSecurity => 'Is my account secure?';

  @override
  String get faqSupport => 'How to contact support?';

  @override
  String get faqVerificationDocs =>
      'What documents are needed to verify my account?';

  @override
  String get needMoreHelp => 'Need more help?';

  @override
  String quoteValidUntil(Object time) {
    return 'Quote valid until $time';
  }

  @override
  String get sendFromCountry => 'Sending country';

  @override
  String get sendToCountry => 'Destination country';

  @override
  String get allCountries => 'All countries';

  @override
  String get loadingCountries => 'Loading countries...';

  @override
  String get error => 'Error';

  @override
  String get retry => 'Retry';

  @override
  String get amountToPay => 'Amount to pay';

  @override
  String get paymentMethod => 'Payment method';

  @override
  String get noPaymentMethodAvailable => 'No method available';

  @override
  String get loadingPaymentMethods => 'Loading payment methods...';

  @override
  String get pleaseSelectPaymentMethod => 'Please select a payment method';

  @override
  String get paymentAccountUnavailable => 'Payment account unavailable';

  @override
  String get confirmTransfer => 'Confirm transfer';

  @override
  String get totalAmountToPay => 'Total amount to pay';

  @override
  String get accountToCredit => 'Account to credit';

  @override
  String get transferDetails => 'Transfer details';

  @override
  String get amountSent => 'Amount sent';

  @override
  String get amountReceived => 'Amount received';

  @override
  String get total => 'Total';

  @override
  String get payment => 'Payment';

  @override
  String get reception => 'Reception';

  @override
  String get accountNumber => 'Account number';

  @override
  String get accountHolder => 'Account holder';

  @override
  String get bankOrService => 'Bank / Service';

  @override
  String get iHaveMadePayment => 'I have made the payment';

  @override
  String get confirmAfterTransfer => 'Confirm after making the transfer';

  @override
  String get important => 'Important';

  @override
  String get makePaymentToAccount =>
      'Make the payment to the account shown above.';

  @override
  String get timeRemaining => 'Time remaining';

  @override
  String get transferExpired => 'Transfer expired';

  @override
  String get transferExpiredMessage =>
      'The 15-minute payment window has expired.';

  @override
  String get transferAutoCancelled =>
      'This transfer has been automatically cancelled.';

  @override
  String get retryTransfer => 'Make a new transfer';

  @override
  String get quitConfirmation => 'Leave confirmation?';

  @override
  String get transferSavedPending =>
      'Your transfer is saved and awaiting payment.';

  @override
  String stillHaveTime(Object time) {
    return 'You still have $time to complete the payment.';
  }

  @override
  String get transferId => 'ID';

  @override
  String get stay => 'Stay';

  @override
  String get leave => 'Leave';

  @override
  String get pleaseAcceptTerms => 'Please accept the terms and conditions';

  @override
  String get pleaseConfirmPayment =>
      'Please confirm that you have made the payment';

  @override
  String copied(Object value) {
    return '$value copied';
  }

  @override
  String get transferSuccess => 'Transfer successful!';

  @override
  String get moneyOnTheWay => 'Your money is on the way';

  @override
  String get details => 'Details';

  @override
  String get success => 'Success';

  @override
  String get idCopied => 'ID copied';

  @override
  String get sent => 'Sent';

  @override
  String get backToHome => 'Back to home';

  @override
  String get statusAwaitingPayment => 'Awaiting payment';

  @override
  String get statusProcessing => 'Processing';

  @override
  String get country_CI => 'Ivory Coast';

  @override
  String get country_SN => 'Senegal';

  @override
  String get country_CM => 'Cameroon';

  @override
  String get country_ML => 'Mali';

  @override
  String get country_BF => 'Burkina Faso';

  @override
  String get country_NE => 'Niger';

  @override
  String get country_TG => 'Togo';

  @override
  String get country_BJ => 'Benin';

  @override
  String get country_GN => 'Guinea';

  @override
  String get country_GA => 'Gabon';

  @override
  String get country_CG => 'Congo';

  @override
  String get country_TD => 'Chad';

  @override
  String get country_CF => 'Central African Republic';

  @override
  String get country_GQ => 'Equatorial Guinea';

  @override
  String get country_GW => 'Guinea-Bissau';

  @override
  String get country_RU => 'Russia';
}
