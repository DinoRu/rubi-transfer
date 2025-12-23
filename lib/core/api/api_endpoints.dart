/// API Endpoints Constants
///
/// Tous les endpoints de l'API RubiTransfer
library;

class ApiEndpoints {
  ApiEndpoints._();

  static const String api = "/v1";

  // ==================== Auth ====================

  static const String auth = '$api/auth';
  static const String login = '$auth/login';
  static const String register = '$auth/register';
  static const String logout = '$auth/logout';
  static const String refreshToken = '$auth/refresh';
  static const String changePassword = '$auth/change-password';
  static const String resetPassword = '$auth/password-reset/request';
  static const String confirmPassword = '$auth/password-reset/confirm';
  static const String verifyEmail = '$auth/verify-email';
  static const String resendVerification = '$auth/resend-verification';
  static const String me = '$auth/me';

  // ===================== OTP ================================
  static const String otp = '$api/otp';
  static const String sendOTP = '$otp/send';
  static const String verifyOTP = '$otp/verify';
  static const String resendOTP = '$otp/resend';

  // ==================== Currencies ====================

  static const String currencies = '$api/currencies';

  static String currencyByCode(String code) =>
      '$currencies/${code.toUpperCase()}';

  // ==================== Exchange Rates ====================

  static const String exchangeRates = '$api/exchange-rates';
  static const String currentRate = '$exchangeRates/current';
  static const String calculateExchange = '$exchangeRates/calculate';
  static const String rateHistory = '$exchangeRates/history';

  // ==================== Countries ====================

  static const String countries = '$api/countries';
  static const String sendFromCountries = '$countries/send-from';
  static const String sendToCountries = '$countries/send-to';

  static String countriesByCurrency(String currencyCode) =>
      '$countries/currency/${currencyCode.toUpperCase()}';

  static String countryByCode(String code) =>
      '$countries/${code.toUpperCase()}';

  // ==================== Transfers ====================

  static const String transfers = '$api/transfers';
  static const String transferQuote = '$transfers/quote';
  static const String transferStats = '$transfers/stats';

  static String transferById(String id) => '$transfers/$id';
  static String transferStatus(String id) => '$transfers/$id/status';
  static String transferMarkAsPay(String id) => '$transfers/$id/client-paid';
  static String cancelTransfer(String id) => '$transfers/$id/cancel';

  // ==================== Payment Methods ====================

  static const String paymentMethods = '$api/payment-methods';

  static String paymentMethodById(int id) => '$paymentMethods/$id';
  static String paymentMethodByMethodId(String methodId) =>
      '$paymentMethods/by-method-id/$methodId';
  static String paymentMethodsByCountry(String countryCode) =>
      '$paymentMethods/by-country/${countryCode.toUpperCase()}';
  static String paymentMethodsByType(String type) =>
      '$paymentMethods/by-type/$type';

  // ==================== Payment Accounts ====================

  static const String paymentAccounts = '$api/payment-accounts';
  static const String accountForTransfer = '$paymentAccounts/for-transfer';

  static String paymentAccountById(int id) => '$paymentAccounts/$id';
  static String paymentAccountByAccountId(String accountId) =>
      '$paymentAccounts/by-account-id/$accountId';
  static String paymentAccountsByMethod(int methodId) =>
      '$paymentAccounts/by-method/$methodId';
  static String paymentAccountsByCurrency(String currencyCode) =>
      '$paymentAccounts/by-currency/${currencyCode.toUpperCase()}';
  static String paymentAccountBalance(String currencyCode) =>
      '$paymentAccounts/balance/${currencyCode.toUpperCase()}';

  // ==================== Users ====================

  static const String users = '$api/users';
  static const String userMe = '$users/me';
  static const String userMeStats = '$users/me/stats';
  static const String userVerification = '$users/verification';
  static const String userDocuments = '$users/documents';

  // ==================== Notifications ====================

  static const String notifications = '$api/notifications';
  static const String notificationSettings = '$notifications/settings';

  static String markNotificationRead(int id) => '$notifications/$id/read';
  static String deleteNotification(int id) => '$notifications/$id';
}
