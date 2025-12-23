import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:rubipay/presentation/pages/auth/otp/otp_bloc.dart';

import 'core/routes/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_preference_service.dart';
import 'data/services/deep_link_service.dart';
import 'l10n/generated/app_localizations.dart';
import 'presentation/bloc/country/country_bloc.dart';
import 'presentation/bloc/exchange_rate/exchange_rate_bloc.dart';
import 'presentation/bloc/language/language_bloc.dart';
import 'presentation/bloc/language/language_event.dart';
import 'presentation/bloc/language/language_state.dart';
import 'presentation/bloc/payment_account/payment_account_bloc.dart';
import 'presentation/bloc/payment_method/payment_method_bloc.dart';
import 'presentation/bloc/quote/quote_bloc.dart';
import 'presentation/bloc/receive_method/receive_method_bloc.dart';
import 'presentation/bloc/theme/theme_bloc.dart';
import 'presentation/bloc/theme/theme_state.dart';
import 'presentation/bloc/transfer/transfer_bloc.dart';
import 'presentation/bloc/transfer_action/transfer_action_bloc.dart';
import 'presentation/bloc/user/user_bloc.dart';
import 'presentation/pages/auth/auth/auth_bloc.dart';
import 'presentation/pages/auth/auth/auth_event.dart';

class MyApp extends StatefulWidget {
  final ThemePreferencesService themePreferencesService;

  const MyApp({super.key, required this.themePreferencesService});
  static final navigatorKey = GlobalKey<NavigatorState>();

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final DeepLinkService _deepLinkService = DeepLinkService();
  @override
  void initState() {
    super.initState();
    _initDeepLinks();
  }

  /// Initialiser les deep links
  void _initDeepLinks() async {
    await _deepLinkService.init(
      onDeepLink: (route) {
        /// 👉 Navigate automatiquement avec GoRouter ou Navigator
        context.push(route.route, extra: route.params);
      },
    );
  }

  @override
  void dispose() {
    _deepLinkService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String? screen;
    OneSignal.Notifications.addClickListener((event) {
      final data = event.notification.additionalData;
      screen = data?['screen'];
      if (screen != null) {
        MyApp.navigatorKey.currentState?.pushNamed("/send-money");
      }
    });
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthBloc()..add(const AuthCheckRequested()),
        ),
        BlocProvider(create: (context) => OTPBloc()),
        BlocProvider(create: (context) => ExchangeRateBloc()),
        BlocProvider(create: (context) => TransferBloc()),
        BlocProvider(create: (context) => CountryBloc()),
        BlocProvider(create: (context) => PaymentAccountBloc()),
        BlocProvider(create: (context) => PaymentMethodBloc()),
        BlocProvider(create: (context) => ReceiveMethodBloc()),
        BlocProvider(create: (context) => QuoteBloc()),
        BlocProvider(create: (context) => TransferActionBloc()),
        BlocProvider(create: (context) => UserBloc()),

        BlocProvider(
          create: (context) =>
              ThemeBloc(widget.themePreferencesService)
                ..add(const ThemeLoaded()),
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
                  return MaterialApp.router(
                    debugShowCheckedModeBanner: false,
                    routerConfig: AppRouter.router,
                    title: 'RubiPAY',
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
