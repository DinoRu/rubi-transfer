import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CurrencyExchangeCard extends StatelessWidget {
  const CurrencyExchangeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: colorScheme.surface, // ✅ Utilise la couleur de surface du thème
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(
                Icons.currency_exchange_rounded,
                color: colorScheme.primary,
                size: 20.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                'Taux de change',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface, // ✅ couleur adaptée
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),

          // Exchange rates
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSimpleRate(context, 'RUB', 'XOF', '7.10'),
              _buildSimpleRate(context, 'RUB', 'XAF', '7.11'),
              _buildSimpleRate(context, 'XOF', 'RUB', '0.14'),
              _buildSimpleRate(context, 'XAF', 'RUB', '0.14'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSimpleRate(
    BuildContext context,
    String from,
    String to,
    String rate,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return Expanded(
      child: Column(
        children: [
          // Paire de devises
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                from,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface.withOpacity(0.8),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Icon(
                  Icons.arrow_forward,
                  size: 12.sp,
                  color: colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
              Text(
                to,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface.withOpacity(0.8),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          // Taux
          Text(
            rate,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color:
                  colorScheme.primary, // ✅ met en valeur la couleur principale
            ),
          ),
        ],
      ),
    );
  }
}
