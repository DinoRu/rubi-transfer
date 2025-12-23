import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:rubipay/l10n/generated/app_localizations.dart';

import '../../../core/routes/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/api_models.dart';
import '../../bloc/transfer/transfer_bloc.dart';
import '../../bloc/transfer/transfer_event.dart';

// TransferSuccessScreenAPI
class TransferSuccessScreen extends StatefulWidget {
  final Transfer transfer;

  const TransferSuccessScreen({super.key, required this.transfer});

  @override
  State<TransferSuccessScreen> createState() => _TransferSuccessScreenState();
}

class _TransferSuccessScreenState extends State<TransferSuccessScreen>
    with TickerProviderStateMixin {
  late AnimationController _checkController;
  late AnimationController _scaleController;
  late Animation<double> _checkAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _checkController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _checkAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _checkController, curve: Curves.elasticOut),
    );

    _scaleAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _scaleController, curve: Curves.easeOut));

    _startAnimations();
  }

  void _startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _scaleController.forward();
    await Future.delayed(const Duration(milliseconds: 200));
    _checkController.forward();
  }

  @override
  void dispose() {
    _checkController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  void _copyTransactionId(AppLocalizations l10n) {
    Clipboard.setData(ClipboardData(text: widget.transfer.transferId));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.idCopied),
        backgroundColor: AppTheme.successColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final formatter = NumberFormat.currency(symbol: '', decimalDigits: 0);
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      context.read<TransferBloc>().add(
                        const TransferLoadList(),
                      );
                      context.goNamed(
                        AppRoutes.main,
                        queryParameters: {'tab': '2'},
                      );
                    },
                    icon: Icon(
                      Icons.close_rounded,
                      color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      // Share
                    },
                    icon: Icon(
                      Icons.share_rounded,
                      color: AppTheme.primaryColor,
                    ),
                    label: Text(
                      l10n.share,
                      style: TextStyle(color: AppTheme.primaryColor),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: EdgeInsets.all(24.w),
                children: [
                  // Success Animation
                  _buildSuccessAnimation(theme, isDark, l10n),
                  SizedBox(height: 32.h),

                  // Transaction Details
                  _buildTransactionDetails(theme, isDark, formatter, l10n),
                  SizedBox(height: 24.h),

                  // Actions
                  _buildActionButtons(theme, isDark, l10n),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessAnimation(
    ThemeData theme,
    bool isDark,
    AppLocalizations l10n,
  ) {
    return Column(
      children: [
        ScaleTransition(
          scale: _scaleAnimation,
          child: Container(
            width: 120.w,
            height: 120.w,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.successColor,
                  AppTheme.successColor.withOpacity(0.7),
                ],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.successColor.withOpacity(0.3),
                  blurRadius: 30,
                  spreadRadius: 10,
                ),
              ],
            ),
            child: AnimatedBuilder(
              animation: _checkAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _checkAnimation.value,
                  child: Icon(
                    Icons.check_rounded,
                    size: 60.sp,
                    color: Colors.white,
                  ),
                );
              },
            ),
          ),
        ),
        SizedBox(height: 24.h),
        Text(
          l10n.transferSuccess,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w900,
            color: AppTheme.successColor,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          l10n.moneyOnTheWay,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionDetails(
    ThemeData theme,
    bool isDark,
    NumberFormat formatter,
    AppLocalizations l10n,
  ) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : AppTheme.borderColor,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.details,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppTheme.successColor.withOpacity(isDark ? 0.2 : 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  l10n.success,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppTheme.successColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),

          // ID
          InkWell(
            onTap: () => _copyTransactionId,
            child: Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withOpacity(0.05)
                    : AppTheme.backgroundColor,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withOpacity(0.1)
                      : AppTheme.borderColor,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ID',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: isDark
                                ? Colors.white70
                                : AppTheme.textSecondaryColor,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          widget.transfer.transferId,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            fontFamily: 'monospace',
                            color: isDark
                                ? Colors.white
                                : AppTheme.textPrimaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.copy_rounded, color: AppTheme.primaryColor),
                ],
              ),
            ),
          ),

          SizedBox(height: 16.h),
          Divider(
            color: isDark
                ? Colors.white.withOpacity(0.1)
                : AppTheme.borderColor,
          ),
          SizedBox(height: 16.h),

          _buildDetailRow(
            theme,
            isDark,
            l10n.sent,
            '${formatter.format(widget.transfer.sendAmount)} ${widget.transfer.sendCurrency}',
          ),
          SizedBox(height: 12.h),
          _buildDetailRow(
            theme,
            isDark,
            l10n.received,
            '${formatter.format(widget.transfer.receiveAmount)} ${widget.transfer.receiveCurrency}',
          ),
          SizedBox(height: 12.h),
          _buildDetailRow(
            theme,
            isDark,
            l10n.recipient,
            widget.transfer.recipientName,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(
    ThemeData theme,
    bool isDark,
    AppLocalizations l10n,
  ) {
    return Column(
      children: [
        ElevatedButton.icon(
          onPressed: () {
            context.read<TransferBloc>().add(const TransferLoadList());
            context.go('/main?tab=2');
          },
          icon: const Icon(Icons.home_rounded),
          label: Text(l10n.backToHome),
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.colorScheme.primary,
            foregroundColor: Colors.white,
            minimumSize: Size(double.infinity, 50.h),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(
    ThemeData theme,
    bool isDark,
    String label,
    String value,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
          ),
        ),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : AppTheme.textPrimaryColor,
          ),
        ),
      ],
    );
  }
}
