import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_theme.dart';
import '../../../l10n/generated/app_localizations.dart';

/// 🎯 Version 1: Bouton WhatsApp Simple
/// 
/// Affiche un bouton flottant WhatsApp qui ouvre directement une conversation
class SimpleWhatsAppButton extends StatelessWidget {
  final String phoneNumber; // Format: +7XXXXXXXXXX (sans espaces)
  final String? defaultMessage;

  const SimpleWhatsAppButton({
    super.key,
    required this.phoneNumber,
    this.defaultMessage,
  });

  Future<void> _openWhatsApp(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    
    // Message par défaut si non fourni
    final message = defaultMessage ?? l10n.whatsappDefaultMessage;
    
    // Formater l'URL WhatsApp
    final whatsappUrl = Uri.parse(
      'https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}',
    );

    try {
      if (await canLaunchUrl(whatsappUrl)) {
        await launchUrl(
          whatsappUrl,
          mode: LaunchMode.externalApplication,
        );
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.whatsappNotInstalled),
              backgroundColor: AppTheme.errorColor,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.errorOpeningWhatsapp),
            backgroundColor: AppTheme.errorColor,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return FloatingActionButton(
      onPressed: () => _openWhatsApp(context),
      backgroundColor: const Color(0xFF25D366), // Couleur WhatsApp officielle
      elevation: 4,
      child: Icon(
        Icons.chat_bubble_rounded,
        color: Colors.white,
        size: 28.sp,
      ),
    );
  }
}

/// 🎯 Version 2: Bouton de Contact Avancé avec Menu
/// 
/// Affiche un menu avec plusieurs options de contact (WhatsApp, Email, Téléphone)
class AdvancedContactButton extends StatefulWidget {
  final String? whatsappNumber;
  final String? emailSupport;
  final String? phoneSupport;
  final String? defaultMessage;

  const AdvancedContactButton({
    super.key,
    this.whatsappNumber,
    this.emailSupport,
    this.phoneSupport,
    this.defaultMessage,
  });

  @override
  State<AdvancedContactButton> createState() => _AdvancedContactButtonState();
}

