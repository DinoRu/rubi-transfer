import 'package:go_router/go_router.dart';

import '../../app.dart';
import '../../data/models/api_models.dart';
import '../../presentation/pages/auth/country_selection_screen.dart';
import '../../presentation/pages/auth/email_verification_screen.dart';
import '../../presentation/pages/auth/phone_screen.dart';

// NOUVEAUX IMPORTS - Flow Phone/PIN/OTP

// Fin nouveaux imports
import '../../presentation/pages/home/home_screen.dart';
import '../../presentation/pages/main/main_screen.dart';
import '../../presentation/pages/not_found_page.dart';
import '../../presentation/pages/onboarding/onboarding_screen.dart';
import '../../presentation/pages/profile/about_screen.dart';
import '../../presentation/pages/profile/help_support_screen.dart';
import '../../presentation/pages/profile/personal_info_screen.dart';
import '../../presentation/pages/profile/profile_screen.dart';
import '../../presentation/pages/profile/security_screen.dart';
import '../../presentation/pages/profile/support_screen.dart';
import '../../presentation/pages/splash/splash_screen.dart';
import '../../presentation/pages/transfer/confirmation_transfer_screen.dart';
import '../../presentation/pages/transfer/country_selector_screen.dart';
import '../../presentation/pages/transfer/payment_method_selector_screen.dart';
import '../../presentation/pages/transfer/recipient_screen.dart';
import '../../presentation/pages/transfer/send_transfer_screen.dart';
import '../../presentation/pages/transfer/transaction_history_screen.dart';
import '../../presentation/pages/transfer/transfer_success_screen.dart';
import '../../widgets/webview_screen.dart';
import '../navigation/payment_method_args.dart';
import 'routes.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: MyApp.navigatorKey,
    initialLocation: AppRoutes.splash,
    routes: [
      // ==================== Splash & Onboarding ====================
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      // ==================== Authentification par téléphone (NOUVEAU) ====================

      // Écran 1 : Sélection du pays
      GoRoute(
        path: AppRoutes.countrySelection,
        name: 'phone-country-selection',
        builder: (context, state) => const PhoneCountrySelectionScreen(),
      ),

      // ==================== Email & Password ====================
      GoRoute(
        path: AppRoutes.verifyEmail,
        name: 'verify-email',
        builder: (context, state) {
          final token = state.uri.queryParameters['token'];
          final email = state.uri.queryParameters['email'];
          return EmailVerificationScreen(token: token, email: email);
        },
      ),

      GoRoute(
        path: AppRoutes.phoneLogin,
        name: 'phone-screen',
        builder: (context, state) {
          final extra = state.extra as Map<String, String>?;

          return PhoneScreen(
            initialCountryCode: extra?['initialCountryCode'],
            initialDialCode: extra?['initialDialCode'],
            initialPhone: extra?['initialPhone'],
          );
        },
      ),

      // ==================== Main App ====================
      GoRoute(
        path: AppRoutes.main,
        name: 'main',
        builder: (context, state) {
          final tab =
              int.tryParse(state.uri.queryParameters['tab'] ?? '0') ?? 0;
          return MainScreen(initialTab: tab);
        },
      ),

      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        builder: (context, state) => HomeScreen(onNavigateToTab: (index) {}),
      ),

      // ==================== Transfert ====================
      GoRoute(
        path: AppRoutes.sendMoney,
        name: 'send-money',
        builder: (context, state) => const SendMoneyScreen(),
      ),

      GoRoute(
        path: AppRoutes.history,
        name: 'history',
        builder: (context, state) => const TransactionHistoryScreen(),
      ),

      GoRoute(
        path: AppRoutes.countrySelector,
        name: 'country-selector',
        builder: (context, state) => CountrySelectorScreen(
          currencyCode: state.uri.queryParameters['currencyCode'] ?? 'XOF',
        ),
      ),

      GoRoute(
        path: AppRoutes.recipientDetails,
        name: 'recipient-details',
        builder: (context, state) =>
            RecipientDetailsScreen(quote: state.extra as TransferQuoteResponse),
      ),

      GoRoute(
        path: AppRoutes.paymentMethod,
        name: 'payment-method',
        builder: (context, state) => PaymentMethodSelectorScreen(
          paymentData: state.extra as PaymentMethodScreenArgs,
        ),
      ),

      GoRoute(
        path: AppRoutes.confirmation,
        name: 'confirmation',
        builder: (context, state) {
          final data = state.extra as Map;
          return ConfirmationScreen(
            transfer: data['transfer'],
            paymentAccount: data['paymentAccount'],
          );
        },
      ),

      GoRoute(
        path: AppRoutes.success,
        name: 'success',
        builder: (context, state) =>
            TransferSuccessScreen(transfer: state.extra as Transfer),
      ),

      // ==================== Profil ====================
      GoRoute(
        path: AppRoutes.profile,
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),

      GoRoute(
        path: AppRoutes.personalInfo,
        name: 'personal-info',
        builder: (context, state) => const PersonalInformationScreen(),
      ),

      GoRoute(
        path: AppRoutes.security,
        name: 'security',
        builder: (context, state) => const SecurityScreen(),
      ),

      GoRoute(
        path: AppRoutes.helper,
        name: 'helper',
        builder: (context, state) => const FAQScreen(),
      ),

      GoRoute(
        path: AppRoutes.support,
        name: 'support',
        builder: (context, state) => const SupportScreen(),
      ),

      GoRoute(
        path: AppRoutes.about,
        name: 'about',
        builder: (context, state) => const AboutScreen(),
      ),

      // ==================== Autres ====================
      GoRoute(
        path: AppRoutes.countrySelector,
        builder: (context, state) => CountrySelectorScreen(
          currencyCode: state.uri.queryParameters['currencyCode'] ?? 'XOF',
        ),
      ),

      GoRoute(
        path: AppRoutes.webview,
        name: 'webview',
        builder: (context, state) {
          final args = state.extra as WebViewArgs;
          return WebViewScreen(url: args.url, title: args.title);
        },
      ),
    ],
    errorBuilder: (context, state) => const NotFoundScreen(),
  );
}
