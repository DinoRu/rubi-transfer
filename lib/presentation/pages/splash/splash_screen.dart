import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:rubipay/l10n/generated/app_localizations.dart';

import '../../../core/routes/routes.dart';
import '../../../core/storage/secure_storage.dart';
import '../../bloc/user/user_bloc.dart';
import '../../bloc/user/user_event.dart';
import '../auth/auth/auth_bloc.dart';
import '../auth/auth/auth_state.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _particleController;
  late AnimationController _textController;

  late Animation<double> _logoFadeAnimation;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoRotationAnimation;
  late Animation<double> _textFadeAnimation;
  late Animation<Offset> _textSlideAnimation;

  final _storage = SecureStorage();
  String appVersion = "";

  @override
  void initState() {
    super.initState();

    _loadAppVersion();
    // Logo Animation Controller
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    // Particle Animation Controller
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();

    // Text Animation Controller
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    // Logo Animations
    _logoFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    _logoScaleAnimation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.7, curve: Curves.elasticOut),
      ),
    );

    _logoRotationAnimation = Tween<double>(begin: -0.5, end: 0.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
      ),
    );

    // Text Animations
    _textFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _textController, curve: Curves.easeIn));

    _textSlideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
          CurvedAnimation(parent: _textController, curve: Curves.easeOutCubic),
        );

    // Start animations
    _logoController.forward();
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) _textController.forward();
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _particleController.dispose();
    _textController.dispose();
    super.dispose();
  }

  Future<void> _loadAppVersion() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      appVersion = "${info.version}+${info.buildNumber}";
    });
  }

  Future<void> _handleNavigation(AuthState state) async {
    if (state is AuthAuthenticated) {
      // Utilisateur connecté → Aller à l'écran principal
      context.read<UserBloc>().add(UserLoadProfile());
      context.go(AppRoutes.main);
    } else if (state is AuthUnauthenticated) {
      // Vérifier si l'utilisateur s'est déjà connecté
      final hasLoggedInBefore = await _storage.hasLoggedInBefore();
      final savedPhone = await _storage.getUserPhone();
      final savedCountryCode = await _storage.getUserCountryCode();

      if (hasLoggedInBefore && savedPhone != null && savedCountryCode != null) {
        // Déconnexion manuelle → Pré-remplir le numéro
        final dialCode = _getDialCode(savedCountryCode);
        context.go(
          AppRoutes.phoneLogin,
          extra: {
            'initialCountryCode': savedCountryCode,
            'initialDialCode': dialCode,
            'initialPhone': savedPhone,
          },
        );
      } else {
        // Première fois → Sélection du pays
        context.go(AppRoutes.phoneLogin);
      }
    } else if (state is AuthError) {
      // Erreur → Aller à la connexion
      context.go(AppRoutes.phoneOTP);
    }
  }

  String _getDialCode(String countryCode) {
    const dialCodes = {
      'CI': '+225',
      'CM': '+237',
      'SN': '+221',
      'ML': '+223',
      'BF': '+226',
      'GN': '+224',
      'TG': '+228',
      'BJ': '+229',
      'NE': '+227',
      'CG': '+242',
      'GA': '+241',
      'TD': '+235',
      'RU': '+7',
    };
    return dialCodes[countryCode] ?? '+225';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) async {
        // Attendre la fin des animations avant de naviguer
        await Future.delayed(const Duration(milliseconds: 2500));
        if (mounted) {
          await _handleNavigation(state);
        }
      },
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFF2563EB),
                const Color(0xFF1D4ED8),
                const Color(0xFF1E40AF),
              ],
            ),
          ),
          child: Stack(
            children: [
              // Animated Background Particles
              ...List.generate(15, (index) => _buildParticle(index)),

              // Main Content
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Animated Logo
                    AnimatedBuilder(
                      animation: _logoController,
                      builder: (context, child) {
                        return Opacity(
                          opacity: _logoFadeAnimation.value,
                          child: Transform.scale(
                            scale: _logoScaleAnimation.value,
                            child: Transform.rotate(
                              angle: _logoRotationAnimation.value,
                              child: Container(
                                width: 160.w,
                                height: 160.w,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.white.withOpacity(0.2),
                                      blurRadius: 40,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                padding: EdgeInsets.all(20.w),
                                child: SvgPicture.asset(
                                  'assets/icons/rubi_transfer_logo.svg',
                                  width: 120.w,
                                  height: 120.w,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 40.h),

                    // Animated App Name
                    AnimatedBuilder(
                      animation: _textController,
                      builder: (context, child) {
                        return FadeTransition(
                          opacity: _textFadeAnimation,
                          child: SlideTransition(
                            position: _textSlideAnimation,
                            child: Column(
                              children: [
                                ShaderMask(
                                  shaderCallback: (bounds) => LinearGradient(
                                    colors: [
                                      Colors.white,
                                      Colors.white.withOpacity(0.9),
                                    ],
                                  ).createShader(bounds),
                                  child: Text(
                                    'RubiPAY',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayMedium
                                        ?.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: 1.2,
                                          shadows: [
                                            Shadow(
                                              color: Colors.black.withOpacity(
                                                0.3,
                                              ),
                                              offset: const Offset(0, 4),
                                              blurRadius: 10,
                                            ),
                                          ],
                                        ),
                                  ),
                                ),
                                SizedBox(height: 12.h),
                                Text(
                                  l10n.splashTagline,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(
                                        color: Colors.white.withOpacity(0.9),
                                        fontWeight: FontWeight.w400,
                                        letterSpacing: 0.5,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 80.h),

                    // Animated Loading Indicator
                    AnimatedBuilder(
                      animation: _textController,
                      builder: (context, child) {
                        return FadeTransition(
                          opacity: _textFadeAnimation,
                          child: Column(
                            children: [
                              SizedBox(
                                width: 50.w,
                                height: 50.w,
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white.withOpacity(0.8),
                                  ),
                                  strokeWidth: 3,
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                l10n.splashLoading,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: Colors.white.withOpacity(0.7),
                                      letterSpacing: 1.5,
                                    ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              // Version Number
              Positioned(
                bottom: 40.h,
                left: 0,
                right: 0,
                child: AnimatedBuilder(
                  animation: _textController,
                  builder: (context, child) {
                    return FadeTransition(
                      opacity: _textFadeAnimation,
                      child: Center(
                        child: Text(
                          l10n.splashVersion(appVersion),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Colors.white.withOpacity(0.5)),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildParticle(int index) {
    final random = index * 0.1;
    final size = 4.0 + (index % 3) * 2.0;
    final left = 30.0 + (index * 23.0) % 350;
    final top = 100.0 + (index * 47.0) % 700;

    return AnimatedBuilder(
      animation: _particleController,
      builder: (context, child) {
        final value = (_particleController.value + random) % 1.0;
        return Positioned(
          left: left,
          top: top + (value * 100 - 50),
          child: Opacity(
            opacity: (1 - value) * 0.3,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.5),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
