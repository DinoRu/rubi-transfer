import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String? phoneNumber;
  final String? photoUrl;
  final String? countryCode;
  final bool isEmailVerified;
  final bool isPhoneVerified;
  final KYCStatus kycStatus;
  final double balance;
  final String currency;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const User({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.phoneNumber,
    this.photoUrl,
    this.countryCode,
    required this.isEmailVerified,
    required this.isPhoneVerified,
    required this.kycStatus,
    required this.balance,
    required this.currency,
    required this.createdAt,
    this.updatedAt,
  });

  String get fullName => '$firstName $lastName';

  User copyWith({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? photoUrl,
    String? countryCode,
    bool? isEmailVerified,
    bool? isPhoneVerified,
    KYCStatus? kycStatus,
    double? balance,
    String? currency,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      photoUrl: photoUrl ?? this.photoUrl,
      countryCode: countryCode ?? this.countryCode,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
      kycStatus: kycStatus ?? this.kycStatus,
      balance: balance ?? this.balance,
      currency: currency ?? this.currency,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    email,
    firstName,
    lastName,
    phoneNumber,
    photoUrl,
    countryCode,
    isEmailVerified,
    isPhoneVerified,
    kycStatus,
    balance,
    currency,
    createdAt,
    updatedAt,
  ];
}

enum KYCStatus { notStarted, pending, approved, rejected, expired }
