import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_theme.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../auth/auth/auth_bloc.dart';
import '../auth/auth/auth_event.dart';
import '../auth/auth/auth_state.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureCurrentPassword = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;
  bool _isChangingPassword = false;
  bool _biometricEnabled = false;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _togglePasswordChange() {
    setState(() {
      _isChangingPassword = !_isChangingPassword;
      if (!_isChangingPassword) {
        _currentPasswordController.clear();
        _newPasswordController.clear();
        _confirmPasswordController.clear();
      }
    });
  }

  void _changePassword() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        AuthChangePasswordRequested(
          currentPassword: _currentPasswordController.text,
          newPassword: _newPasswordController.text,
        ),
      );
    }
  }

  void _toggleBiometric(bool value) {
    setState(() {
      _biometricEnabled = value;
    });
    // TODO: Implémenter la logique d'activation/désactivation de la biométrie
    _showSnackbar(
      value ? 'Biométrie activée' : 'Biométrie désactivée',
      value ? AppTheme.successColor : AppTheme.infoColor,
    );
  }

  void _showSnackbar(String message, Color backgroundColor) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(l10n.security),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthPasswordChanged) {
            setState(() {
              _isChangingPassword = false;
              _currentPasswordController.clear();
              _newPasswordController.clear();
              _confirmPasswordController.clear();
            });
            _showSnackbar('Mot de passe modifié', AppTheme.successColor);
          } else if (state is AuthError) {
            _showSnackbar(state.message, AppTheme.errorColor);
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h),
                  Text(
                    'Sécurité',
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Gérez la sécurité de votre compte',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: isDark
                          ? Colors.white70
                          : AppTheme.textSecondaryColor,
                    ),
                  ),
                  SizedBox(height: 32.h),

                  // Section mot de passe
                  if (!_isChangingPassword)
                    _buildPasswordSection(isDark)
                  else
                    _buildPasswordForm(isDark, isLoading),

                  SizedBox(height: 32.h),

                  // Options de sécurité
                  Text(
                    'Options de sécurité',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // Option biométrie avec Switch
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: isDark
                          ? Colors.white.withOpacity(0.05)
                          : Colors.white,
                      border: Border.all(
                        color: isDark
                            ? Colors.white.withOpacity(0.1)
                            : Colors.grey[200]!,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.fingerprint_rounded,
                          size: 24.sp,
                          color: AppTheme.primaryColor,
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Authentification biométrique',
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600,
                                  color: isDark
                                      ? Colors.white
                                      : AppTheme.textPrimaryColor,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                'Déverrouillez l\'application avec votre empreinte',
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  color: isDark
                                      ? Colors.white60
                                      : AppTheme.textSecondaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Switch(
                          value: _biometricEnabled,
                          onChanged: _toggleBiometric,
                          activeThumbColor: AppTheme.primaryColor,
                          activeTrackColor: AppTheme.primaryColor.withOpacity(
                            0.5,
                          ),
                          inactiveThumbColor: Colors.grey[400],
                          inactiveTrackColor: Colors.grey[300],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // Option sessions actives
                  InkWell(
                    onTap: () => _showSnackbar(
                      'Fonctionnalité à venir',
                      AppTheme.infoColor,
                    ),
                    borderRadius: BorderRadius.circular(12.r),
                    child: Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        color: isDark
                            ? Colors.white.withOpacity(0.05)
                            : Colors.white,
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withOpacity(0.1)
                              : Colors.grey[200]!,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.devices_rounded,
                            size: 24.sp,
                            color: AppTheme.primaryColor,
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Sessions actives',
                                  style: TextStyle(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w600,
                                    color: isDark
                                        ? Colors.white
                                        : AppTheme.textPrimaryColor,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  'Gérez vos appareils connectés',
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    color: isDark
                                        ? Colors.white60
                                        : AppTheme.textSecondaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 20.sp,
                            color: isDark
                                ? Colors.white60
                                : AppTheme.textSecondaryColor,
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // Conseils de sécurité
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: isDark
                          ? Colors.white.withOpacity(0.05)
                          : Colors.blue[50],
                      border: Border.all(
                        color: isDark
                            ? Colors.white.withOpacity(0.1)
                            : Colors.blue[100]!,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Conseils de sécurité',
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        _buildSecurityTip(
                          'Utilisez un mot de passe fort',
                          isDark,
                        ),
                        SizedBox(height: 8.h),
                        _buildSecurityTip(
                          'Activez l\'authentification biométrique',
                          isDark,
                        ),
                        SizedBox(height: 8.h),
                        _buildSecurityTip(
                          'Ne partagez jamais vos identifiants',
                          isDark,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 32.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPasswordSection(bool isDark) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[50],
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey[200]!,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.lock_rounded,
            size: 24.sp,
            color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mot de passe',
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '••••••••',
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: isDark
                        ? Colors.white60
                        : AppTheme.textSecondaryColor,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          TextButton(
            onPressed: _togglePasswordChange,
            style: TextButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            ),
            child: Text(
              'Modifier',
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordForm(bool isDark, bool isLoading) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
        border: Border.all(
          color: AppTheme.primaryColor.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Modifier le mot de passe',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                  ),
                ),
                TextButton(
                  onPressed: _togglePasswordChange,
                  child: Text(
                    'Annuler',
                    style: TextStyle(
                      color: isDark
                          ? Colors.white70
                          : AppTheme.textSecondaryColor,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),

            _buildPasswordField(
              controller: _currentPasswordController,
              label: 'Mot de passe actuel',
              obscureText: _obscureCurrentPassword,
              onToggleVisibility: () => setState(() {
                _obscureCurrentPassword = !_obscureCurrentPassword;
              }),
              isDark: isDark,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Mot de passe actuel requis';
                }
                return null;
              },
            ),
            SizedBox(height: 16.h),

            _buildPasswordField(
              controller: _newPasswordController,
              label: 'Nouveau mot de passe',
              obscureText: _obscureNewPassword,
              onToggleVisibility: () => setState(() {
                _obscureNewPassword = !_obscureNewPassword;
              }),
              isDark: isDark,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Nouveau mot de passe requis';
                }
                if (value.length < 8) {
                  return 'Minimum 8 caractères';
                }
                return null;
              },
            ),
            SizedBox(height: 16.h),

            _buildPasswordField(
              controller: _confirmPasswordController,
              label: 'Confirmer le mot de passe',
              obscureText: _obscureConfirmPassword,
              onToggleVisibility: () => setState(() {
                _obscureConfirmPassword = !_obscureConfirmPassword;
              }),
              isDark: isDark,
              validator: (value) {
                if (value != _newPasswordController.text) {
                  return 'Les mots de passe ne correspondent pas';
                }
                return null;
              },
            ),
            SizedBox(height: 24.h),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : _changePassword,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: isLoading
                    ? SizedBox(
                        width: 20.w,
                        height: 20.w,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        'Enregistrer',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required bool obscureText,
    required VoidCallback onToggleVisibility,
    required bool isDark,
    required String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      style: TextStyle(
        fontSize: 15.sp,
        color: isDark ? Colors.white : AppTheme.textPrimaryColor,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(
            color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey[300]!,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: AppTheme.primaryColor, width: 1.5),
        ),
        suffixIcon: IconButton(
          icon: Icon(
            obscureText ? Icons.visibility_off : Icons.visibility,
            size: 20.sp,
            color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
          ),
          onPressed: onToggleVisibility,
        ),
      ),
      validator: validator,
    );
  }

  Widget _buildSecurityTip(String text, bool isDark) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.check_circle_rounded,
          size: 16.sp,
          color: AppTheme.successColor,
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
