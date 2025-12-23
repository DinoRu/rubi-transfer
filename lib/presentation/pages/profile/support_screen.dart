import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: EdgeInsets.all(24.w),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.arrow_back,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    'Support',
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                children: [
                  SizedBox(height: 16.h),
                  Text(
                    'Comment pouvons-nous vous aider ?',
                    style: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Choisissez le moyen de contact qui vous convient',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: isDark
                          ? Colors.grey.shade400
                          : Colors.grey.shade600,
                    ),
                  ),
                  SizedBox(height: 48.h),

                  // WhatsApp
                  _buildActionButton(
                    icon: Icons.chat,
                    label: 'WhatsApp',
                    description: 'Réponse rapide',
                    color: const Color(0xFF25D366),
                    onTap: () async {
                      final url = Uri.parse('https://wa.me/2250700000000');
                      if (await canLaunchUrl(url)) {
                        await launchUrl(url);
                      }
                    },
                    isDark: isDark,
                  ),
                  SizedBox(height: 16.h),

                  // Appel
                  _buildActionButton(
                    icon: Icons.phone,
                    label: 'Appeler',
                    description: 'Parler avec un conseiller',
                    color: Colors.blue,
                    onTap: () async {
                      final url = Uri.parse('tel:+225200000000');
                      if (await canLaunchUrl(url)) {
                        await launchUrl(url);
                      }
                    },
                    isDark: isDark,
                  ),
                  SizedBox(height: 16.h),

                  // Email
                  _buildActionButton(
                    icon: Icons.email,
                    label: 'Envoyer un email',
                    description: 'support@rubipay.com',
                    color: Colors.red,
                    onTap: () async {
                      final url = Uri.parse('mailto:support@rubipay.com');
                      if (await canLaunchUrl(url)) {
                        await launchUrl(url);
                      }
                    },
                    isDark: isDark,
                  ),
                  SizedBox(height: 48.h),

                  // Site web
                  OutlinedButton.icon(
                    onPressed: () async {
                      final url = Uri.parse('https://rubipay.com');
                      if (await canLaunchUrl(url)) {
                        await launchUrl(url);
                      }
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: isDark ? Colors.white : Colors.black,
                      side: BorderSide(
                        color: isDark
                            ? Colors.grey.shade800
                            : Colors.grey.shade300,
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: 16.h,
                        horizontal: 24.w,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    icon: const Icon(Icons.language),
                    label: const Text('Visiter notre site web'),
                  ),
                  SizedBox(height: 32.h),

                  // Horaires
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.grey.shade900
                          : Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '📅 Horaires d\'ouverture',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          'Lundi - Vendredi : 9h - 18h\nSamedi : 9h - 13h\nDimanche : Fermé',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: isDark
                                ? Colors.grey.shade400
                                : Colors.grey.shade600,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required String description,
    required Color color,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: isDark
            ? color.withOpacity(0.2)
            : color.withOpacity(0.1),
        foregroundColor: color,
        padding: EdgeInsets.all(16.w),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        elevation: 0,
      ),
      child: Row(
        children: [
          Icon(icon, size: 24.sp),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward,
            size: 20.sp,
            color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
          ),
        ],
      ),
    );
  }
}
