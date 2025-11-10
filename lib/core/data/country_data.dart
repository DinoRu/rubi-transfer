import 'package:collection/collection.dart';

// Models pour les pays et méthodes de paiement

class Country {
  final String code;
  final String name;
  final String nameFr;
  final String flag;
  final String currency;
  final String currencyCode;
  final List<PaymentMethod> paymentMethods;
  final String dialCode;

  Country({
    required this.code,
    required this.name,
    required this.nameFr,
    required this.flag,
    required this.currency,
    required this.currencyCode,
    required this.paymentMethods,
    required this.dialCode,
  });

  /// Phone code with + prefix (e.g., "+225")
  String get phoneCode => dialCode;

  /// Numeric phone code without + (e.g., "225")
  String get numericPhoneCode => dialCode.replaceAll('+', '');

  /// Full display name with flag
  String get displayName => '$flag $nameFr';

  /// Get payment methods by type
  List<PaymentMethod> getPaymentMethodsByType(PaymentMethodType type) {
    return paymentMethods.where((method) => method.type == type).toList();
  }

  /// Check if country has mobile money
  bool get hasMobileMoney {
    return paymentMethods.any((m) => m.type == PaymentMethodType.mobileMoney);
  }

  /// Check if country has bank transfer
  bool get hasBankTransfer {
    return paymentMethods.any((m) => m.type == PaymentMethodType.bankTransfer);
  }

  /// Check if country has cash pickup
  bool get hasCashPickup {
    return paymentMethods.any((m) => m.type == PaymentMethodType.cashPickup);
  }

  /// Get phone format example
  String get phoneFormatExample {
    switch (code) {
      case 'CI':
        return '+225 07 12 34 56 78';
      case 'SN':
        return '+221 77 123 45 67';
      case 'CM':
        return '+237 6 12 34 56 78';
      case 'ML':
        return '+223 76 12 34 56';
      case 'BF':
        return '+226 70 12 34 56';
      case 'GN':
        return '+224 620 12 34 56';
      case 'BJ':
        return '+229 97 12 34 56';
      case 'TG':
        return '+228 90 12 34 56';
      case 'NE':
        return '+227 96 12 34 56';
      case 'CD':
        return '+243 812 345 678';
      case 'CG':
        return '+242 06 123 4567';
      case 'GA':
        return '+241 06 12 34 56';
      case 'TD':
        return '+235 65 12 34 56';
      case 'RU':
        return '+7 912 345 67 89';
      default:
        return '$dialCode X XX XX XX XX';
    }
  }

  /// Get phone number length (without dialCode)
  int get phoneNumberLength {
    switch (code) {
      case 'CI':
        return 10;
      case 'SN':
      case 'CM':
      case 'GN':
      case 'CD':
        return 9;
      case 'ML':
      case 'BF':
      case 'BJ':
      case 'TG':
      case 'NE':
      case 'GA':
        return 8;
      case 'CG':
        return 9;
      case 'TD':
        return 8;
      case 'RU':
        return 10;
      default:
        return 9;
    }
  }
}

class PaymentAccount {
  final String id;
  final String accountNumber;
  final String accountName;
  final String bankName;
  final String? iban;
  final String? swiftCode;
  final String currency;
  final bool isActive;
  final double minAmount;
  final double maxAmount;
  final String? instructions;
  final DateTime? expirationDate;

  PaymentAccount({
    required this.id,
    required this.accountNumber,
    required this.accountName,
    required this.bankName,
    this.iban,
    this.swiftCode,
    required this.currency,
    this.isActive = true,
    required this.minAmount,
    required this.maxAmount,
    this.instructions,
    this.expirationDate,
  });

  bool get isValid =>
      isActive &&
      (expirationDate == null || expirationDate!.isAfter(DateTime.now()));

  @override
  String toString() {
    return 'PaymentAccount{accountNumber: $accountNumber, bankName: $bankName, minAmount: $minAmount, maxAmount: $maxAmount}';
  }
}

class PaymentMethod {
  final String id;
  final String name;
  final String icon;
  final PaymentMethodType type;
  final String description;
  final List<String> requiredFields;
  final double minAmount;
  final double maxAmount;
  final String? logo;
  final List<PaymentAccount>? paymentAccounts;

