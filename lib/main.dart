import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:rubbi_transfer_app/core/data/country_data.dart';
import 'package:rubbi_transfer_app/core/theme/app_theme.dart';
import 'package:rubbi_transfer_app/presentation/bloc/language/language_state.dart';
import 'package:rubbi_transfer_app/presentation/pages/auth/signup_screen.dart';
import 'package:rubbi_transfer_app/presentation/pages/home/home_screen.dart';
import 'package:rubbi_transfer_app/presentation/pages/main/main_screen.dart';
import 'package:rubbi_transfer_app/presentation/pages/onboarding/onboarding_screen.dart';
import 'package:rubbi_transfer_app/presentation/pages/profile/profile_screen.dart';
import 'package:rubbi_transfer_app/presentation/pages/splash/splash_screen.dart';
import 'package:rubbi_transfer_app/presentation/pages/transfer/confirmation_transfer_screen.dart';
import 'package:rubbi_transfer_app/presentation/pages/transfer/country_selector_screen.dart';
import 'package:rubbi_transfer_app/presentation/pages/transfer/payment_method_selector_screen.dart';
import 'package:rubbi_transfer_app/presentation/pages/transfer/recipient_screen.dart';
import 'package:rubbi_transfer_app/presentation/pages/transfer/send_transfer_screen.dart';
import 'package:rubbi_transfer_app/presentation/pages/transfer/transaction_history_screen.dart';
import 'package:rubbi_transfer_app/presentation/pages/transfer/transfer_success_screen.dart';

import 'core/theme/theme_preference_service.dart';
import 'l10n/generated/app_localizations.dart';
import 'presentation/bloc/language/language_bloc.dart';
import 'presentation/bloc/language/language_event.dart';
import 'presentation/bloc/theme/theme_bloc.dart';
import 'presentation/bloc/theme/theme_state.dart';
import 'presentation/pages/auth/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting('fr_FR', '');

  // Initialiser le service de préférences de thème
  final themePreferencesService = await ThemePreferencesService.getInstance();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(MyApp(themePreferencesService: themePreferencesService));
}

