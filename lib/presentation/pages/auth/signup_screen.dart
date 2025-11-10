import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/data/country_data.dart';
import '../../../widgets/phone_input_formatter.dart';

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

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _acceptTerms = false;
  bool _isLoading = false;
  Country? _selectedCountry;

  // Password strength
  double _passwordStrength = 0.0;
  String _passwordStrengthText = '';
  Color _passwordStrengthColor = Colors.grey;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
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
      text = 'Très faible';
      color = AppTheme.errorColor;
    } else if (password.length < 8) {
      strength = 0.5;
      text = 'Faible';
      color = Colors.orange;
    } else {
      strength = 0.75;
      text = 'Moyen';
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
        text = 'Fort';
        color = AppTheme.successColor;
      } else if (strength >= 0.75) {
        text = 'Bon';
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
      backgroundColor: Colors.transparent,
      builder: (context) => _buildCountrySelector(),
    );

    if (country != null) {
      setState(() {
        _selectedCountry = country;
        _phoneController.text = '${country.phoneCode} ';
        _phoneController.selection = TextSelection.collapsed(
          offset: _phoneController.text.length,
        );
      });
    }
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!_acceptTerms) {
      _showErrorSnackBar('Veuillez accepter les conditions d\'utilisation');
      return;
    }

    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() => _isLoading = false);

    if (mounted) {
      _showSuccessDialog();
    }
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
              'Inscription réussie !',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12.h),
            Text(
              'Votre compte a été créé avec succès. Vous pouvez maintenant vous connecter.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondaryColor,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                Navigator.of(context).pop(); // Go back to login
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
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // App Bar
            // SliverAppBar(
            //   floating: true,
            //   backgroundColor: Colors.transparent,
            //   elevation: 0,
            //   //   leading: IconButton(
            //   //     icon: Icon(
            //   //       Icons.arrow_back_ios_new_rounded,
            //   //       color: AppTheme.textPrimaryColor,
            //   //     ),
            //   //     onPressed: () => Navigator.pop(context),
            //   //   ),
            // ),

            // Content
            SliverPadding(
              padding: EdgeInsets.all(24.w),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildHeader(context),
                  SizedBox(height: 40.h),
                  _buildForm(),
                  SizedBox(height: 24.h),
                  _buildTermsCheckbox(),
                  SizedBox(height: 32.h),
                  _buildRegisterButton(),
                  SizedBox(height: 24.h),
                  _buildLoginLink(),
                  SizedBox(height: 40.h),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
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
                  color: colorScheme.primary.withOpacity(0.3),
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
            'Créer un compte',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimaryColor,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 8.h),

        // Subtitle
        Center(
          child: Text(
            'Rejoignez RubiTransfer pour envoyer de l\'argent rapidement et en toute sécurité',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppTheme.textSecondaryColor,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Full Name
          _buildLabel('Nom complet'),
          SizedBox(height: 8.h),
          _buildFullNameField(),
          SizedBox(height: 24.h),

          // Email
          _buildLabel('Adresse email'),
          SizedBox(height: 8.h),
          _buildEmailField(),
          SizedBox(height: 24.h),

          // Country & Phone
          _buildLabel('Téléphone'),
          SizedBox(height: 8.h),
          _buildPhoneSection(),
          SizedBox(height: 24.h),

          // Password
          _buildLabel('Mot de passe'),
          SizedBox(height: 8.h),
          _buildPasswordField(),
          if (_passwordController.text.isNotEmpty) ...[
            SizedBox(height: 8.h),
            _buildPasswordStrengthIndicator(),
          ],
          SizedBox(height: 24.h),

          // Confirm Password
          _buildLabel('Confirmer le mot de passe'),
          SizedBox(height: 8.h),
          _buildConfirmPasswordField(),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppTheme.textPrimaryColor,
      ),
    );
  }

  Widget _buildFullNameField() {
    return TextFormField(
      controller: _fullNameController,
      textCapitalization: TextCapitalization.words,
      decoration: InputDecoration(
        hintText: 'Jean Dupont',
        prefixIcon: Icon(Icons.person_outline_rounded),
        filled: true,
        fillColor: AppTheme.surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.errorColor),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Veuillez entrer votre nom complet';
        }
        if (value.length < 3) {
          return 'Le nom doit contenir au moins 3 caractères';
        }
        return null;
      },
    );
  }

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        hintText: 'jean.dupont@email.com',
        prefixIcon: Icon(Icons.email_outlined),
        filled: true,
        fillColor: AppTheme.surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.errorColor),
        ),
      ),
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

  Widget _buildPhoneSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Combined Country + Phone Field
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surfaceColor,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: _selectedCountry == null
                  ? AppTheme.borderColor
                  : AppTheme.primaryColor.withOpacity(0.3),
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              // Country Selector Button
              InkWell(
                onTap: _selectCountry,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(12.r),
                  bottom: _selectedCountry == null
                      ? Radius.circular(12.r)
                      : Radius.zero,
                ),
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: _selectedCountry != null
                        ? AppTheme.primaryColor.withOpacity(0.05)
                        : Colors.transparent,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(12.r),
                      bottom: _selectedCountry == null
                          ? Radius.circular(12.r)
                          : Radius.zero,
                    ),
                  ),
                  child: Row(
                    children: [
                      // Flag or Icon
                      Container(
                        width: 48.w,
                        height: 48.w,
                        decoration: BoxDecoration(
                          color: _selectedCountry != null
                              ? Colors.white
                              : AppTheme.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: _selectedCountry != null
                                ? AppTheme.borderColor
                                : Colors.transparent,
                          ),
                        ),
                        child: Center(
                          child: _selectedCountry != null
                              ? Text(
                                  _selectedCountry!.flag,
                                  style: TextStyle(fontSize: 24.sp),
                                )
                              : Icon(
                                  Icons.public_rounded,
                                  color: AppTheme.primaryColor,
                                  size: 24.sp,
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
                              _selectedCountry?.nameFr ??
                                  'Sélectionner un pays',
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: _selectedCountry != null
                                        ? AppTheme.textPrimaryColor
                                        : AppTheme.textSecondaryColor,
                                  ),
                            ),
                            SizedBox(height: 4.h),
                            Row(
                              children: [
                                if (_selectedCountry != null) ...[
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8.w,
                                      vertical: 2.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppTheme.successColor.withOpacity(
                                        0.1,
                                      ),
                                      borderRadius: BorderRadius.circular(6.r),
                                    ),
                                    child: Text(
                                      '${_selectedCountry!.phoneNumberLength} chiffres',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: AppTheme.successColor,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 10.sp,
                                          ),
                                    ),
                                  ),
                                ] else
                                  Text(
                                    'Pays de résidence',
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(
                                          color: AppTheme.textTertiaryColor,
                                        ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      // Arrow Icon
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppTheme.textSecondaryColor,
                        size: 24.sp,
                      ),
                    ],
                  ),
                ),
              ),
              // Divider
              if (_selectedCountry != null)
                Divider(height: 1, color: AppTheme.borderColor),
              // Phone Input
              if (_selectedCountry != null)
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 12.h,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Country Code Prefix
                      Text(
                        _selectedCountry!.phoneCode,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimaryColor,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      // Phone Number Input
                      Expanded(
                        child: TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          autofocus: true, // Auto-focus to continue typing
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                          decoration: InputDecoration(
                            hintText: _selectedCountry!.phoneFormatExample
                                .replaceFirst(_selectedCountry!.dialCode, '')
                                .trim(),
                            hintStyle: TextStyle(
                              color: AppTheme.textTertiaryColor,
                              fontWeight: FontWeight.w400,
                            ),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            errorBorder: InputBorder.none,
                            focusedErrorBorder: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                            isDense: true,
                            errorStyle: TextStyle(height: 0, fontSize: 0),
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
                            setState(() {}); // Refresh for validation indicator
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
          _buildPhoneValidationIndicator(),
      ],
    );
  }

  Widget _buildPhoneValidationIndicator() {
    final digitsOnly = _phoneController.text.replaceAll(' ', '');
    final isValid = digitsOnly.length == _selectedCountry!.phoneNumberLength;
    final progress = digitsOnly.length / _selectedCountry!.phoneNumberLength;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: EdgeInsets.only(top: 12.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: isValid
            ? AppTheme.successColor.withOpacity(0.1)
            : AppTheme.primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: isValid
              ? AppTheme.successColor.withOpacity(0.3)
              : AppTheme.primaryColor.withOpacity(0.2),
        ),
      ),
      child: Row(
        children: [
          // Progress Indicator
          Container(
            width: 32.w,
            height: 32.w,
            decoration: BoxDecoration(
              color: isValid
                  ? AppTheme.successColor
                  : AppTheme.primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: isValid
                  ? Icon(Icons.check_rounded, color: Colors.white, size: 18.sp)
                  : Text(
                      '${digitsOnly.length}',
                      style: TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 12.sp,
                      ),
                    ),
            ),
          ),
          SizedBox(width: 12.w),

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
                            : '${digitsOnly.length}/${_selectedCountry!.phoneNumberLength} chiffres',
                        style: TextStyle(
                          color: isValid
                              ? AppTheme.successColor
                              : AppTheme.textPrimaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 13.sp,
                        ),
                      ),
                    ),
                    Text(
                      '${(progress * 100).toInt()}%',
                      style: TextStyle(
                        color: isValid
                            ? AppTheme.successColor
                            : AppTheme.primaryColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
                if (!isValid) ...[
                  SizedBox(height: 6.h),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(2.r),
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: AppTheme.borderColor,
                      valueColor: AlwaysStoppedAnimation(AppTheme.primaryColor),
                      minHeight: 4.h,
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
    return TextFormField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      decoration: InputDecoration(
        hintText: '••••••••',
        prefixIcon: Icon(Icons.lock_outline_rounded),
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
        filled: true,
        fillColor: AppTheme.surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.errorColor),
        ),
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

  Widget _buildPasswordStrengthIndicator() {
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
                  backgroundColor: Colors.grey.shade200,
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
          style: TextStyle(color: AppTheme.textTertiaryColor, fontSize: 11.sp),
        ),
      ],
    );
  }

  Widget _buildConfirmPasswordField() {
    return TextFormField(
      controller: _confirmPasswordController,
      obscureText: _obscureConfirmPassword,
      decoration: InputDecoration(
        hintText: '••••••••',
        prefixIcon: Icon(Icons.lock_outline_rounded),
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
        filled: true,
        fillColor: AppTheme.surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppTheme.errorColor),
        ),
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

  Widget _buildTermsCheckbox() {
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
                  color: AppTheme.textSecondaryColor,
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

  Widget _buildRegisterButton() {
    return ElevatedButton(
      onPressed: _isLoading ? null : _register,
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 56.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        elevation: 0,
      ),
      child: _isLoading
          ? SizedBox(
              height: 24.h,
              width: 24.w,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation(Colors.white),
              ),
            )
          : Text(
              'Créer mon compte',
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
            ),
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Vous avez déjà un compte ? ',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppTheme.textSecondaryColor),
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
    final allCountries = [
      ...CountryData.xofCountries,
      ...CountryData.xafCountries,
    ];

    return StatefulBuilder(
      builder: (context, setState) {
        final searchController = TextEditingController();
        List<Country> filteredCountries = allCountries;

        return Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: BoxDecoration(
            color: AppTheme.backgroundColor,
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
                  color: Colors.grey.shade300,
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
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            '${allCountries.length} pays disponibles',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppTheme.textSecondaryColor),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.close_rounded),
                      style: IconButton.styleFrom(
                        backgroundColor: AppTheme.surfaceColor,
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
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: 'Rechercher un pays...',
                    prefixIcon: Icon(Icons.search_rounded),
                    suffixIcon: searchController.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.clear_rounded),
                            onPressed: () {
                              searchController.clear();
                              setState(() {
                                filteredCountries = allCountries;
                              });
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: AppTheme.surfaceColor,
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
                        filteredCountries = allCountries;
                      } else {
                        filteredCountries = allCountries.where((country) {
                          final nameLower = country.nameFr.toLowerCase();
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
              Divider(height: 1),

              // Countries List
              Expanded(
                child: filteredCountries.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        itemCount: filteredCountries.length,
                        itemBuilder: (context, index) {
                          final country = filteredCountries[index];
                          final isSelected =
                              _selectedCountry?.code == country.code;

                          return Container(
                            margin: EdgeInsets.symmetric(
                              horizontal: 16.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppTheme.primaryColor.withOpacity(0.1)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(
                                color: isSelected
                                    ? AppTheme.primaryColor
                                    : Colors.transparent,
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
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    color: AppTheme.borderColor,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    country.flag,
                                    style: TextStyle(fontSize: 28.sp),
                                  ),
                                ),
                              ),
                              title: Text(
                                country.nameFr,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: isSelected
                                      ? AppTheme.primaryColor
                                      : AppTheme.textPrimaryColor,
                                ),
                              ),
                              subtitle: Row(
                                children: [
                                  Icon(
                                    Icons.phone_rounded,
                                    size: 14.sp,
                                    color: AppTheme.textSecondaryColor,
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    country.phoneCode,
                                    style: TextStyle(
                                      color: AppTheme.textSecondaryColor,
                                    ),
                                  ),
                                  SizedBox(width: 12.w),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 6.w,
                                      vertical: 2.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppTheme.successColor.withOpacity(
                                        0.1,
                                      ),
                                      borderRadius: BorderRadius.circular(4.r),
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
                                      color: AppTheme.textTertiaryColor,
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
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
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
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 8.h),
          Text(
            'Essayez une autre recherche',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
