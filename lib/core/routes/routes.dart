/// Routes de l'application
class AppRoutes {
  // ==================== Splash & Onboarding ====================
  static const String splash = '/';
  static const String onboarding = '/onboarding';

  // ==================== Authentification classique ====================
  static const String login = '/login';
  static const String signup = '/signup';

  // ==================== Authentification par téléphone (NOUVEAU) ====================
  static const String countrySelection = '/country-selection';
  static const String phoneOTP = '/phone-otp';
  static const String otpVerification = '/auth/otp-verification';
  static const String identityInput = '/auth/identity-input';
  static const String emailInput = '/auth/email-input';
  static const String pinCreation = '/auth/pin-creation';
  static const String phoneLogin = '/auth/phone-screen';
  static const String pinReset = '/auth/pin-reset';

  // ================= OTP Auth endpoints =============================
  static const String sendOTP = '/otp/send';
  static const String verifyOTP = '/otp/verify';
  static const String resendOTP = '/otp/resend';

  // ==================== Email & Password =============================
  static const String verifyEmail = '/verify-email';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';

  // ==================== Main App ====================
  static const String main = '/main';
  static const String home = '/home';

  // ==================== Transfert ====================
  static const String sendMoney = '/send-money';
  static const String history = '/history';
  static const String countrySelector = '/country-selector';
  static const String recipientDetails = '/recipient-details';
  static const String paymentMethod = '/payment-method';
  static const String confirmation = '/confirmation';
  static const String success = '/success';

  // ==================== Profil ====================
  static const String profile = '/profile';
  static const String personalInfo = '/profile/personal-info';
  static const String security = '/profile/security';
  static const String helper = '/profile/help';
  static const String support = '/profile/support';
  static const String about = '/profile/about';

  // ==================== Autres ====================
  static const String country = '/country';
  static const String webview = '/webview';

  // ==================== Helpers ====================

  /// Construire une URL avec paramètres de requête
  static String withQueryParams(String route, Map<String, String> params) {
    final uri = Uri(path: route, queryParameters: params);
    return uri.toString();
  }

  /// Construire l'URL du main avec un onglet spécifique
  static String mainWithTab(int tab) => withQueryParams(main, {'tab': '$tab'});

  /// Construire l'URL de vérification email
  static String verifyEmailWithToken(String? token, String? email) {
    final params = <String, String>{};
    if (token != null) params['token'] = token;
    if (email != null) params['email'] = email;
    return withQueryParams(verifyEmail, params);
  }

  /// Construire l'URL de reset password
  static String resetPasswordWithToken(String token) {
    return withQueryParams(resetPassword, {'token': token});
  }
}
