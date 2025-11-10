class AppConstants {
  // API
  static const String baseUrl = 'https://api.moneytransfer.com';
  static const String apiVersion = '/v1';
  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;

  // Currencies
  static const String rubCurrency = 'RUB';
  static const String xofCurrency = 'XOF';
  static const String xafCurrency = 'XAF';

  // Country Codes
  static const String russiaCode = 'RU';
  static const List<String> cfaCountries = [
    'BJ', 'BF', 'CI', 'GW', 'ML', 'NE', 'SN', 'TG', // XOF
    'CM', 'CF', 'TD', 'CG', 'GQ', 'GA', // XAF
  ];

  // Transaction Limits
  static const double minTransferAmount = 1000.0; // RUB
  static const double maxTransferAmount = 600000.0; // RUB
  static const double dailyLimit = 1500000.0; // RUB

  // Commission Rates
  static const double commissionRate = 0.015; // 1.5%
  static const double minCommission = 100.0; // RUB

  // Shared Preferences Keys
  static const String tokenKey = 'auth_token';
  static const String userIdKey = 'user_id';
  static const String userEmailKey = 'user_email';
  static const String languageKey = 'language';
  static const String themeKey = 'theme_mode';
  static const String biometricKey = 'biometric_enabled';
  static const String pinKey = 'pin_code';
  static const String onboardingKey = 'onboarding_completed';

  // Routes
  static const String splashRoute = '/';
  static const String onboardingRoute = '/onboarding';
  static const String loginRoute = '/login';
  static const String registerRoute = '/register';
  static const String verifyOtpRoute = '/verify-otp';
  static const String homeRoute = '/home';
  static const String sendMoneyRoute = '/send-money';
  static const String recipientRoute = '/recipient';
  static const String paymentMethodRoute = '/payment-method';
  static const String confirmTransactionRoute = '/confirm-transaction';
  static const String transactionSuccessRoute = '/transaction-success';
  static const String transactionHistoryRoute = '/transaction-history';
  static const String profileRoute = '/profile';
  static const String settingsRoute = '/settings';
  static const String supportRoute = '/support';
  static const String kycRoute = '/kyc';

  // Regex Patterns
  static final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static final RegExp phoneRegex = RegExp(r'^\+?[1-9]\d{1,14}$');
  static final RegExp cardNumberRegex = RegExp(r'^\d{16}$');

  // Animation Durations
  static const Duration shortDuration = Duration(milliseconds: 300);
  static const Duration mediumDuration = Duration(milliseconds: 500);
  static const Duration longDuration = Duration(milliseconds: 800);

  // Pagination
  static const int pageSize = 20;
  static const int maxPageSize = 100;
}

class ErrorMessages {
  static const String networkError = 'Erreur de connexion réseau';
  static const String serverError = 'Erreur serveur, veuillez réessayer';
  static const String unauthorizedError =
      'Session expirée, veuillez vous reconnecter';
  static const String invalidCredentials = 'Email ou mot de passe incorrect';
  static const String weakPassword =
      'Le mot de passe doit contenir au moins 8 caractères';
  static const String emailAlreadyExists = 'Cet email est déjà utilisé';
  static const String invalidEmail = 'Email invalide';
  static const String invalidPhone = 'Numéro de téléphone invalide';
  static const String insufficientBalance = 'Solde insuffisant';
  static const String transactionFailed = 'Transaction échouée';
  static const String invalidAmount = 'Montant invalide';
  static const String limitExceeded = 'Limite de transaction dépassée';
  static const String recipientNotFound = 'Destinataire introuvable';
  static const String kycRequired = 'Vérification d\'identité requise';
  static const String unknownError = 'Une erreur inconnue s\'est produite';
}

class SuccessMessages {
  static const String registrationSuccess = 'Inscription réussie';
  static const String loginSuccess = 'Connexion réussie';
  static const String transactionSuccess = 'Transaction effectuée avec succès';
  static const String recipientAdded = 'Destinataire ajouté';
  static const String profileUpdated = 'Profil mis à jour';
  static const String passwordChanged = 'Mot de passe modifié';
  static const String kycSubmitted = 'Documents soumis pour vérification';
}