  PaymentMethod({
    required this.id,
    required this.name,
    required this.icon,
    required this.type,
    required this.description,
    required this.requiredFields,
    required this.minAmount,
    required this.maxAmount,
    this.paymentAccounts,
    this.logo,
  });

  /// Helper method to check if payment method can be used for payment
  bool get canBeUsedForPayment =>
      paymentAccounts != null && paymentAccounts!.isNotEmpty;

  /// Helper method to check if payment method can be used for reception
  bool get canBeUsedForReception => requiredFields.isNotEmpty;

  /// Get available payment account for amount
  PaymentAccount? getPaymentAccountForAmount(double amount) {
    if (paymentAccounts == null) return null;
    return paymentAccounts!
        .where(
          (account) =>
              account.isValid &&
              amount >= account.minAmount &&
              amount <= account.maxAmount,
        )
        .firstOrNull;
  }

  /// Obtenir le premier compte valide (compte par défaut)
  PaymentAccount? get defaultPaymentAccount {
    if (paymentAccounts == null) return null;
    return paymentAccounts!.firstWhereOrNull((account) => account.isValid);
  }
}

enum PaymentMethodType { mobileMoney, bankTransfer, cashPickup, card }

class CurrencyZone {
  final String code;
  final String name;
  final String symbol;
  final List<Country> countries;

  CurrencyZone({
    required this.code,
    required this.name,
    required this.symbol,
    required this.countries,
  });
}

// Données statiques des pays et méthodes

