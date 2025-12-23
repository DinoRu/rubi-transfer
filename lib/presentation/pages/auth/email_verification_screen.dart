import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_theme.dart';
import 'auth/auth_bloc.dart';
import 'auth/auth_event.dart';
import 'auth/auth_state.dart';

class EmailVerificationScreen extends StatefulWidget {
  final String? token;
  final String? email;

  const EmailVerificationScreen({super.key, this.token, this.email});

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  bool _isVerifying = false;
  bool _canResend = true;
  int _countdown = 0;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();

    // Si un token est fourni, vérifier automatiquement
    if (widget.token != null && widget.token!.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _verifyEmail();
      });
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _verifyEmail() {
    if (widget.token == null || widget.token!.isEmpty) {
      _showErrorSnackBar('Token de vérification manquant');
      return;
    }

    setState(() => _isVerifying = true);

    context.read<AuthBloc>().add(
      AuthVerifyEmailRequested(token: widget.token!),
    );
  }

  void _resendVerification() {
    if (!_canResend) return;

    if (widget.email == null || widget.email!.isEmpty) {
      _showErrorSnackBar('Email manquant');
      return;
    }

    context.read<AuthBloc>().add(
      AuthResendVerificationRequested(email: widget.email!),
    );

    // Démarrer le countdown
    setState(() {
      _canResend = false;
      _countdown = 60;
    });

    _startCountdown();
  }

  void _startCountdown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _countdown > 0) {
        setState(() => _countdown--);
        _startCountdown();
      } else if (mounted) {
        setState(() => _canResend = true);
      }
    });
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.errorColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.successColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthOperationSuccess) {
          _showSuccessSnackBar(state.message);

          // Attendre un peu puis naviguer
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) {
              // Si l'utilisateur est maintenant authentifié, aller à l'accueil
              // Sinon, aller à la connexion
              final currentState = context.read<AuthBloc>().state;
              if (currentState is AuthAuthenticated) {
                context.go('/home');
              } else {
                context.go('/login');
              }
            }
          });
        } else if (state is AuthError) {
          setState(() => _isVerifying = false);
          _showErrorSnackBar(state.message);
        }
      },
      child: Scaffold(
        backgroundColor: isDark
            ? theme.scaffoldBackgroundColor
            : Colors.grey.shade50,
        body: SafeArea(
          child: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              final isLoading = state is AuthLoading || _isVerifying;

              return SingleChildScrollView(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 40.h),

                    // Animation de vérification
                    _buildVerificationAnimation(isDark, isLoading),

                    SizedBox(height: 40.h),

                    // Titre
                    _buildTitle(isDark),

                    SizedBox(height: 16.h),

                    // Description
                    _buildDescription(isDark),

                    SizedBox(height: 40.h),

                    // Bouton de vérification manuelle (si pas de token)
                    if (widget.token == null || widget.token!.isEmpty)
                      _buildManualVerificationInfo(isDark),

                    SizedBox(height: 24.h),

                    // Bouton de renvoi
                    _buildResendButton(isDark, isLoading),

                    SizedBox(height: 40.h),

                    // Lien vers la connexion
                    _buildLoginLink(isDark),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildVerificationAnimation(bool isDark, bool isLoading) {
    return Container(
      width: 150.w,
      height: 150.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: isLoading
              ? [
                  AppTheme.primaryColor.withOpacity(0.3),
                  AppTheme.primaryColor.withOpacity(0.1),
                ]
              : [
                  AppTheme.successColor.withOpacity(0.3),
                  AppTheme.successColor.withOpacity(0.1),
                ],
        ),
      ),
      child: Center(
        child: Container(
          width: 120.w,
          height: 120.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isDark ? Colors.grey.shade900 : Colors.white,
          ),
          child: isLoading
              ? RotationTransition(
                  turns: _animationController,
                  child: Icon(
                    Icons.refresh_rounded,
                    size: 60.sp,
                    color: AppTheme.primaryColor,
                  ),
                )
              : Icon(
                  Icons.mark_email_read_rounded,
                  size: 60.sp,
                  color: AppTheme.primaryColor,
                ),
        ),
      ),
    );
  }

  Widget _buildTitle(bool isDark) {
    return Text(
      widget.token != null
          ? 'Vérification en cours...'
          : 'Vérifiez votre email',
      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.bold,
        color: isDark ? Colors.white : AppTheme.textPrimaryColor,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildDescription(bool isDark) {
    final email = widget.email ?? '';

    return Text(
      widget.token != null
          ? 'Nous vérifions votre adresse email...'
          : 'Nous avons envoyé un email de vérification à\n$email\n\nVeuillez cliquer sur le lien dans l\'email pour activer votre compte.',
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
        color: isDark ? Colors.grey.shade400 : AppTheme.textSecondaryColor,
        height: 1.5,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildManualVerificationInfo(bool isDark) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(isDark ? 0.1 : 0.05),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: AppTheme.primaryColor,
            size: 24.sp,
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Text(
              'Consultez votre boîte mail et cliquez sur le lien de vérification.',
              style: TextStyle(
                color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResendButton(bool isDark, bool isLoading) {
    return Column(
      children: [
        Text(
          'Vous n\'avez pas reçu l\'email ?',
          style: TextStyle(
            color: isDark ? Colors.grey.shade400 : AppTheme.textSecondaryColor,
          ),
        ),
        SizedBox(height: 12.h),
        ElevatedButton(
          onPressed: _canResend && !isLoading ? _resendVerification : null,
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 56.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            elevation: 0,
            backgroundColor: _canResend
                ? null
                : (isDark ? Colors.grey.shade800 : Colors.grey.shade300),
          ),
          child: _canResend
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.send_rounded, size: 20.sp),
                    SizedBox(width: 8.w),
                    Text(
                      'Renvoyer l\'email',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                )
              : Text(
                  'Renvoyer dans ${_countdown}s',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.grey.shade600 : Colors.grey.shade600,
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildLoginLink(bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Déjà vérifié ? ',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: isDark ? Colors.grey.shade400 : AppTheme.textSecondaryColor,
          ),
        ),
        GestureDetector(
          onTap: () => context.go('/login'),
          child: Text(
            'Se connecter',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
