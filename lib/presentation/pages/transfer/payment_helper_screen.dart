import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/payment_models.dart';

class PaymentHelpScreen extends StatelessWidget {
  final String paymentMethod;
  final PaymentAccount? paymentAccount;

  const PaymentHelpScreen({
    super.key,
    required this.paymentMethod,
    this.paymentAccount,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Aide Paiement',
          style: TextStyle(
            color: isDark ? Colors.white : AppTheme.textPrimaryColor,
          ),
        ),
        elevation: 0,
        backgroundColor: theme.colorScheme.surface,
        iconTheme: IconThemeData(
          color: isDark ? Colors.white : AppTheme.textPrimaryColor,
        ),
      ),
      backgroundColor: theme.scaffoldBackgroundColor,
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        children: [
          SizedBox(height: 16.h),

          // Étapes de paiement
          _buildStepSection(theme, isDark),

          SizedBox(height: 32.h),

          // Informations du compte
          if (paymentAccount != null) _buildAccountSection(theme, isDark),

          SizedBox(height: 32.h),

          // Notes importantes
          _buildNotesSection(theme, isDark),
        ],
      ),
    );
  }

  Widget _buildStepSection(ThemeData theme, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Étapes à suivre',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : AppTheme.textPrimaryColor,
          ),
        ),
        SizedBox(height: 20.h),

        _buildStepItem(
          theme: theme,
          isDark: isDark,
          number: 1,
          text: 'Ouvrir votre application bancaire',
        ),
        _buildStepDivider(isDark),

        _buildStepItem(
          theme: theme,
          isDark: isDark,
          number: 2,
          text: 'Aller dans la section virements',
        ),
        _buildStepDivider(isDark),

        _buildStepItem(
          theme: theme,
          isDark: isDark,
          number: 3,
          text: 'Copier les informations ci-dessous',
        ),
        _buildStepDivider(isDark),

        _buildStepItem(
          theme: theme,
          isDark: isDark,
          number: 4,
          text: 'Transférer le montant exact',
        ),
        _buildStepDivider(isDark),

        _buildStepItem(
          theme: theme,
          isDark: isDark,
          number: 5,
          text: 'Ajouter votre référence transaction',
        ),
      ],
    );
  }

  Widget _buildStepItem({
    required ThemeData theme,
    required bool isDark,
    required int number,
    required String text,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$number.',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppTheme.primaryColor,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15.sp,
                height: 1.4,
                color: isDark ? Colors.white : AppTheme.textPrimaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepDivider(bool isDark) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 12.w),
      height: 1.h,
      color: isDark ? Colors.white.withOpacity(0.1) : AppTheme.borderColor,
    );
  }

  Widget _buildAccountSection(ThemeData theme, bool isDark) {
    final account = paymentAccount!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Informations de compte',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : AppTheme.textPrimaryColor,
          ),
        ),
        SizedBox(height: 16.h),

        _buildAccountField(
          theme,
          isDark,
          'Numéro de compte',
          account.accountNumber,
        ),
        SizedBox(height: 12.h),

        _buildAccountField(
          theme,
          isDark,
          'Titulaire du compte',
          account.accountName,
        ),
        SizedBox(height: 12.h),

        _buildAccountField(theme, isDark, 'Banque', account.bankName),

        if (account.iban != null) ...[
          SizedBox(height: 12.h),
          _buildAccountField(theme, isDark, 'IBAN', account.iban!),
        ],

        if (account.swiftCode != null) ...[
          SizedBox(height: 12.h),
          _buildAccountField(theme, isDark, 'SWIFT/BIC', account.swiftCode!),
        ],
      ],
    );
  }

  Widget _buildAccountField(
    ThemeData theme,
    bool isDark,
    String label,
    String value,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 6.h),
        GestureDetector(
          onTap: () {
            // TODO: Implémenter la copie
          },
          child: Row(
            children: [
              Expanded(
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                  ),
                ),
              ),
              Icon(Icons.copy, size: 18.sp, color: AppTheme.primaryColor),
            ],
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          height: 1.h,
          color: isDark ? Colors.white.withOpacity(0.1) : AppTheme.borderColor,
        ),
      ],
    );
  }

  Widget _buildNotesSection(ThemeData theme, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.info_outline,
              size: 18.sp,
              color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
            ),
            SizedBox(width: 8.w),
            Text(
              'À retenir',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : AppTheme.textPrimaryColor,
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),

        _buildNoteItem(
          theme,
          isDark,
          'Vérifiez les informations avant transfert',
        ),
        _buildNoteItem(theme, isDark, 'Temps de traitement : 1-3 heures'),
        _buildNoteItem(theme, isDark, 'Conservez votre reçu de virement'),
        _buildNoteItem(theme, isDark, 'Contactez le support si besoin'),
      ],
    );
  }

  Widget _buildNoteItem(ThemeData theme, bool isDark, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.circle,
            size: 6.sp,
            color: isDark
                ? Colors.white.withOpacity(0.5)
                : AppTheme.textSecondaryColor,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14.sp,
                color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