class MyApp extends StatelessWidget {
  final ThemePreferencesService themePreferencesService;
  const MyApp({super.key, required this.themePreferencesService});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              ThemeBloc(themePreferencesService)..add(const ThemeLoaded()),
        ),
        BlocProvider(
          create: (context) => LanguageBloc()..add(const LoadLanguage()),
        ),
      ],
      child: BlocBuilder<LanguageBloc, LanguageState>(
        builder: (context, languageState) {
          return BlocBuilder<ThemeBloc, ThemeState>(
            builder: (context, state) {
              return ScreenUtilInit(
                designSize: const Size(375, 812),
                minTextAdapt: true,
                splitScreenMode: true,
                builder: (context, child) {
                  return MaterialApp(
                    debugShowCheckedModeBanner: false,
                    title: 'RubiTransfer',
                    theme: AppTheme.lightTheme,
                    darkTheme: AppTheme.darkTheme,
                    themeMode: state.themeMode,

                    // Configuration de la langue
                    locale: languageState.locale,
                    supportedLocales: const [
                      LanguageState.frenchLocale,
                      LanguageState.englishLocale,
                      LanguageState.russianLocale,
                    ],

                    localizationsDelegates: const [
                      AppLocalizations.delegate,
                      GlobalMaterialLocalizations.delegate,
                      GlobalWidgetsLocalizations.delegate,
                      GlobalCupertinoLocalizations.delegate,
                    ],
                    // Initial Route
                    initialRoute: '/',
                    // Routes
                    routes: {
                      // Splash & Onboarding
                      '/': (context) => const SplashScreen(),
                      '/onboarding': (context) => const OnboardingScreen(),

                      // Auth
                      '/login': (context) => const LoginScreen(),
                      '/signup': (context) => const RegistrationScreen(),
                      '/main': (context) => const MainScreen(),

                      // Main App
                      '/home': (context) =>
                          HomeScreen(onNavigateToTab: (index) {}),

                      // Transfer Flow
                      '/send-money': (context) => const SendMoneyScreen(),

                      // History
                      '/history': (context) => const TransactionHistoryScreen(),

                      // Profile
                      '/profile': (context) => const ProfileScreen(),
                    },

                    // Generate Route for dynamic routes with arguments
                    onGenerateRoute: (settings) {
                      switch (settings.name) {
                        // Country Selector
                        case '/country-selector':
                          final args =
                              settings.arguments as Map<String, dynamic>?;
                          return MaterialPageRoute(
                            builder: (context) => CountrySelectorScreen(
                              currencyCode: args?['currencyCode'] ?? 'XOF',
                            ),
                          );

                        // Recipient Details
                        case '/recipient-details':
                          final args =
                              settings.arguments as Map<String, dynamic>?;
                          return MaterialPageRoute(
                            builder: (context) => RecipientDetailsScreen(
                              sourceCurrency: args?['sourceCurrency'] ?? 'RUB',
                              currencyCode: args?['currencyCode'] ?? 'XOF',
                              sendAmount: args?['sendAmount'] ?? 0.0,
                              totalAmount: args?['totalAmount'] ?? 0.0,
                              receiveAmount: args?['receiveAmount'] ?? 0.0,
                              fees: args?['fees'] ?? 0.0,
                              exchangeRate: args?['exchangeRate'] ?? 0.0,
                            ),
                          );

                        // Payment Method Selector
                        case '/payment-method':
                          final args =
                              settings.arguments as Map<String, dynamic>?;
                          return MaterialPageRoute(
                            builder: (context) => PaymentMethodSelectorScreen(
                              sendAmount: args?['sendAmount'] ?? 0.0,
                              totalAmount: args?['totalAmount'] ?? 0.0,
                              sourceCurrency: args?['sourceCurrency'] ?? 'RUB',
                              country:
                                  args?['country'] ??
                                  CountryData.xofCountries[0],
                              recipientName: args?['recipientName'] ?? '',
                              recipientPhone: args?['recipientPhone'] ?? '',
                              fees: args?['fees'] ?? 0.0,
                              exchangeRate: args?['exchangeRate'] ?? 0.0,
                              receiveCurrency:
                                  args?['receiveCurrency'] ?? 'XOF',
                              receiveAmount: args?['receiveAmount'] ?? 0.0,
                              receiveMethod:
                                  args?['receiveMethod'] ??
                                  PaymentMethod(
                                    id: 'orange_money_ci',
                                    name: 'Orange Money',
                                    icon: '📱',
                                    type: PaymentMethodType.mobileMoney,
                                    description:
                                        'Transfert instantané vers Orange Money',
                                    requiredFields: ['phone'],
                                    minAmount: 1000,
                                    maxAmount: 2000000,
                                    logo:
                                        'assets/images/payment_methods/orange_money.png',
                                  ),
                            ),
                          );

                        // Confirmation Screen
                        case '/confirmation':
                          final args =
                              settings.arguments as Map<String, dynamic>;
                          return MaterialPageRoute(
                            builder: (context) => ConfirmationScreen(
                              sendAmount: args['sendAmount'] ?? 10000.0,
                              sendCurrency: args['sendCurrency'] ?? 'RUB',
                              receiveAmount: args['receiveAmount'] ?? 325000.0,
                              receiveCurrency: args['receiveCurrency'] ?? 'XOF',
                              recipientCountry:
                                  args['recipientCountry'] ??
                                  CountryData.xofCountries[0],
                              recipientName: args['recipientName'] ?? 'Jean',
                              recipientPhone:
                                  args['recipientPhone'] ??
                                  '+225 07 07 07 07 07',
                              recipientMethod:
                                  args['recipientMethod'] ??
                                  PaymentMethod(
                                    id: 'orange_money_ci',
                                    name: 'Orange Money',
                                    icon: '📱',
                                    type: PaymentMethodType.mobileMoney,
                                    description:
                                        'Transfert instantané vers Orange Money',
                                    requiredFields: ['phone'],
                                    minAmount: 1000,
                                    maxAmount: 2000000,
                                    logo:
                                        'assets/images/payment_methods/orange_money.png',
                                  ),
                              senderMethod:
                                  args['senderMethod'] ??
                                  PaymentMethod(
                                    id: 'sberbank',
                                    name: 'Sberbank',
                                    icon: '🏦',
                                    type: PaymentMethodType.bankTransfer,
                                    description:
                                        'Transfert depuis votre compte Sberbank',
                                    requiredFields: ['card_number'],
                                    minAmount: 1000,
                                    maxAmount: 1000000,
                                  ),
                              exchangeRate: args['exchangeRate'] ?? '6.7',
                              fees: args['fees'] ?? 2.5,
                              totalAmount: args['totalAmount'] ?? 10002.5,
                            ),
                          );

                        // Success Screen
                        case '/success':
                          final args =
                              settings.arguments as Map<String, dynamic>;
                          return MaterialPageRoute(
                            builder: (context) => TransferSuccessScreen(
                              transactionId: args['transactionId'],
                              sendAmount: args['sendAmount'],
                              sendCurrency: args['sendCurrency'],
                              receiveAmount: args['receiveAmount'],
                              receiveCurrency: args['receiveCurrency'],
                              recipientName: args['recipientName'],
                              recipientPhone: args['recipientPhone'],
                              recipientCountry: args['recipientCountry'],
                              recipientMethod: args['recipientMethod'],
                              estimatedTime: args['estimatedTime'],
                            ),
                          );

                        // Default: 404 Page
                        default:
                          return MaterialPageRoute(
                            builder: (context) => const NotFoundScreen(),
                          );
                      }
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

// 404 Not Found Screen
class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page non trouvée')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 80,
              color: AppTheme.textTertiaryColor,
            ),
            const SizedBox(height: 16),
            Text(
              '404',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                fontWeight: FontWeight.w900,
                color: AppTheme.textSecondaryColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Page non trouvée',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppTheme.textSecondaryColor,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                '/home',
                (route) => false,
              ),
              icon: const Icon(Icons.home_rounded),
              label: const Text('Retour à l\'accueil'),
            ),
          ],
        ),
      ),
    );
  }
}
