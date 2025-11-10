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
  String get manageYourData => 'Manage your data';

  @override
  String get security => 'Security';

  @override
  String get passwordAndSecurity => 'Password and security';

  @override
  String get paymentMethods => 'Payment methods';

  @override
  String get cardsAndAccounts => 'Cards and accounts';

  @override
  String get preferences => 'PREFERENCES';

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
  String get support => 'SUPPORT';

  @override
  String get helpCenter => 'Help center';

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
  String get logoutSuccess => 'Logout successful';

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
  String get transactionId => 'Transaction ID';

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
  String get receiptDownloaded => 'Receipt downloaded';

  @override
  String get shared => 'Shared';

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
  String get exchangeRateGuaranteed =>
      'The exchange rate is guaranteed for 15 minutes';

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
  String get selectCountry => 'Select a Country';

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
    return 'Invalid number ($current/$expected)';
  }

  @override
  String get receiveMethodLabel => 'Receive Method';

  @override
  String get selectCountryTitle => 'Select Country';

  @override
  String get searchHint => 'Search for a country...';

  @override
  String get bceaoZone => 'BCEAO Zone (XOF)';

  @override
  String get russia => 'Russia (RUB)';

  @override
  String get beacZone => 'BEAC Zone (XAF)';

  @override
  String availableCountries(int count) {
    return '$count countries available';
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
  String get sendingCountry => 'Sending Country';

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
  String get confirmPayment => 'Confirm Payment';

  @override
  String get selectPaymentMethodError => 'Please select a payment method';

  @override
  String paymentLimit(int min, int max, String currency) {
    return 'Limit: $min-${max}K $currency';
  }
}