class CountryData {
  // XOF Countries (Zone BCEAO)
  static final List<Country> xofCountries = [
    Country(
      code: 'CI',
      name: 'Ivory Coast',
      nameFr: 'Côte d\'Ivoire',
      flag: '🇨🇮',
      currency: 'Franc CFA (BCEAO)',
      currencyCode: 'XOF',
      dialCode: '+225',
      paymentMethods: [
        PaymentMethod(
          id: 'orange_money_ci',
          name: 'Orange Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert instantané vers Orange Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-om.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'om_ci_payment_1',
              accountNumber: '07 12 34 56 78',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Orange Money',
              currency: 'XOF',
              minAmount: 1000,
              maxAmount: 500000,
              instructions:
                  'Utilisez le code transaction comme référence de paiement',
            ),
          ],
        ),
        PaymentMethod(
          id: 'mtn_momo_ci',
          name: 'MTN MoMo',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers MTN Mobile Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-momo.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'momo_ci_payment_1',
              accountNumber: '05 12 34 56 78',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'MTN MoMo',
              currency: 'XOF',
              minAmount: 1000,
              maxAmount: 500000,
            ),
          ],
        ),
        PaymentMethod(
          id: 'wave_ci',
          name: 'Wave',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert rapide via Wave',
          requiredFields: ['phone'],
          minAmount: 500,
          maxAmount: 5000000,
          logo: 'assets/images/logo-wave.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'wave_ci_payment_1',
              accountNumber: '07 12 34 56 78',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Wave',
              currency: 'XOF',
              minAmount: 500,
              maxAmount: 1000000,
            ),
          ],
        ),
        PaymentMethod(
          id: 'moov_money_ci',
          name: 'Moov Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers Moov Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-moov-money.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'moov_ci_payment_1',
              accountNumber: '01 23 45 67 89',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Moov Money',
              currency: 'XOF',
              minAmount: 1000,
              maxAmount: 300000,
            ),
          ],
        ),
      ],
    ),
    Country(
      code: 'SN',
      name: 'Senegal',
      nameFr: 'Sénégal',
      flag: '🇸🇳',
      currency: 'Franc CFA (BCEAO)',
      currencyCode: 'XOF',
      dialCode: '+221',
      paymentMethods: [
        PaymentMethod(
          id: 'orange_money_sn',
          name: 'Orange Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert instantané vers Orange Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-om.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'om_sn_payment_1',
              accountNumber: '77 123 45 67',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Orange Money',
              currency: 'XOF',
              minAmount: 1000,
              maxAmount: 500000,
              instructions: 'Utilisez le code transaction comme référence',
            ),
          ],
        ),
        PaymentMethod(
          id: 'wave_sn',
          name: 'Wave',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert rapide via Wave',
          requiredFields: ['phone'],
          minAmount: 500,
          maxAmount: 5000000,
          logo: 'assets/images/logo-wave.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'wave_sn_payment_1',
              accountNumber: '77 123 45 67',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Wave',
              currency: 'XOF',
              minAmount: 500,
              maxAmount: 1000000,
            ),
          ],
        ),
        PaymentMethod(
          id: 'free_money_sn',
          name: 'Free Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers Free Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-free-money.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'free_sn_payment_1',
              accountNumber: '76 123 45 67',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Free Money',
              currency: 'XOF',
              minAmount: 1000,
              maxAmount: 400000,
            ),
          ],
        ),
        PaymentMethod(
          id: 'emoney_sn',
          name: 'E-Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers E-Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 1500000,
          logo: 'assets/images/logo-e-money.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'emoney_sn_payment_1',
              accountNumber: '78 123 45 67',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'E-Money',
              currency: 'XOF',
              minAmount: 1000,
              maxAmount: 300000,
            ),
          ],
        ),
      ],
    ),
    Country(
      code: 'BJ',
      name: 'Benin',
      nameFr: 'Bénin',
      flag: '🇧🇯',
      currency: 'Franc CFA (BCEAO)',
      currencyCode: 'XOF',
      dialCode: '+229',
      paymentMethods: [
        PaymentMethod(
          id: 'mtn_momo_bj',
          name: 'MTN MoMo',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers MTN Mobile Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-momo.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'momo_bj_payment_1',
              accountNumber: '97 12 34 56',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'MTN MoMo',
              currency: 'XOF',
              minAmount: 1000,
              maxAmount: 500000,
            ),
          ],
        ),
        PaymentMethod(
          id: 'moov_money_bj',
          name: 'Moov Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers Moov Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-moov-money.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'moov_bj_payment_1',
              accountNumber: '96 12 34 56',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Moov Money',
              currency: 'XOF',
              minAmount: 1000,
              maxAmount: 400000,
            ),
          ],
        ),
      ],
    ),
    Country(
      code: 'ML',
      name: 'Mali',
      nameFr: 'Mali',
      flag: '🇲🇱',
      currency: 'Franc CFA (BCEAO)',
      currencyCode: 'XOF',
      dialCode: '+223',
      paymentMethods: [
        PaymentMethod(
          id: 'orange_money_ml',
          name: 'Orange Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers Orange Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-om.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'om_ml_payment_1',
              accountNumber: '76 12 34 56',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Orange Money',
              currency: 'XOF',
              minAmount: 1000,
              maxAmount: 500000,
            ),
          ],
        ),
        PaymentMethod(
          id: 'moov_money_ml',
          name: 'Moov Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers Moov Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-moov-money.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'moov_ml_payment_1',
              accountNumber: '75 12 34 56',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Moov Money',
              currency: 'XOF',
              minAmount: 1000,
              maxAmount: 400000,
            ),
          ],
        ),
      ],
    ),
    Country(
      code: 'BF',
      name: 'Burkina Faso',
      nameFr: 'Burkina Faso',
      flag: '🇧🇫',
      currency: 'Franc CFA (BCEAO)',
      currencyCode: 'XOF',
      dialCode: '+226',
      paymentMethods: [
        PaymentMethod(
          id: 'orange_money_bf',
          name: 'Orange Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers Orange Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-om.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'om_bf_payment_1',
              accountNumber: '70 12 34 56',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Orange Money',
              currency: 'XOF',
              minAmount: 1000,
              maxAmount: 500000,
            ),
          ],
        ),
        PaymentMethod(
          id: 'moov_money_bf',
          name: 'Moov Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers Moov Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-moov-money.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'moov_bf_payment_1',
              accountNumber: '71 12 34 56',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Moov Money',
              currency: 'XOF',
              minAmount: 1000,
              maxAmount: 400000,
            ),
          ],
        ),
      ],
    ),
    Country(
      code: 'NE',
      name: 'Niger',
      nameFr: 'Niger',
      flag: '🇳🇪',
      currency: 'Franc CFA (BCEAO)',
      currencyCode: 'XOF',
      dialCode: '+227',
      paymentMethods: [
        PaymentMethod(
          id: 'orange_money_ne',
          name: 'Orange Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers Orange Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-om.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'om_ne_payment_1',
              accountNumber: '96 12 34 56',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Orange Money',
              currency: 'XOF',
              minAmount: 1000,
              maxAmount: 500000,
            ),
          ],
        ),
        PaymentMethod(
          id: 'moov_money_ne',
          name: 'Moov Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers Moov Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-moov-money.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'moov_ne_payment_1',
              accountNumber: '95 12 34 56',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Moov Money',
              currency: 'XOF',
              minAmount: 1000,
              maxAmount: 400000,
            ),
          ],
        ),
      ],
    ),
    Country(
      code: 'TG',
      name: 'Togo',
      nameFr: 'Togo',
      flag: '🇹🇬',
      currency: 'Franc CFA (BCEAO)',
      currencyCode: 'XOF',
      dialCode: '+228',
      paymentMethods: [
        PaymentMethod(
          id: 'tmoney_tg',
          name: 'T-Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers T-Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-tmoney.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'tmoney_tg_payment_1',
              accountNumber: '90 12 34 56',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'T-Money',
              currency: 'XOF',
              minAmount: 1000,
              maxAmount: 500000,
            ),
          ],
        ),
        PaymentMethod(
          id: 'moov_money_tg',
          name: 'Moov Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers Moov Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-moov-money.png',
          paymentAccounts: [],
        ),
      ],
    ),
  ];

  // XAF Countries (Zone BEAC)
  static final List<Country> xafCountries = [
    Country(
      code: 'CM',
      name: 'Cameroon',
      nameFr: 'Cameroun',
      flag: '🇨🇲',
      currency: 'Franc CFA (BEAC)',
      currencyCode: 'XAF',
      dialCode: '+237',
      paymentMethods: [
        PaymentMethod(
          id: 'mtn_momo_cm',
          name: 'MTN MoMo',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers MTN Mobile Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-momo.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'momo_cm_payment_1',
              accountNumber: '6 12 34 56 78',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'MTN MoMo',
              currency: 'XAF',
              minAmount: 1000,
              maxAmount: 500000,
            ),
          ],
        ),
        PaymentMethod(
          id: 'orange_money_cm',
          name: 'Orange Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers Orange Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-om.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'om_cm_payment_1',
              accountNumber: '6 12 34 56 78',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Orange Money',
              currency: 'XAF',
              minAmount: 1000,
              maxAmount: 500000,
            ),
          ],
        ),
      ],
    ),
    Country(
      code: 'GA',
      name: 'Gabon',
      nameFr: 'Gabon',
      flag: '🇬🇦',
      currency: 'Franc CFA (BEAC)',
      currencyCode: 'XAF',
      dialCode: '+241',
      paymentMethods: [
        PaymentMethod(
          id: 'airtel_money_ga',
          name: 'Airtel Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers Airtel Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-airtel-money.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'airtel_ga_payment_1',
              accountNumber: '06 12 34 56',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Airtel Money',
              currency: 'XAF',
              minAmount: 1000,
              maxAmount: 500000,
            ),
          ],
        ),
      ],
    ),
    Country(
      code: 'CG',
      name: 'Congo',
      nameFr: 'Congo-Brazzaville',
      flag: '🇨🇬',
      currency: 'Franc CFA (BEAC)',
      currencyCode: 'XAF',
      dialCode: '+242',
      paymentMethods: [
        PaymentMethod(
          id: 'airtel_money_cg',
          name: 'Airtel Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers Airtel Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-airtel-money.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'airtel_cg_payment_1',
              accountNumber: '06 123 4567',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Airtel Money',
              currency: 'XAF',
              minAmount: 1000,
              maxAmount: 500000,
            ),
          ],
        ),
        PaymentMethod(
          id: 'mtn_momo_cg',
          name: 'MTN MoMo',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers MTN Mobile Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-momo.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'momo_cg_payment_1',
              accountNumber: '06 123 4567',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'MTN MoMo',
              currency: 'XAF',
              minAmount: 1000,
              maxAmount: 500000,
            ),
          ],
        ),
      ],
    ),
    Country(
      code: 'TD',
      name: 'Chad',
      nameFr: 'Tchad',
      flag: '🇹🇩',
      currency: 'Franc CFA (BEAC)',
      currencyCode: 'XAF',
      dialCode: '+235',
      paymentMethods: [
        PaymentMethod(
          id: 'airtel_money_td',
          name: 'Airtel Money',
          icon: '📱',
          type: PaymentMethodType.mobileMoney,
          description: 'Transfert vers Airtel Money',
          requiredFields: ['phone'],
          minAmount: 1000,
          maxAmount: 2000000,
          logo: 'assets/images/logo-airtel-money.png',
          paymentAccounts: [
            PaymentAccount(
              id: 'airtel_td_payment_1',
              accountNumber: '65 12 34 56',
              accountName: 'VOTRE ENTREPRISE SARL',
              bankName: 'Airtel Money',
              currency: 'XAF',
              minAmount: 1000,
              maxAmount: 500000,
            ),
          ],
        ),
      ],
    ),
  ];

  static final List<Country> rubCountries = [
    Country(
      code: 'RU',
      name: 'Russia',
      nameFr: 'Russie',
      flag: '🇷🇺',
      currency: 'Russian Ruble',
      currencyCode: 'RUB',
      dialCode: '+7',
      paymentMethods: russianPaymentMethods,
    ),
  ];

  // Zones monétaires
  static final List<CurrencyZone> currencyZones = [
    CurrencyZone(
      code: 'XOF',
      name: 'Franc CFA BCEAO',
      symbol: 'F CFA',
      countries: xofCountries,
    ),
    CurrencyZone(
      code: 'XAF',
      name: 'Franc CFA BEAC',
      symbol: 'F CFA',
      countries: xafCountries,
    ),
    CurrencyZone(
      code: 'RUB',
      name: 'Russian Ruble',
      symbol: '₽',
      countries: rubCountries,
    ),
  ];

  // Méthodes de paiement pour la Russie (envoi)
  static final List<PaymentMethod> russianPaymentMethods = [
    PaymentMethod(
      id: 'sberbank',
      name: 'Sberbank',
      icon: '🏦',
      type: PaymentMethodType.bankTransfer,
      description: 'Transfert depuis votre compte Sberbank',
      requiredFields: ['card_number'],
      minAmount: 1000,
      maxAmount: 1000000,
      logo: 'assets/images/logo-sber.png',
      paymentAccounts: [
        PaymentAccount(
          id: 'sber_ru_payment_1',
          accountNumber: '40817810500001234567',
          accountName: 'VOTRE ENTREPRISE SARL',
          bankName: 'Sberbank',
          iban: 'RU0200000000000000000000000000001',
          swiftCode: 'SABRRUMM',
          currency: 'RUB',
          minAmount: 1000,
          maxAmount: 500000,
          instructions:
              'Indiquez le numéro de transaction dans les notes de virement',
        ),
        PaymentAccount(
          id: 'sber_ru_payment_2',
          accountNumber: '40817810500009876543',
          accountName: 'VOTRE ENTREPRISE SARL',
          bankName: 'Sberbank',
          currency: 'RUB',
          minAmount: 500001,
          maxAmount: 1000000,
        ),
      ],
    ),
    PaymentMethod(
      id: 'tbank',
      name: 'T-Bank (Tinkoff)',
      icon: '🏦',
      type: PaymentMethodType.bankTransfer,
      description: 'Transfert depuis T-Bank',
      requiredFields: ['card_number'],
      minAmount: 1000,
      maxAmount: 1000000,
      logo: 'assets/images/logo-tinkoff.png',
      paymentAccounts: [
        PaymentAccount(
          id: 'tinkoff_ru_payment_1',
          accountNumber: '5536913850123456',
          accountName: 'VOTRE ENTREPRISE SARL',
          bankName: 'T-Bank (Tinkoff)',
          currency: 'RUB',
          minAmount: 1000,
          maxAmount: 300000,
        ),
      ],
    ),
    PaymentMethod(
      id: 'vtb',
      name: 'VTB Bank',
      icon: '🏦',
      type: PaymentMethodType.bankTransfer,
      description: 'Transfert depuis VTB',
      requiredFields: ['card_number'],
      minAmount: 1000,
      maxAmount: 1000000,
      logo: 'assets/images/logo-vtb.png',
      paymentAccounts: [
        PaymentAccount(
          id: 'vtb_ru_payment_1',
          accountNumber: '4272290012345678',
          accountName: 'VOTRE ENTREPRISE SARL',
          bankName: 'VTB Bank',
          currency: 'RUB',
          minAmount: 1000,
          maxAmount: 400000,
        ),
      ],
    ),
    PaymentMethod(
      id: 'alfabank',
      name: 'Alfa-Bank',
      icon: '🏦',
      type: PaymentMethodType.bankTransfer,
      description: 'Transfert depuis Alfa-Bank',
      requiredFields: ['card_number'],
      minAmount: 1000,
      maxAmount: 1000000,
      logo: 'assets/images/alfa-bank.png',
      paymentAccounts: [
        PaymentAccount(
          id: 'alfa_ru_payment_1',
          accountNumber: '4581234512345678',
          accountName: 'VOTRE ENTREPRISE SARL',
          bankName: 'Alfa-Bank',
          currency: 'RUB',
          minAmount: 1000,
          maxAmount: 350000,
        ),
      ],
    ),
    PaymentMethod(
      id: 'raiffeisen',
      name: 'Raiffeisen Bank',
      icon: '🏦',
      type: PaymentMethodType.bankTransfer,
      description: 'Transfert depuis Raiffeisen',
      requiredFields: ['card_number'],
      minAmount: 1000,
      maxAmount: 1000000,
      logo: 'assets/images/logo-raiffeisenbank.png',
      paymentAccounts: [
        PaymentAccount(
          id: 'raiff_ru_payment_1',
          accountNumber: '5189012345678901',
          accountName: 'VOTRE ENTREPRISE SARL',
          bankName: 'Raiffeisen Bank',
          currency: 'RUB',
          minAmount: 1000,
          maxAmount: 450000,
        ),
      ],
    ),
    PaymentMethod(
      id: 'card_mir',
      name: 'Carte MIR',
      icon: '💳',
      type: PaymentMethodType.card,
      description: 'Paiement par carte MIR',
      requiredFields: ['card_number', 'expiry', 'cvv'],
      minAmount: 500,
      maxAmount: 500000,
      logo: 'assets/images/logo-mir.png',
      paymentAccounts: [
        PaymentAccount(
          id: 'mir_ru_payment_1',
          accountNumber: '2200123456789012',
          accountName: 'VOTRE ENTREPRISE SARL',
          bankName: 'Système MIR',
          currency: 'RUB',
          minAmount: 500,
          maxAmount: 500000,
        ),
      ],
    ),
  ];

  // Méthode helper pour obtenir les pays par devise
  static List<Country> getCountriesByCurrency(String currencyCode) {
    if (currencyCode == 'XOF') {
      return xofCountries;
    } else if (currencyCode == 'XAF') {
      return xafCountries;
    } else if (currencyCode == 'RUB') {
      return rubCountries;
    }
    return [];
  }

  // Méthode helper pour obtenir un pays par son code
  static Country? getCountryByCode(String code) {
    final allCountries = [...xofCountries, ...xafCountries, ...rubCountries];
    try {
      return allCountries.firstWhere((country) => country.code == code);
    } catch (e) {
      return null;
    }
  }

  // Méthode helper pour obtenir les méthodes de paiement disponibles pour un pays
  static List<PaymentMethod> getPaymentMethodsForCountry(String countryCode) {
    final country = getCountryByCode(countryCode);
    if (country == null) return [];

    return country.paymentMethods
        .where((method) => method.canBeUsedForPayment)
        .toList();
  }

  // Méthode helper pour obtenir les méthodes de réception disponibles pour un pays
  static List<PaymentMethod> getReceiveMethodsForCountry(String countryCode) {
    final country = getCountryByCode(countryCode);
    if (country == null) return [];

    return country.paymentMethods
        .where((method) => method.canBeUsedForReception)
        .toList();
  }

  // Méthode helper pour obtenir une méthode par son ID
  static PaymentMethod? getMethodById(String methodId) {
    final allCountries = [...xofCountries, ...xafCountries, ...rubCountries];
    for (final country in allCountries) {
      try {
        return country.paymentMethods.firstWhere(
          (method) => method.id == methodId,
        );
      } catch (e) {
        continue;
      }
    }
    return null;
  }
}
