import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/user_model.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../bloc/user/user_bloc.dart';
import '../../bloc/user/user_event.dart';
import '../../bloc/user/user_state.dart';

class PersonalInformationScreen extends StatefulWidget {
  const PersonalInformationScreen({super.key});

  @override
  State<PersonalInformationScreen> createState() =>
      _PersonalInformationScreenState();
}

class _PersonalInformationScreenState extends State<PersonalInformationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();

  String? _selectedLanguage;
  bool _isEditing = false;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    context.read<UserBloc>().add(UserLoadProfile());
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _initializeFields(UserState state) {
    if (state is UserProfileLoaded && !_isEditing) {
      final user = state.user;
      _fullNameController.text = user.fullName ?? '';
      _emailController.text = user.email ?? '';
      _selectedLanguage = user.preferredLanguage;
    }
  }

  void _toggleEdit() {
    setState(() {
      _isEditing = !_isEditing;
      if (!_isEditing) {
        _hasChanges = false;
        context.read<UserBloc>().add(UserLoadProfile());
      }
    });
  }

  void _saveChanges() {
    if (_formKey.currentState!.validate()) {
      final request = UpdateProfileRequest(
        fullName: _fullNameController.text.trim(),
        phone: _phoneController.text.trim(),
        preferredLanguage: _selectedLanguage,
      );
      context.read<UserBloc>().add(UserUpdateProfile(request));
    }
  }

  void _onFieldChanged() {
    if (_isEditing && !_hasChanges) {
      setState(() => _hasChanges = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(l10n.personalInformation),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        actions: [
          if (!_isEditing)
            IconButton(icon: Icon(Icons.edit_rounded), onPressed: _toggleEdit),
        ],
      ),
      body: BlocConsumer<UserBloc, UserState>(
        listener: (context, state) {
          _initializeFields(state);

          if (state is UserProfileUpdated) {
            setState(() {
              _isEditing = false;
              _hasChanges = false;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.profileUpdatedSuccess),
                backgroundColor: AppTheme.successColor,
              ),
            );
          } else if (state is UserError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppTheme.errorColor,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is UserLoading && state is! UserProfileLoaded) {
            return Center(
              child: CircularProgressIndicator(color: AppTheme.primaryColor),
            );
          }

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  SizedBox(height: 16.h),
                  Text(
                    l10n.personalInformation,
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    l10n.manageAccountInfo,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: isDark
                          ? Colors.white70
                          : AppTheme.textSecondaryColor,
                    ),
                  ),
                  SizedBox(height: 32.h),

                  // Formulaire
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Email
                        _buildEditableField(
                          controller: _emailController,
                          icon: Icons.email_rounded,
                          label: l10n.email,
                          enabled: _isEditing,
                          isDark: isDark,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return l10n.nameRequired;
                            }
                            return null;
                          },
                          onChanged: (_) => _onFieldChanged(),
                        ),
                        SizedBox(height: 16.h),

                        // Nom complet
                        _buildEditableField(
                          controller: _fullNameController,
                          label: l10n.fullName,
                          icon: Icons.person_rounded,
                          enabled: _isEditing,
                          isDark: isDark,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return l10n.nameRequired;
                            }
                            return null;
                          },
                          onChanged: (_) => _onFieldChanged(),
                        ),
                        SizedBox(height: 16.h),

                        // Téléphone (lecture seulement)
                        if (state is UserProfileLoaded)
                          _buildInfoCard(
                            label: l10n.phone,
                            icon: Icons.phone_rounded,
                            isVerified: true,
                            value: state.user.formattedPhone!,
                            isDark: isDark,
                            l10n: l10n,
                          ),
                        SizedBox(height: 24.h),

                        // Langue
                        _buildLanguageSelector(l10n, isDark),
                        SizedBox(height: 32.h),

                        // Statistiques
                        if (state is UserProfileLoaded)
                          _buildAccountInfo(state, l10n, isDark),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: _isEditing ? _buildEditActions(l10n, isDark) : null,
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
    bool isVerified = false,
    required bool isDark,
    required AppLocalizations l10n,
  }) {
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
            icon,
            size: 20.sp,
            color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: isDark
                        ? Colors.white60
                        : AppTheme.textSecondaryColor,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                  ),
                ),
              ],
            ),
          ),
          if (isVerified)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: AppTheme.successColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Text(
                l10n.verified,
                style: TextStyle(
                  fontSize: 10.sp,
                  color: AppTheme.successColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEditableField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool enabled,
    required bool isDark,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: enabled
              ? AppTheme.primaryColor.withOpacity(0.3)
              : (isDark ? Colors.white.withOpacity(0.1) : Colors.grey[200]!),
        ),
      ),
      child: TextFormField(
        controller: controller,
        enabled: enabled,
        keyboardType: keyboardType,
        style: TextStyle(
          fontSize: 15.sp,
          fontWeight: FontWeight.w500,
          color: isDark ? Colors.white : AppTheme.textPrimaryColor,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
          ),
          prefixIcon: Icon(
            icon,
            color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
          ),
          filled: false,
          fillColor: Colors.transparent,
          //   fillColor: enabled
          //       ? (isDark ? Colors.white.withOpacity(0.05) : Colors.white)
          //       : (isDark ? Colors.white.withOpacity(0.02) : Colors.grey[100]),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
        ),
        validator: validator,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildLanguageSelector(AppLocalizations l10n, bool isDark) {
    final languages = {'fr': 'Français', 'en': 'English', 'ru': 'Русский'};

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.language,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: isDark ? Colors.white : AppTheme.textPrimaryColor,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey[200]!,
            ),
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedLanguage,
              isExpanded: true,
              style: TextStyle(
                fontSize: 15.sp,
                color: isDark ? Colors.white : AppTheme.textPrimaryColor,
              ),
              items: languages.entries.map((entry) {
                return DropdownMenuItem<String>(
                  value: entry.key,
                  child: Text(entry.value),
                );
              }).toList(),
              onChanged: _isEditing
                  ? (value) {
                      setState(() {
                        _selectedLanguage = value;
                        _hasChanges = true;
                      });
                    }
                  : null,
              icon: Icon(
                Icons.arrow_drop_down_rounded,
                color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAccountInfo(
    UserProfileLoaded state,
    AppLocalizations l10n,
    bool isDark,
  ) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[50],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.memberSince,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: isDark
                        ? Colors.white60
                        : AppTheme.textSecondaryColor,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  _formatDate(state.user.createdAt),
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 24.h,
            width: 1,
            color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey[300]!,
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.status,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: isDark
                        ? Colors.white60
                        : AppTheme.textSecondaryColor,
                  ),
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Icon(
                      state.user.isVerified
                          ? Icons.verified_rounded
                          : Icons.pending_rounded,
                      size: 16.sp,
                      color: state.user.isVerified
                          ? AppTheme.successColor
                          : AppTheme.warningColor,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      state.user.isVerified ? l10n.verified : l10n.pending,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: state.user.isVerified
                            ? AppTheme.successColor
                            : AppTheme.warningColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditActions(AppLocalizations l10n, bool isDark) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey[200]!,
          ),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: _toggleEdit,
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: isDark
                        ? Colors.white70
                        : AppTheme.textSecondaryColor,
                  ),
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                ),
                child: Text(
                  l10n.cancel,
                  style: TextStyle(
                    color: isDark
                        ? Colors.white70
                        : AppTheme.textSecondaryColor,
                  ),
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: ElevatedButton(
                onPressed: _hasChanges ? _saveChanges : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _hasChanges
                      ? AppTheme.primaryColor
                      : Colors.grey[400],
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                ),
                child: Text(
                  l10n.save,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
