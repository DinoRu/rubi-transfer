import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../core/theme/app_theme.dart';
import '../../../l10n/generated/app_localizations.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  static const String APP_NAME = 'RubiPAY';
  static const String APP_TAGLINE = 'Transferts sécurisés et instantanés';
  static const String COMPANY_NAME = 'RubiPay Inc.';
  static const String WEBSITE_URL = 'https://rubipay.com';
  static const String PRIVACY_URL = 'https://rubipay.com/privacy';
  static const String TERMS_URL = 'https://rubipay.com/terms';
  static const String SUPPORT_EMAIL = 'support@rubipay.com';

  String _version = 'Chargement...';
  String _buildNumber = '';

  @override
  void initState() {
    super.initState();
    _loadPackageInfo();
  }

  Future<void> _loadPackageInfo() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      setState(() {
        _version = packageInfo.version;
        _buildNumber = packageInfo.buildNumber;
      });
    } catch (e) {
      setState(() {
        _version = '1.0.0';
        _buildNumber = '1';
      });
    }
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      // Ignore l'erreur silencieusement
    }
  }

  Future<void> _sendEmail() async {
    final uri = Uri.parse('mailto:$SUPPORT_EMAIL');
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    } catch (e) {
      // Ignore l'erreur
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
        title: Text(
          l10n.about,
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Description
            Text(
              'RubiPAY est une plateforme de transfert d\'argent internationale qui offre des services rapides, sécurisés et économiques pour envoyer de l\'argent partout dans le monde.',
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontSize: 15.sp,
                height: 1.5,
                color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
              ),
            ),

            SizedBox(height: 32.h),

            // Liens légaux
            _buildSectionTitle(l10n.legal),
            SizedBox(height: 12.h),
            _buildLegalLink(
              context: context,
              title: l10n.termsOfService,
              onTap: () => _openUrl(TERMS_URL),
            ),
            _buildLegalLink(
              context: context,
              title: l10n.termsAndConditions,
              onTap: () => _openUrl(PRIVACY_URL),
            ),

            SizedBox(height: 32.h),

            // Contact
            _buildSectionTitle(l10n.contact),
            SizedBox(height: 12.h),
            _buildContactItem(
              icon: Icons.language,
              title: l10n.website,
              subtitle: WEBSITE_URL,
              onTap: () => _openUrl(WEBSITE_URL),
            ),
            _buildContactItem(
              icon: Icons.mail,
              title: l10n.support,
              subtitle: SUPPORT_EMAIL,
              onTap: _sendEmail,
            ),

            SizedBox(height: 32.h),

            // Copyright
            Container(
              padding: EdgeInsets.all(16.w),
              child: Column(
                children: [
                  Text(
                    '© ${DateTime.now().year} $COMPANY_NAME',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: isDark
                          ? Colors.white38
                          : AppTheme.textTertiaryColor,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    l10n.allRightsReserved,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: isDark
                          ? Colors.white38
                          : AppTheme.textTertiaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          color: AppTheme.primaryColor,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildLegalLink({
    required BuildContext context,
    required String title,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 0),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey[200]!,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16.sp,
                color: isDark ? Colors.white : AppTheme.textPrimaryColor,
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16.sp,
              color: isDark ? Colors.white60 : AppTheme.textTertiaryColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 0),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20.sp, color: AppTheme.primaryColor),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
