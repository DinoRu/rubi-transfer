import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rubipay/core/utils/phone_extension.dart';

import '../../../core/routes/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../bloc/theme/theme_bloc.dart';
import '../../bloc/theme/theme_state.dart';
import '../../bloc/language/language_bloc.dart';
import '../../bloc/language/language_state.dart';
import '../../bloc/user/user_bloc.dart';
import '../../bloc/user/user_event.dart';
import '../../bloc/user/user_state.dart';
import '../../widgets/contact_flotting_button.dart';
import '../../widgets/theme_selection_widget.dart';
import '../../widgets/language_selection_screen.dart';
import '../auth/auth/auth_bloc.dart';
import '../auth/auth/auth_event.dart';
import '../auth/auth/auth_state.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // ✅ Configuration du support client
  static const String WHATSAPP_SUPPORT =
      '+79001234567'; // ⚠️ Remplacer par votre vrai numéro
  static const String EMAIL_SUPPORT = 'support@rubipay.com';
  static const String PHONE_SUPPORT = '+79001234567';

  String _getThemeLabel(ThemeState themeState, AppLocalizations l10n) {
    if (themeState.isLight) return l10n.light;
    if (themeState.isDark) return l10n.dark;
    return l10n.automatic;
  }

  IconData _getThemeIcon(ThemeState themeState) {
    if (themeState.isLight) return Icons.light_mode_rounded;
    if (themeState.isDark) return Icons.dark_mode_rounded;
    return Icons.brightness_auto_rounded;
  }

  void _navigateToPersonalInfo() {
    context.push(AppRoutes.personalInfo);
  }

  //   void _navigateToSecurity() {
  //     context.push(AppRoutes.security);
  //   }

  void _navigateToHelpSupport() {
    context.push(AppRoutes.helper);
  }

  //   void _navigateToSupport() {
  //     context.push(AppRoutes.support);
  //   }

  void _navigateToAbout() {
    context.push(AppRoutes.about);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthUnauthenticated) {
          context.go(AppRoutes.phoneLogin);
        }
      },
      child: BlocConsumer<UserBloc, UserState>(
        listener: (context, state) {
          if (state is UserProfileUpdated) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('✅ Profil mis à jour avec succès'),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state is UserError) {
            // Afficher un message d'erreur
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('❌ ${state.message}'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is UserProfileLoaded) {
            final user = state.user;
            return Scaffold(
              body: CustomScrollView(
                slivers: [
                  // Enhanced SliverAppBar
                  SliverAppBar(
                    expandedHeight: 90.h,
                    collapsedHeight: 70.h,
                    floating: false,
                    pinned: true,
                    elevation: 0,
                    backgroundColor: theme.colorScheme.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(32.r),
                        bottomRight: Radius.circular(32.r),
                      ),
                    ),
                    title: Padding(
                      padding: EdgeInsets.only(right: 8.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            user.displayName,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 18.sp,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            user.phone.formatPhone(user.countryCode),
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontWeight: FontWeight.w500,
                              fontSize: 13.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    actions: [
                      Container(
                        margin: EdgeInsets.only(right: 16.w),
                        width: 40.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.edit_rounded,
                            color: Colors.white,
                            size: 20.sp,
                          ),
                          onPressed: _navigateToPersonalInfo,
                        ),
                      ),
                    ],
                    flexibleSpace: FlexibleSpaceBar(
                      background: ClipRRect(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(32.r),
                          bottomRight: Radius.circular(32.r),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                theme.colorScheme.primary,
                                theme.colorScheme.primary.withOpacity(0.85),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: theme.colorScheme.primary.withOpacity(
                                  0.2,
                                ),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: SafeArea(
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(
                                24.w,
                                16.h,
                                24.w,
                                24.h,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    l10n.profile,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: Colors.white.withOpacity(0.9),
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Content
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 8.h),

                          // Menu sections
                          _buildMenuSection(
                            context: context,
                            title: 'COMPTE',
                            items: [
                              _MenuCard(
                                icon: Icons.person_outline_rounded,
                                title: l10n.personalInformation,
                                subtitle: l10n.manageYourData,
                                onTap: _navigateToPersonalInfo,
                              ),
                              //   _MenuCard(
                              //     icon: Icons.lock_outline_rounded,
                              //     title: l10n.security,
                              //     subtitle: l10n.passwordAndSecurity,
                              //     onTap: _navigateToSecurity,
                              //   ),
                              //   _MenuCard(
                              //     icon: Icons.payment_rounded,
                              //     title: l10n.paymentMethods,
                              //     subtitle: l10n.cardsAndAccounts,
                              //     onTap: () =>
                              //         _showComingSoon(l10n.paymentMethods),
                              //   ),
                            ],
                          ),

                          SizedBox(height: 24.h),

                          _buildMenuSection(
                            context: context,
                            title: l10n.preferences,
                            items: [
                              _MenuCard(
                                icon: Icons.notifications_outlined,
                                title: l10n.notifications,
                                subtitle: l10n.customizeAlerts,
                                onTap: () =>
                                    _showComingSoon(l10n.notifications),
                              ),
                              BlocBuilder<ThemeBloc, ThemeState>(
                                builder: (context, themeState) {
                                  return _MenuCard(
                                    icon: _getThemeIcon(themeState),
                                    title: l10n.appearance,
                                    subtitle: _getThemeLabel(themeState, l10n),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const ThemeSelectionScreen(),
                                        ),
                                      );
                                    },
                                    trailing: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8.w,
                                        vertical: 4.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppTheme.primaryColor
                                            .withOpacity(isDark ? 0.2 : 0.1),
                                        borderRadius: BorderRadius.circular(
                                          6.r,
                                        ),
                                      ),
                                      child: Text(
                                        _getThemeLabel(themeState, l10n),
                                        style: TextStyle(
                                          fontSize: 11.sp,
                                          color: AppTheme.primaryColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              BlocBuilder<LanguageBloc, LanguageState>(
                                builder: (context, languageState) {
                                  return _MenuCard(
                                    icon: Icons.language_rounded,
                                    title: l10n.language,
                                    subtitle: languageState.displayName,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const LanguageSelectionScreen(),
                                        ),
                                      );
                                    },
                                    trailing: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8.w,
                                        vertical: 4.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppTheme.primaryColor
                                            .withOpacity(isDark ? 0.2 : 0.1),
                                        borderRadius: BorderRadius.circular(
                                          6.r,
                                        ),
                                      ),
                                      child: Text(
                                        languageState.displayName,
                                        style: TextStyle(
                                          fontSize: 11.sp,
                                          color: AppTheme.primaryColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),

                          SizedBox(height: 24.h),

                          _buildMenuSection(
                            context: context,
                            title: l10n.support,
                            items: [
                              _MenuCard(
                                icon: Icons.help_outline_rounded,
                                title: l10n.helpCenter,
                                subtitle: l10n.faqAndSupport,
                                onTap: _navigateToHelpSupport,
                              ),
                              //   _MenuCard(
                              //     icon: Icons.chat_bubble_outline_rounded,
                              //     title: l10n.supportMenu,
                              //     subtitle: l10n.contactUs,
                              //     onTap: _navigateToSupport,
                              //   ),
                              _MenuCard(
                                icon: Icons.info_outline_rounded,
                                title: l10n.about,
                                subtitle: l10n.version,
                                onTap: _navigateToAbout,
                              ),
                            ],
                          ),

                          SizedBox(height: 32.h),

                          Divider(
                            color: isDark
                                ? Colors.white24
                                : AppTheme.dividerColor,
                          ),
                          SizedBox(height: 16.h),
                          _buildLogoutButton(l10n),
                          SizedBox(height: 32.h),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // ✅ BOUTON DE CONTACT FLOTTANT
              floatingActionButton: _buildContactButton(),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  /// ✅ Choisir le type de bouton de contact
  Widget _buildContactButton() {
    return AnimatedContactButton(
      phoneNumber: WHATSAPP_SUPPORT,
      showBadge: true,
    );
  }

  Widget _buildMenuSection({
    required BuildContext context,
    required String title,
    required List<Widget> items,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white60 : AppTheme.textTertiaryColor,
            letterSpacing: 1.2,
          ),
        ),
        SizedBox(height: 12.h),
        Column(children: items),
      ],
    );
  }

  Widget _buildLogoutButton(AppLocalizations l10n) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () => _handleLogout(l10n),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppTheme.errorColor,
          side: BorderSide(
            color: AppTheme.errorColor.withOpacity(isDark ? 0.5 : 0.3),
          ),
          padding: EdgeInsets.symmetric(vertical: 14.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout_rounded, size: 18.sp),
            SizedBox(width: 8.w),
            Text(
              l10n.logout,
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  void _handleLogout(AppLocalizations l10n) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.4 : 0.2),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: isDark ? Colors.white24 : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 24.h),
            Icon(Icons.logout_rounded, size: 48.sp, color: AppTheme.errorColor),
            SizedBox(height: 16.h),
            Text(
              l10n.logoutTitle,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : AppTheme.textPrimaryColor,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              l10n.logoutConfirmation,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
              ),
            ),
            SizedBox(height: 24.h),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: isDark
                          ? Colors.white70
                          : AppTheme.textPrimaryColor,
                      side: BorderSide(
                        color: isDark ? Colors.white24 : AppTheme.borderColor,
                      ),
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Text(l10n.cancel),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      context.read<AuthBloc>().add(AuthLogoutRequested());
                      context.read<UserBloc>().add(ResetUserProfile());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.errorColor,
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Text(
                      l10n.disconnect,
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }

  void _showComingSoon(String feature) {
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.comingSoon(feature)),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
        duration: Duration(seconds: 2),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Widget? trailing;

  const _MenuCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 0, vertical: 4.h),
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: BorderSide(
            color: isDark
                ? Colors.white.withOpacity(0.1)
                : Colors.grey.shade100,
            width: 1,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.r),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(
                      isDark ? 0.15 : 0.08,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: AppTheme.primaryColor, size: 20.sp),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? Colors.white
                              : AppTheme.textPrimaryColor,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: isDark
                              ? Colors.white70
                              : AppTheme.textSecondaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                trailing ??
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 16.sp,
                      color: isDark
                          ? Colors.white38
                          : AppTheme.textTertiaryColor,
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
