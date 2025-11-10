import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../l10n/generated/app_localizations.dart';

// Design Option 1: Cartes groupées par devise de base
class ExchangeRatesCardGrouped extends StatelessWidget {
  final List<Map<String, dynamic>> exchangeRates;

  const ExchangeRatesCardGrouped({super.key, required this.exchangeRates});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    // Grouper les taux par devise de départ
    final rubRates = exchangeRates.where((r) => r['from'] == 'RUB').toList();
    final toRubRates = exchangeRates.where((r) => r['to'] == 'RUB').toList();

    return Container(
      margin: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.exchangeRates,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: colorScheme.tertiaryContainer,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.update_rounded,
                      size: 14.sp,
                      color: Colors.white,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      l10n.updated,
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),

          // Section: De RUB vers
          if (rubRates.isNotEmpty) ...[
            _buildSectionHeader(
              context,
              'De RUB vers',
              Icons.arrow_forward_rounded,
            ),
            SizedBox(height: 12.h),
            Row(
              children: rubRates.map((rate) {
                return Expanded(
                  child: _buildRateCard(
                    context,
                    rate['to'],
                    rate['rate'].toStringAsFixed(2),
                    isDark,
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 20.h),
          ],

          // Section: Vers RUB depuis
          if (toRubRates.isNotEmpty) ...[
            _buildSectionHeader(
              context,
              'Vers RUB depuis',
              Icons.arrow_back_rounded,
            ),
            SizedBox(height: 12.h),
            Row(
              children: toRubRates.map((rate) {
                return Expanded(
                  child: _buildRateCard(
                    context,
                    rate['from'],
                    rate['rate'].toStringAsFixed(2),
                    isDark,
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title,
    IconData icon,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      children: [
        Icon(icon, size: 16.sp, color: colorScheme.primary),
        SizedBox(width: 8.w),
        Text(
          title,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildRateCard(
    BuildContext context,
    String currency,
    String rate,
    bool isDark,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: EdgeInsets.only(right: 8.w),
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
      decoration: BoxDecoration(
        color: colorScheme.primary.withOpacity(isDark ? 0.15 : 0.08),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: colorScheme.primary.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            currency,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            rate,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

// Design Option 2: Grille compacte
class ExchangeRatesCardGrid extends StatelessWidget {
  final List<Map<String, dynamic>> exchangeRates;

  const ExchangeRatesCardGrid({super.key, required this.exchangeRates});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    // Grouper par paires identiques
    final rubToAfricanRate = exchangeRates.firstWhere(
      (r) => r['from'] == 'RUB' && r['to'] == 'XOF',
    )['rate'];
    final africanToRubRate = exchangeRates.firstWhere(
      (r) => r['from'] == 'XOF' && r['to'] == 'RUB',
    )['rate'];

    return Container(
      margin: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.exchangeRates,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: colorScheme.tertiaryContainer,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.update_rounded,
                      size: 14.sp,
                      color: Colors.white,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      l10n.updated,
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),

          // Grille de taux
          Row(
            children: [
              // Colonne 1: RUB vers Afrique
              Expanded(
                child: _buildExchangeBlock(
                  context,
                  'RUB',
                  'XOF / XAF',
                  rubToAfricanRate.toStringAsFixed(2),
                  Icons.arrow_forward_rounded,
                  colorScheme.primary,
                  isDark,
                ),
              ),
              SizedBox(width: 12.w),
              // Colonne 2: Afrique vers RUB
              Expanded(
                child: _buildExchangeBlock(
                  context,
                  'XOF / XAF',
                  'RUB',
                  africanToRubRate.toStringAsFixed(2),
                  Icons.arrow_back_rounded,
                  colorScheme.secondary,
                  isDark,
                ),
              ),
            ],
          ),

          SizedBox(height: 12.h),

          // Note explicative
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withOpacity(0.5),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  size: 16.sp,
                  color: colorScheme.onSurfaceVariant,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    'XOF et XAF ont les mêmes taux',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontSize: 11.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExchangeBlock(
    BuildContext context,
    String from,
    String to,
    String rate,
    IconData icon,
    Color accentColor,
    bool isDark,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: accentColor.withOpacity(isDark ? 0.15 : 0.08),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: accentColor.withOpacity(0.3), width: 1.5),
      ),
      child: Column(
        children: [
          // De
          Text(
            from,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 8.h),
          // Icône
          Container(
            padding: EdgeInsets.all(6.w),
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16.sp, color: accentColor),
          ),
          SizedBox(height: 8.h),
          // Vers
          Text(
            to,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 12.h),
          // Taux
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              rate,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Design Option 3: Design minimaliste en ligne
class ExchangeRatesCardMinimal extends StatelessWidget {
  final List<Map<String, dynamic>> exchangeRates;

  const ExchangeRatesCardMinimal({super.key, required this.exchangeRates});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    // Prendre les taux uniques
    final rubToAfricanRate = exchangeRates.firstWhere(
      (r) => r['from'] == 'RUB' && r['to'] == 'XOF',
    )['rate'];
    final africanToRubRate = exchangeRates.firstWhere(
      (r) => r['from'] == 'XOF' && r['to'] == 'RUB',
    )['rate'];

    return Container(
      margin: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.exchangeRates,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: colorScheme.tertiaryContainer,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.update_rounded,
                      size: 14.sp,
                      color: Colors.white,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      l10n.updated,
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),

          // Taux 1: RUB → XOF/XAF
          _buildRateRow(
            context,
            '1 RUB',
            '${rubToAfricanRate.toStringAsFixed(2)} XOF/XAF',
            Icons.trending_up,
            colorScheme.primary,
            isDark,
          ),

          SizedBox(height: 16.h),

          // Diviseur
          Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colorScheme.outlineVariant.withOpacity(0),
                  colorScheme.outlineVariant,
                  colorScheme.outlineVariant.withOpacity(0),
                ],
              ),
            ),
          ),

          SizedBox(height: 16.h),

          // Taux 2: XOF/XAF → RUB
          _buildRateRow(
            context,
            '1 XOF/XAF',
            '${africanToRubRate.toStringAsFixed(2)} RUB',
            Icons.trending_down,
            colorScheme.secondary,
            isDark,
          ),
        ],
      ),
    );
  }

  Widget _buildRateRow(
    BuildContext context,
    String from,
    String to,
    IconData icon,
    Color accentColor,
    bool isDark,
  ) {
    return Row(
      children: [
        // Icône
        Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: accentColor.withOpacity(isDark ? 0.2 : 0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(icon, size: 20.sp, color: accentColor),
        ),
        SizedBox(width: 16.w),
        // Devises
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                from,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                '≈ $to',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        // Badge du taux
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: accentColor,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Text(
            to.split(' ').last,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
