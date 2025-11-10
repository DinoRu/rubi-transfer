import 'package:equatable/equatable.dart';

class Recipient extends Equatable {
  final String id;
  final String userId;
  final String firstName;
  final String lastName;
  final String? phoneNumber;
  final String? email;
  final String countryCode;
  final String currency;
  final RecipientMethod receivingMethod;
  final String? bankName;
  final String? accountNumber;
  final String? cardNumber;
  final String? walletId;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const Recipient({
    required this.id,
    required this.userId,
    required this.firstName,
    required this.lastName,
    this.phoneNumber,
    this.email,
    required this.countryCode,
    required this.currency,
    required this.receivingMethod,
    this.bankName,
    this.accountNumber,
    this.cardNumber,
    this.walletId,
    required this.isFavorite,
    required this.createdAt,
    this.updatedAt,
  });

  String get fullName => '$firstName $lastName';

  String get maskedAccountNumber {
    if (accountNumber != null && accountNumber!.length > 4) {
      final last4 = accountNumber!.substring(accountNumber!.length - 4);
      return '****$last4';
    }
    return accountNumber ?? '';
  }

  String get maskedCardNumber {
    if (cardNumber != null && cardNumber!.length >= 16) {
      final last4 = cardNumber!.substring(cardNumber!.length - 4);
      return '****  ****  ****  $last4';
    }
    return cardNumber ?? '';
  }

  Recipient copyWith({
    String? id,
    String? userId,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? email,
    String? countryCode,
    String? currency,
    RecipientMethod? receivingMethod,
    String? bankName,
    String? accountNumber,
    String? cardNumber,
    String? walletId,
    bool? isFavorite,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Recipient(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      countryCode: countryCode ?? this.countryCode,
      currency: currency ?? this.currency,
      receivingMethod: receivingMethod ?? this.receivingMethod,
      bankName: bankName ?? this.bankName,
      accountNumber: accountNumber ?? this.accountNumber,
      cardNumber: cardNumber ?? this.cardNumber,
      walletId: walletId ?? this.walletId,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    firstName,
    lastName,
    phoneNumber,
    email,
    countryCode,
    currency,
    receivingMethod,
    bankName,
    accountNumber,
    cardNumber,
    walletId,
    isFavorite,
    createdAt,
    updatedAt,
  ];
}

enum RecipientMethod { bankAccount, bankCard, mobileWallet, cashPickup }

extension RecipientMethodExtension on RecipientMethod {
  String get displayName {
    switch (this) {
      case RecipientMethod.bankAccount:
        return 'Compte bancaire';
      case RecipientMethod.bankCard:
        return 'Carte bancaire';
      case RecipientMethod.mobileWallet:
        return 'Portefeuille mobile';
      case RecipientMethod.cashPickup:
        return 'Retrait en espèces';
    }
  }

  String get iconName {
    switch (this) {
      case RecipientMethod.bankAccount:
        return 'account_balance';
      case RecipientMethod.bankCard:
        return 'credit_card';
      case RecipientMethod.mobileWallet:
        return 'account_balance_wallet';
      case RecipientMethod.cashPickup:
        return 'payments';
    }
  }
}
