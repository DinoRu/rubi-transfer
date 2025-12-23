import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/api_models.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/phone_input_formatter.dart';
import '../../bloc/country/country_bloc.dart';
import '../../bloc/country/country_event.dart';
import '../../bloc/country/country_state.dart';
import 'auth/auth_bloc.dart';
import 'auth/auth_event.dart';
import 'auth/auth_state.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _searchController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _acceptTerms = false;
  final bool _isLoading = false;
  Country? _selectedCountry;

  List<Country> _filteredCountries = [];
  List<Country> _allCountries = [];

  // Password strength
  double _passwordStrength = 0.0;
  String _passwordStrengthText = '';
  Color _passwordStrengthColor = Colors.grey;

  @override
  void initState() {
    super.initState();
    _loadCountries();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _loadCountries() {
    context.read<CountryBloc>().add(CountryLoadAll());
  }

  void _calculatePasswordStrength(String password) {
    double strength = 0.0;
    String text = '';
    Color color = Colors.grey;

    if (password.isEmpty) {
      strength = 0.0;
      text = '';
      color = Colors.grey;
    } else if (password.length < 6) {
      strength = 0.25;
      text = AppLocalizations.of(context)!.veryWeak;
      color = AppTheme.errorColor;
    } else if (password.length < 8) {
      strength = 0.5;
      text = AppLocalizations.of(context)!.weak;
      color = Colors.orange;
    } else {
      strength = 0.75;
      text = AppLocalizations.of(context)!.medium;
      color = Colors.yellow.shade700;

      // Check for uppercase
      if (password.contains(RegExp(r'[A-Z]'))) strength += 0.05;
      // Check for numbers
      if (password.contains(RegExp(r'[0-9]'))) strength += 0.05;
      // Check for special characters
      if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
        strength += 0.05;
      }

      if (strength >= 0.9) {
        text = AppLocalizations.of(context)!.strong;
        color = AppTheme.successColor;
      } else if (strength >= 0.75) {
        text = AppLocalizations.of(context)!.good;
        color = Colors.lightGreen;
      }
    }

    setState(() {
      _passwordStrength = strength.clamp(0.0, 1.0);
      _passwordStrengthText = text;
      _passwordStrengthColor = color;
    });
  }

  Future<void> _selectCountry() async {
    final country = await showModalBottomSheet<Country>(
      context: context,
      isScrollControlled: true,
      //   backgroundColor: Colors.transparent,
      builder: (context) => _buildCountrySelector(),
    );

    if (country != null) {
      setState(() {
        _selectedCountry = country;
        _phoneController.text = '';
        // Focus on phone input after selection
        Future.delayed(const Duration(milliseconds: 100), () {
          if (mounted) {
            FocusScope.of(context).requestFocus(FocusNode());
          }
        });
      });
    }
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!_acceptTerms) {
      _showErrorSnackBar(AppLocalizations.of(context)!.acceptTerms);
      return;
    }

    if (_selectedCountry == null) {
      _showErrorSnackBar('Veuillez sélectionner votre pays');
      return;
    }

    try {
      // Construire le numéro de téléphone complet avec préfixe
      final phoneNumber = _buildCompletePhoneNumber();

      // Dispatcher l'événement d'inscription au BLoC
      context.read<AuthBloc>().add(
        AuthRegisterRequested(
          email: _emailController.text.trim(),
          password: _passwordController.text,
          fullName: _fullNameController.text.trim(),
          phone: phoneNumber,
          preferredLanguage: Localizations.localeOf(context).languageCode,
        ),
      );
    } catch (e) {
      _showErrorSnackBar('Erreur lors de l\'inscription: $e');
    }
  }

  /// Construit le numéro de téléphone complet au format: +XXX XX XX XX XX
  String _buildCompletePhoneNumber() {
    if (_selectedCountry == null) {
      throw Exception('Pays non sélectionné');
    }

    // Retirer tous les espaces du numéro saisi
    final cleanNumber = _phoneController.text.replaceAll(' ', '');

    // Construire le numéro complet avec le code pays
    // Format: +229 07 98 90 38
    final completeNumber = '${_selectedCountry!.phoneCode} $cleanNumber';

    return completeNumber;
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

  void _showSuccessDialog() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: AppTheme.successColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_circle_rounded,
                size: 64.sp,
                color: AppTheme.successColor,
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              l10n.registrationSuccess,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12.h),
            Text(
              l10n.registrationSuccessMessage,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondaryColor,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            ElevatedButton(
              onPressed: () {
                context.pop(); // Close dialog
                context.pop(); // Go back to login
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: const Text('Se connecter'),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToLogin() {
    context.go(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          // 🔄 Navigation vers EmailVerificationScreen
          context.go(
            '/verify-email?email=${Uri.encodeComponent(state.user.email ?? "diarra.msa@gmail.com")}',
          );
        } else if (state is AuthError) {
          // Afficher l'erreur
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
              final isLoading = state is AuthLoading;
              return CustomScrollView(
                slivers: [
                  // Content
                  SliverPadding(
                    padding: EdgeInsets.all(24.w),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        _buildHeader(context, isDark),
                        SizedBox(height: 40.h),
                        _buildForm(l10n, isDark),
                        SizedBox(height: 24.h),
                        _buildTermsCheckbox(isDark),
                        SizedBox(height: 32.h),
                        _buildRegisterButton(isLoading, l10n),
                        SizedBox(height: 24.h),
                        _buildLoginLink(l10n),
                        SizedBox(height: 40.h),
                      ]),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Logo
        Center(
          child: Container(
            width: 80.w,
            height: 80.w,
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(50.r),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.primary.withOpacity(isDark ? 0.2 : 0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: SvgPicture.asset(
              'assets/icons/rubi_transfer_logo.svg',
              width: 120.w,
              height: 120.w,
            ),
          ),
        ),
        SizedBox(height: 24.h),
        // Title
        Center(
          child: Text(
            l10n.createAccount,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : AppTheme.textPrimaryColor,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 8.h),

        // Subtitle
        Center(
          child: Text(
            l10n.joinRubiTransfer,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: isDark
                  ? Colors.grey.shade400
                  : textTheme.bodyMedium?.color,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildForm(AppLocalizations l10n, bool isDark) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Full Name
          _buildLabel(l10n.fullName, isDark),
          SizedBox(height: 8.h),
          _buildFullNameField(l10n),
          SizedBox(height: 24.h),

          // Email
          _buildLabel(l10n.email, isDark),
          SizedBox(height: 8.h),
          _buildEmailField(),
          SizedBox(height: 24.h),

          // Country & Phone
          _buildLabel(l10n.phone, isDark),
          SizedBox(height: 8.h),
          _buildPhoneSection(l10n, isDark),
          SizedBox(height: 24.h),

          // Password
          _buildLabel(l10n.password, isDark),
          SizedBox(height: 8.h),
          _buildPasswordField(),
          if (_passwordController.text.isNotEmpty) ...[
            SizedBox(height: 8.h),
            _buildPasswordStrengthIndicator(isDark),
          ],
          SizedBox(height: 24.h),

          // Confirm Password
          _buildLabel(l10n.confirmPassword, isDark),
          SizedBox(height: 8.h),
          _buildConfirmPasswordField(),
        ],
      ),
    );
  }

  Widget _buildLabel(String text, bool isDark) {
    return Text(
      text,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        fontWeight: FontWeight.w700,
        color: isDark ? Colors.white : AppTheme.textPrimaryColor,
      ),
    );
  }

  Widget _buildFullNameField(AppLocalizations l10n) {
    return CustomTextField(
      controller: _fullNameController,
      hint: "Jean Dupont",
      prefixIcon: Icons.person_outline_outlined,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return l10n.fullNameRequired;
        }
        if (value.length < 3) {
          return l10n.fullNameTooShort;
        }
        return null;
      },
    );
  }

  Widget _buildEmailField() {
    return CustomTextField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      hint: 'jean.dupont@email.com',
      prefixIcon: Icons.email_outlined,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Veuillez entrer votre email';
        }
        if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
          return 'Email invalide';
        }
        return null;
      },
    );
  }

  Widget _buildPhoneSection(AppLocalizations l10n, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Combined Country + Phone Field
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            color: isDark ? Colors.grey.shade900 : Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: _selectedCountry == null
                  ? (isDark ? Colors.grey.shade800 : AppTheme.borderColor)
                  : AppTheme.primaryColor.withOpacity(0.5),
              width: 2,
            ),
            boxShadow: _selectedCountry != null
                ? [
                    BoxShadow(
                      color: AppTheme.primaryColor.withOpacity(
                        isDark ? 0.1 : 0.15,
                      ),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Column(
            children: [
              // Country Selector Button
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: _selectCountry,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(16.r),
                    bottom: _selectedCountry == null
                        ? Radius.circular(16.r)
                        : Radius.zero,
                  ),
                  child: Container(
                    padding: EdgeInsets.all(18.w),
                    decoration: BoxDecoration(
                      gradient: _selectedCountry != null
                          ? LinearGradient(
                              colors: [
                                AppTheme.primaryColor.withOpacity(
                                  isDark ? 0.08 : 0.05,
                                ),
                                AppTheme.primaryColor.withOpacity(
                                  isDark ? 0.03 : 0.02,
                                ),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                          : null,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(14.r),
                        bottom: _selectedCountry == null
                            ? Radius.circular(14.r)
                            : Radius.zero,
                      ),
                    ),
                    child: Row(
                      children: [
                        // Flag or Icon
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: 56.w,
                          height: 56.w,
                          decoration: BoxDecoration(
                            color: _selectedCountry != null
                                ? (isDark ? Colors.grey.shade800 : Colors.white)
                                : AppTheme.primaryColor.withOpacity(
                                    isDark ? 0.15 : 0.1,
                                  ),
                            borderRadius: BorderRadius.circular(14.r),
                            border: Border.all(
                              color: _selectedCountry != null
                                  ? (isDark
                                        ? Colors.grey.shade700
                                        : AppTheme.borderColor)
                                  : Colors.transparent,
                              width: 1.5,
                            ),
                            boxShadow: _selectedCountry != null
                                ? [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(
                                        isDark ? 0.2 : 0.05,
                                      ),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ]
                                : [],
                          ),
                          child: Center(
                            child: _selectedCountry != null
                                ? Text(
                                    _selectedCountry!.flagEmoji,
                                    style: TextStyle(fontSize: 28.sp),
                                  )
                                : Icon(
                                    Icons.public_rounded,
                                    color: AppTheme.primaryColor,
                                    size: 28.sp,
                                  ),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        // Country Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _selectedCountry?.nameFr ?? l10n.selectCountry,
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: _selectedCountry != null
                                          ? (isDark
                                                ? Colors.white
                                                : AppTheme.textPrimaryColor)
                                          : (isDark
                                                ? Colors.grey.shade500
                                                : AppTheme.textSecondaryColor),
                                    ),
                              ),
                              SizedBox(height: 6.h),
                              Row(
                                children: [
                                  if (_selectedCountry != null) ...[
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10.w,
                                        vertical: 4.h,
                                      ),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            AppTheme.successColor.withOpacity(
                                              0.15,
                                            ),
                                            AppTheme.successColor.withOpacity(
                                              0.08,
                                            ),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          8.r,
                                        ),
                                        border: Border.all(
                                          color: AppTheme.successColor
                                              .withOpacity(0.3),
                                          width: 1,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.check_circle_rounded,
                                            size: 12.sp,
                                            color: AppTheme.successColor,
                                          ),
                                          SizedBox(width: 4.w),
                                          Text(
                                            '${_selectedCountry!.phoneNumberLength} chiffres',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                  color: AppTheme.successColor,
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 11.sp,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ] else
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.location_on_outlined,
                                          size: 14.sp,
                                          color: isDark
                                              ? Colors.grey.shade600
                                              : AppTheme.textTertiaryColor,
                                        ),
                                        SizedBox(width: 4.w),
                                        Text(
                                          'Pays de résidence',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                color: isDark
                                                    ? Colors.grey.shade600
                                                    : AppTheme
                                                          .textTertiaryColor,
                                              ),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        // Arrow Icon
                        AnimatedRotation(
                          duration: const Duration(milliseconds: 300),
                          turns: _selectedCountry != null ? 0.5 : 0,
                          child: Container(
                            padding: EdgeInsets.all(8.w),
                            decoration: BoxDecoration(
                              color: (isDark
                                  ? Colors.grey.shade800
                                  : Colors.grey.shade100),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: isDark
                                  ? Colors.grey.shade400
                                  : AppTheme.textSecondaryColor,
                              size: 24.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Divider
              if (_selectedCountry != null)
                Container(
                  height: 1,
                  margin: EdgeInsets.symmetric(horizontal: 18.w),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        (isDark ? Colors.grey.shade800 : AppTheme.borderColor),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              // Phone Input
              if (_selectedCountry != null)
                Padding(
                  padding: EdgeInsets.all(18.w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Country Code Prefix with enhanced design
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 10.h,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppTheme.primaryColor.withOpacity(
                                isDark ? 0.15 : 0.1,
                              ),
                              AppTheme.primaryColor.withOpacity(
                                isDark ? 0.08 : 0.05,
                              ),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(
                            color: AppTheme.primaryColor.withOpacity(0.2),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.phone_rounded,
                              size: 16.sp,
                              color: AppTheme.primaryColor,
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              _selectedCountry!.phoneCode,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.primaryColor,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 12.w),
                      // Phone Number Input
                      Expanded(
                        child: TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          autofocus: false,
                          style: TextStyle(
                            fontSize: 17.sp,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                            color: isDark
                                ? Colors.white
                                : AppTheme.textPrimaryColor,
                          ),
                          decoration: InputDecoration(
                            hintText: _selectedCountry!.phoneFormatExample
                                .replaceFirst(_selectedCountry!.phoneCode, '')
                                .trim(),
                            hintStyle: TextStyle(
                              color: isDark
                                  ? Colors.grey.shade600
                                  : AppTheme.textTertiaryColor,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 1,
                            ),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            errorBorder: InputBorder.none,
                            focusedErrorBorder: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                            isDense: true,
                            errorStyle: const TextStyle(height: 0, fontSize: 0),
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(
                              _selectedCountry!.phoneNumberLength,
                            ),
                            PhoneInputFormatter(
                              countryCode: _selectedCountry!.code,
                            ),
                          ],
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Numéro requis';
                            }
                            final digitsOnly = value.replaceAll(' ', '');
                            if (digitsOnly.length <
                                _selectedCountry!.phoneNumberLength) {
                              return 'Numéro invalide';
                            }
                            return null;
                          },
                          onChanged: (value) {
                            setState(() {});
                          },
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        // Validation Indicator (if phone is being typed)
        if (_selectedCountry != null && _phoneController.text.isNotEmpty)
          _buildPhoneValidationIndicator(isDark),
      ],
    );
  }

  Widget _buildPhoneValidationIndicator(bool isDark) {
    final digitsOnly = _phoneController.text.replaceAll(' ', '');
    final isValid = digitsOnly.length == _selectedCountry!.phoneNumberLength;
    final progress = digitsOnly.length / _selectedCountry!.phoneNumberLength;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      margin: EdgeInsets.only(top: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isValid
              ? [
                  AppTheme.successColor.withOpacity(isDark ? 0.15 : 0.1),
                  AppTheme.successColor.withOpacity(isDark ? 0.08 : 0.05),
                ]
              : [
                  AppTheme.primaryColor.withOpacity(isDark ? 0.1 : 0.05),
                  AppTheme.primaryColor.withOpacity(isDark ? 0.05 : 0.02),
                ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isValid
              ? AppTheme.successColor.withOpacity(0.4)
              : AppTheme.primaryColor.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: (isValid ? AppTheme.successColor : AppTheme.primaryColor)
                .withOpacity(isDark ? 0.1 : 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Progress Indicator
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              gradient: isValid
                  ? LinearGradient(
                      colors: [
                        AppTheme.successColor,
                        AppTheme.successColor.withOpacity(0.8),
                      ],
                    )
                  : null,
              color: isValid
                  ? null
                  : AppTheme.primaryColor.withOpacity(isDark ? 0.2 : 0.15),
              shape: BoxShape.circle,
              boxShadow: isValid
                  ? [
                      BoxShadow(
                        color: AppTheme.successColor.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : [],
            ),
            child: Center(
              child: isValid
                  ? Icon(Icons.check_rounded, color: Colors.white, size: 22.sp)
                  : Text(
                      '${digitsOnly.length}',
                      style: TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w800,
                        fontSize: 14.sp,
                      ),
                    ),
            ),
          ),
          SizedBox(width: 14.w),

          // Text and Progress Bar
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        isValid
                            ? 'Numéro valide ✓'
                            : '${digitsOnly.length}/${_selectedCountry!.phoneNumberLength} chiffres saisis',
                        style: TextStyle(
                          color: isValid
                              ? AppTheme.successColor
                              : (isDark
                                    ? Colors.white
                                    : AppTheme.textPrimaryColor),
                          fontWeight: FontWeight.w700,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color:
                            (isValid
                                    ? AppTheme.successColor
                                    : AppTheme.primaryColor)
                                .withOpacity(isDark ? 0.2 : 0.15),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color:
                              (isValid
                                      ? AppTheme.successColor
                                      : AppTheme.primaryColor)
                                  .withOpacity(0.3),
                        ),
                      ),
                      child: Text(
                        '${(progress * 100).toInt()}%',
                        style: TextStyle(
                          color: isValid
                              ? AppTheme.successColor
                              : AppTheme.primaryColor,
                          fontWeight: FontWeight.w800,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                  ],
                ),
                if (!isValid) ...[
                  SizedBox(height: 10.h),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4.r),
                    child: Stack(
                      children: [
                        Container(
                          height: 6.h,
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.grey.shade800
                                : Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                        ),
                        FractionallySizedBox(
                          widthFactor: progress,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            height: 6.h,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  AppTheme.primaryColor,
                                  AppTheme.primaryColor.withOpacity(0.7),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(4.r),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.primaryColor.withOpacity(0.3),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordField() {
    return CustomTextField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      hint: '••••••••',
      prefixIcon: Icons.lock_outline_rounded,
      suffixIcon: IconButton(
        icon: Icon(
          _obscurePassword
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
        ),
        onPressed: () {
          setState(() => _obscurePassword = !_obscurePassword);
        },
      ),
      onChanged: _calculatePasswordStrength,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Veuillez entrer un mot de passe';
        }
        if (value.length < 6) {
          return 'Le mot de passe doit contenir au moins 6 caractères';
        }
        return null;
      },
    );
  }

  Widget _buildPasswordStrengthIndicator(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4.r),
                child: LinearProgressIndicator(
                  value: _passwordStrength,
                  backgroundColor: isDark
                      ? Colors.grey.shade800
                      : Colors.grey.shade200,
                  valueColor: AlwaysStoppedAnimation(_passwordStrengthColor),
                  minHeight: 6.h,
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Text(
              _passwordStrengthText,
              style: TextStyle(
                color: _passwordStrengthColor,
                fontWeight: FontWeight.w600,
                fontSize: 12.sp,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        Text(
          'Utilisez au moins 8 caractères avec majuscules, chiffres et symboles',
          style: TextStyle(
            color: isDark ? Colors.grey.shade500 : AppTheme.textTertiaryColor,
            fontSize: 11.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmPasswordField() {
    return CustomTextField(
      controller: _confirmPasswordController,
      obscureText: _obscureConfirmPassword,
      hint: '••••••••',
      prefixIcon: Icons.lock_outline_rounded,
      suffixIcon: IconButton(
        icon: Icon(
          _obscureConfirmPassword
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
        ),
        onPressed: () {
          setState(() => _obscureConfirmPassword = !_obscureConfirmPassword);
        },
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Veuillez confirmer votre mot de passe';
        }
        if (value != _passwordController.text) {
          return 'Les mots de passe ne correspondent pas';
        }
        return null;
      },
    );
  }

  Widget _buildTermsCheckbox(bool isDark) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 24.h,
          width: 24.w,
          child: Checkbox(
            value: _acceptTerms,
            onChanged: (value) {
              setState(() => _acceptTerms = value ?? false);
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.r),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() => _acceptTerms = !_acceptTerms);
            },
            child: RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isDark
                      ? Colors.grey.shade400
                      : AppTheme.textSecondaryColor,
                  height: 1.5,
                ),
                children: [
                  const TextSpan(text: 'J\'accepte les '),
                  TextSpan(
                    text: 'conditions d\'utilisation',
                    style: TextStyle(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  const TextSpan(text: ' et la '),
                  TextSpan(
                    text: 'politique de confidentialité',
                    style: TextStyle(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRegisterButton(bool isLoading, AppLocalizations l10n) {
    return ElevatedButton(
      onPressed: _isLoading ? null : _register,
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 56.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        elevation: 0,
      ),
      child: isLoading
          ? SizedBox(
              height: 24.h,
              width: 24.w,
              child: const CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation(Colors.white),
              ),
            )
          : Text(
              l10n.createMyAccount,
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
            ),
    );
  }

  Widget _buildLoginLink(AppLocalizations l10n) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          l10n.alreadyHaveAccount,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: isDark ? Colors.grey.shade400 : AppTheme.textSecondaryColor,
          ),
        ),
        GestureDetector(
          onTap: _navigateToLogin,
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

  Widget _buildCountrySelector() {
    final theme = Theme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<CountryBloc, CountryState>(
      builder: (context, state) {
        if (state is CountryLoading) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16.h),
                Text(
                  state.message ?? 'Chargement...',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          );
        } else if (state is CountryLoaded) {
          _allCountries = state.countries;
          _filteredCountries = _searchController.text.isEmpty
              ? _allCountries
              : _allCountries.where((c) {
                  final q = _searchController.text.toLowerCase();
                  return c.nameFr!.toLowerCase().contains(q) ||
                      c.code.toLowerCase().contains(q) ||
                      c.phoneCode.toLowerCase().contains(q);
                }).toList();
          return Container(
            height: MediaQuery.of(context).size.height * 0.85,
            decoration: BoxDecoration(
              // color: isDark ? Colors.grey.shade900 : Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
            ),
            child: Column(
              children: [
                // Handle
                Container(
                  margin: EdgeInsets.symmetric(vertical: 12.h),
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey.shade700 : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),

                // Header
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Sélectionnez votre pays',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: isDark ? Colors.white : null,
                                  ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              '${_allCountries.length} pays disponibles',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: isDark
                                        ? Colors.grey.shade500
                                        : AppTheme.textSecondaryColor,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => context.pop(),
                        icon: const Icon(Icons.close_rounded),
                        style: IconButton.styleFrom(
                          backgroundColor: isDark
                              ? Colors.grey.shade800
                              : AppTheme.surfaceColor,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 16.h),

                // Search Bar
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: TextField(
                    controller: _searchController,
                    style: TextStyle(color: isDark ? Colors.white : null),
                    decoration: InputDecoration(
                      hintText: 'Rechercher un pays...',
                      hintStyle: TextStyle(
                        color: isDark ? Colors.grey.shade500 : null,
                      ),
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: isDark ? Colors.grey.shade500 : null,
                      ),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear_rounded),
                              onPressed: () {
                                _searchController.clear();
                                setState(() {
                                  _filteredCountries = _allCountries;
                                });
                              },
                            )
                          : null,
                      filled: true,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 12.h,
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        if (value.isEmpty) {
                          _filteredCountries = _allCountries;
                        } else {
                          _filteredCountries = _allCountries.where((country) {
                            final nameLower = country.nameFr!.toLowerCase();
                            final codeLower = country.code.toLowerCase();
                            final phoneLower = country.phoneCode.toLowerCase();
                            final queryLower = value.toLowerCase();

                            return nameLower.contains(queryLower) ||
                                codeLower.contains(queryLower) ||
                                phoneLower.contains(queryLower);
                          }).toList();
                        }
                      });
                    },
                  ),
                ),

                SizedBox(height: 8.h),
                Divider(height: 1, color: isDark ? Colors.grey.shade800 : null),

                // Countries List
                Expanded(
                  child: _filteredCountries.isEmpty
                      ? _buildEmptyState(isDark)
                      : ListView.builder(
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          itemCount: _filteredCountries.length,
                          itemBuilder: (context, index) {
                            final country = _filteredCountries[index];
                            final isSelected =
                                _selectedCountry?.code == country.code;

                            return Container(
                              margin: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 4.h,
                              ),
                              decoration: BoxDecoration(
                                gradient: isSelected
                                    ? LinearGradient(
                                        colors: [
                                          AppTheme.primaryColor.withOpacity(
                                            isDark ? 0.15 : 0.1,
                                          ),
                                          AppTheme.primaryColor.withOpacity(
                                            isDark ? 0.08 : 0.05,
                                          ),
                                        ],
                                      )
                                    : null,
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: isSelected
                                      ? AppTheme.primaryColor
                                      : (isDark
                                            ? AppTheme.primaryColor.withOpacity(
                                                0.3,
                                              )
                                            : Colors.transparent),
                                  width: 1.5,
                                ),
                              ),
                              child: ListTile(
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 8.h,
                                ),
                                leading: Container(
                                  width: 48.w,
                                  height: 48.w,
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? Colors.grey.shade800
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(12.r),
                                    border: Border.all(
                                      color: isDark
                                          ? Colors.grey.shade700
                                          : AppTheme.borderColor,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      country.flagEmoji,
                                      style: TextStyle(fontSize: 28.sp),
                                    ),
                                  ),
                                ),
                                title: Text(
                                  country.displayName,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: isSelected
                                        ? AppTheme.primaryColor
                                        : (isDark
                                              ? Colors.white
                                              : AppTheme.textPrimaryColor),
                                  ),
                                ),
                                subtitle: Row(
                                  children: [
                                    Icon(
                                      Icons.phone_rounded,
                                      size: 14.sp,
                                      color: isDark
                                          ? Colors.grey.shade500
                                          : AppTheme.textSecondaryColor,
                                    ),
                                    SizedBox(width: 4.w),
                                    Text(
                                      country.phoneCode,
                                      style: TextStyle(
                                        color: isDark
                                            ? Colors.grey.shade400
                                            : AppTheme.textSecondaryColor,
                                      ),
                                    ),
                                    SizedBox(width: 12.w),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 6.w,
                                        vertical: 2.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppTheme.successColor
                                            .withOpacity(isDark ? 0.15 : 0.1),
                                        borderRadius: BorderRadius.circular(
                                          4.r,
                                        ),
                                      ),
                                      child: Text(
                                        '${country.phoneNumberLength} chiffres',
                                        style: TextStyle(
                                          color: AppTheme.successColor,
                                          fontSize: 10.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                trailing: isSelected
                                    ? Icon(
                                        Icons.check_circle_rounded,
                                        color: AppTheme.primaryColor,
                                        size: 24.sp,
                                      )
                                    : Icon(
                                        Icons.arrow_forward_ios_rounded,
                                        size: 16.sp,
                                        color: isDark
                                            ? Colors.grey.shade600
                                            : AppTheme.textTertiaryColor,
                                      ),
                                onTap: () => Navigator.pop(context, country),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        }
        // Default widget if no state matches
        return SizedBox.shrink();
      },
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(isDark ? 0.15 : 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.search_off_rounded,
              size: 48.sp,
              color: AppTheme.primaryColor,
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'Aucun pays trouvé',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : null,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Essayez une autre recherche',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isDark
                  ? Colors.grey.shade500
                  : AppTheme.textSecondaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