class _AdvancedContactButtonState extends State<AdvancedContactButton>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = false;
  late AnimationController _controller;
  late Animation<double> _expandAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _rotationAnimation = Tween<double>(begin: 0, end: 0.125).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  Future<void> _openWhatsApp(BuildContext context) async {
    if (widget.whatsappNumber == null) return;
    
    final l10n = AppLocalizations.of(context)!;
    final message = widget.defaultMessage ?? l10n.whatsappDefaultMessage;
    
    final whatsappUrl = Uri.parse(
      'https://wa.me/${widget.whatsappNumber}?text=${Uri.encodeComponent(message)}',
    );

    try {
      if (await canLaunchUrl(whatsappUrl)) {
        await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
        _toggle(); // Fermer le menu
      } else {
        if (context.mounted) {
          _showError(context, l10n.whatsappNotInstalled);
        }
      }
    } catch (e) {
      if (context.mounted) {
        _showError(context, l10n.errorOpeningWhatsapp);
      }
    }
  }

  Future<void> _openEmail(BuildContext context) async {
    if (widget.emailSupport == null) return;
    
    final l10n = AppLocalizations.of(context)!;
    final emailUrl = Uri.parse(
      'mailto:${widget.emailSupport}?subject=${Uri.encodeComponent(l10n.supportEmailSubject)}',
    );

    try {
      if (await canLaunchUrl(emailUrl)) {
        await launchUrl(emailUrl);
        _toggle();
      } else {
        if (context.mounted) {
          _showError(context, l10n.errorOpeningEmail);
        }
      }
    } catch (e) {
      if (context.mounted) {
        _showError(context, l10n.errorOpeningEmail);
      }
    }
  }

  Future<void> _openPhone(BuildContext context) async {
    if (widget.phoneSupport == null) return;
    
    final l10n = AppLocalizations.of(context)!;
    final phoneUrl = Uri.parse('tel:${widget.phoneSupport}');

    try {
      if (await canLaunchUrl(phoneUrl)) {
        await launchUrl(phoneUrl);
        _toggle();
      } else {
        if (context.mounted) {
          _showError(context, l10n.errorOpeningPhone);
        }
      }
    } catch (e) {
      if (context.mounted) {
        _showError(context, l10n.errorOpeningPhone);
      }
    }
  }

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.errorColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Options de contact (apparaissent au-dessus du bouton principal)
        SizeTransition(
          sizeFactor: _expandAnimation,
          axisAlignment: -1,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // WhatsApp
              if (widget.whatsappNumber != null) ...[
                _buildContactOption(
                  icon: Icons.chat_bubble_rounded,
                  label: 'WhatsApp',
                  color: const Color(0xFF25D366),
                  onTap: () => _openWhatsApp(context),
                ),
                SizedBox(height: 12.h),
              ],
              
              // Email
              if (widget.emailSupport != null) ...[
                _buildContactOption(
                  icon: Icons.email_rounded,
                  label: l10n.email,
                  color: AppTheme.primaryColor,
                  onTap: () => _openEmail(context),
                ),
                SizedBox(height: 12.h),
              ],
              
              // Téléphone
              if (widget.phoneSupport != null) ...[
                _buildContactOption(
                  icon: Icons.phone_rounded,
                  label: l10n.phone,
                  color: AppTheme.successColor,
                  onTap: () => _openPhone(context),
                ),
                SizedBox(height: 12.h),
              ],
            ],
          ),
        ),

        // Bouton principal
        FloatingActionButton(
          onPressed: _toggle,
          backgroundColor: AppTheme.primaryColor,
          elevation: 4,
          child: RotationTransition(
            turns: _rotationAnimation,
            child: Icon(
              _isExpanded ? Icons.close_rounded : Icons.headset_mic_rounded,
              color: Colors.white,
              size: 28.sp,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContactOption({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Label
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withOpacity(0.1)
                : theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDark ? 0.3 : 0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : AppTheme.textPrimaryColor,
            ),
          ),
        ),
        SizedBox(width: 12.w),
        
        // Bouton icône
        Material(
          color: color,
          borderRadius: BorderRadius.circular(28.r),
          elevation: 4,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(28.r),
            child: Container(
              width: 56.w,
              height: 56.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 24.sp,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// 🎯 Version 3: Bouton Animé avec Badge de Notification
/// 
/// Affiche un bouton avec animation de pulsation et badge optionnel
class AnimatedContactButton extends StatefulWidget {
  final String phoneNumber;
  final String? defaultMessage;
  final bool showBadge;

  const AnimatedContactButton({
    super.key,
    required this.phoneNumber,
    this.defaultMessage,
    this.showBadge = false,
  });

  @override
  State<AnimatedContactButton> createState() => _AnimatedContactButtonState();
}

class _AnimatedContactButtonState extends State<AnimatedContactButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _openWhatsApp(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final message = widget.defaultMessage ?? l10n.whatsappDefaultMessage;
    
    final whatsappUrl = Uri.parse(
      'https://wa.me/${widget.phoneNumber}?text=${Uri.encodeComponent(message)}',
    );

    try {
      if (await canLaunchUrl(whatsappUrl)) {
        await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.whatsappNotInstalled),
              backgroundColor: AppTheme.errorColor,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.errorOpeningWhatsapp),
            backgroundColor: AppTheme.errorColor,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Animation de pulsation (cercle qui grandit)
        if (widget.showBadge)
          ScaleTransition(
            scale: _pulseAnimation,
            child: Container(
              width: 64.w,
              height: 64.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF25D366).withOpacity(0.3),
              ),
            ),
          ),

        // Bouton principal
        FloatingActionButton(
          onPressed: () => _openWhatsApp(context),
          backgroundColor: const Color(0xFF25D366),
          elevation: 4,
          child: Icon(
            Icons.chat_bubble_rounded,
            color: Colors.white,
            size: 28.sp,
          ),
        ),

        // Badge de notification
        if (widget.showBadge)
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              width: 16.w,
              height: 16.w,
              decoration: BoxDecoration(
                color: AppTheme.errorColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}