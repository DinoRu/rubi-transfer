import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:rubipay/core/utils/phone_extension.dart';
import 'package:rubipay/l10n/generated/app_localizations.dart';

import '../../../core/routes/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/api_models.dart';
import '../../../data/models/payment_models.dart';
import '../../bloc/transfer_action/transfer_action_bloc.dart';
import '../../widgets/card_formatter.dart';

class ConfirmationScreen extends StatefulWidget {
  final Transfer transfer;
  final PaymentAccountPublic paymentAccount;
  const ConfirmationScreen({
    super.key,
    required this.transfer,
    required this.paymentAccount,
  });

  @override
  State<ConfirmationScreen> createState() => _ConfirmationScreenState();
}

class _ConfirmationScreenState extends State<ConfirmationScreen> {
  bool _isProcessing = false;
  bool _termsAccepted = false;
  bool _paymentConfirmed = false;

  // ✅ Timer de 15 minutes
  // Durée totale de 15 minutes
  static const countdownDuration = Duration(minutes: 15);
  Timer? _countdownTimer;
  Duration _remainingTime = countdownDuration;
  bool _isExpired = false;

  String get estimatedTime {
    if (widget.transfer.recipientPaymentMethod!.type ==
        PaymentMethodType.mobileMoney) {
      return '2-5 minutes';
    } else if (widget.transfer.recipientPaymentMethod!.type ==
        PaymentMethodType.bankTransfer) {
      return '1-2 heures';
    }
    return '5-10 minutes';
  }

  @override
  void initState() {
    super.initState();
    // Démarrer le timer
    if (widget.transfer.expiresAt != null) {
      _startCountdown();
    }
  }

  /// ✅ Démarrer le compte à rebours
  void _startCountdown() {
    _countdownTimer?.cancel(); // sécurité

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingTime.inSeconds <= 1) {
        setState(() {
          _remainingTime = Duration.zero;
          _isExpired = true;
        });
        timer.cancel();
        _handleExpiration(AppLocalizations.of(context)!);
        return;
      }

      setState(() {
        _remainingTime -= const Duration(seconds: 1);
      });
    });
  }

  /// ✅ Gérer l'expiration (15 minutes écoulées)
  void _handleExpiration(AppLocalizations l10n) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: Row(
          children: [
            Icon(
              Icons.timer_off_rounded,
              color: AppTheme.errorColor,
              size: 24.sp,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                l10n.transferExpired,
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.transferExpiredMessage,
              style: TextStyle(fontSize: 15.sp, height: 1.4),
            ),
            SizedBox(height: 12.h),
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppTheme.warningColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: AppTheme.warningColor,
                    size: 18.sp,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      l10n.transferAutoCancelled,
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: AppTheme.warningColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              context.go('${AppRoutes.main}?tab=2');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
            ),
            child: Text(
              l10n.retryTransfer,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String get _formattedRemainingTime {
    final minutes = _remainingTime.inMinutes;
    final seconds = _remainingTime.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  Future<bool> _onWillPop() async {
    if (_isExpired) return true;

    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isDark = theme.brightness == Brightness.dark;

    if (_paymentConfirmed || _isProcessing) {
      return true;
    }

    final shouldLeave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: Row(
          children: [
            Icon(
              Icons.info_outline_rounded,
              color: AppTheme.warningColor,
              size: 24.sp,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                l10n.quitConfirmation,
                style: TextStyle(
                  color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.transferSavedPending,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : AppTheme.textPrimaryColor,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              l10n.stillHaveTime(_formattedRemainingTime),
              style: TextStyle(
                fontSize: 14.sp,
                color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
                height: 1.4,
              ),
            ),

            SizedBox(height: 16.h),
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(isDark ? 0.2 : 0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.lightbulb_outline_rounded,
                    color: AppTheme.primaryColor,
                    size: 18.sp,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      '${l10n.transactionId}: ${widget.transfer.transferId}',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontFamily: 'monospace',
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              l10n.stay,
              style: TextStyle(
                color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => context.go('${AppRoutes.main}?tab=1'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
            ),
            child: Text(
              l10n.leave,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );

    if (shouldLeave == true) {
      Navigator.of(context).popUntil((route) => route.isFirst);
      return false;
    }

    return false;
  }

  Future<void> _confirmTransferPaid(AppLocalizations l10n) async {
    if (_isExpired) {
      _handleExpiration(l10n);
      return;
    }

    if (!_termsAccepted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.pleaseAcceptTerms),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (!_paymentConfirmed) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.pleaseConfirmPayment),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _isProcessing = true);

    // Mettre à jour le statut du transfert vers PROCESSING
    context.read<TransferActionBloc>().add(
      TransferMarkAsPaid(transferId: widget.transfer.transferId),
    );
  }

  void _copyToClipboard(String text, AppLocalizations l10n) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.copied(text)),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text(
            l10n.confirmTransfer,
            style: TextStyle(
              color: isDark ? Colors.white : AppTheme.textPrimaryColor,
            ),
          ),
          iconTheme: IconThemeData(
            color: isDark ? Colors.white : AppTheme.textPrimaryColor,
          ),
        ),
        body: BlocConsumer<TransferActionBloc, TransferActionState>(
          listener: (context, state) {
            if (state is TransferMaskAsPaidSuccess) {
              context.go(AppRoutes.success, extra: state.transfer);
            } else if (state is TransferActionFailure) {
              setState(() => _isProcessing = false);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppTheme.errorColor,
                ),
              );
            }
          },
          builder: (context, state) {
            final isLoading = state is TransferActionLoading;

            return Column(
              children: [
                // ✅ Timer de 15 minutes
                if (!_isExpired)
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: _remainingTime.inMinutes < 5
                            ? [
                                AppTheme.errorColor.withOpacity(0.8),
                                AppTheme.errorColor,
                              ]
                            : [
                                AppTheme.primaryColor.withOpacity(0.8),
                                AppTheme.primaryColor,
                              ],
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.timer_rounded,
                          color: Colors.white,
                          size: 20.sp,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          '${l10n.timeRemaining}: $_formattedRemainingTime',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  )
                else if (_isExpired)
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    color: AppTheme.errorColor,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline_rounded,
                          color: Colors.white,
                          size: 20.sp,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          l10n.transferExpired,
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),

                // Indicateur de chargement
                if (isLoading)
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    color: AppTheme.primaryColor.withOpacity(
                      isDark ? 0.2 : 0.1,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 16.w,
                          height: 16.w,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppTheme.primaryColor,
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          l10n.splashLoading,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  )
                else ...[
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    color: AppTheme.successColor.withOpacity(
                      isDark ? 0.2 : 0.1,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: AppTheme.successColor,
                          size: 16.sp,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          'Transfert #${widget.transfer.transferId}',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppTheme.successColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.all(24.w),
                      children: [
                        // Amount Summary Card
                        _buildTotalAmountCard(theme, isDark, l10n),

                        SizedBox(height: 24.h),

                        // Payment Account (si disponible)
                        ...[
                          _buildSectionTitle(
                            theme,
                            isDark,
                            l10n.accountToCredit,
                            isImportant: true,
                          ),
                          SizedBox(height: 12.h),
                          _buildPaymentAccountCard(theme, isDark, l10n),
                          SizedBox(height: 24.h),
                        ],

                        // Transfer Details
                        _buildSectionTitle(
                          theme,
                          isDark,
                          l10n.transactionDetails,
                        ),
                        SizedBox(height: 12.h),
                        _buildDetailsCard(theme, isDark, l10n),

                        SizedBox(height: 24.h),

                        // Payment Confirmation
                        _buildPaymentConfirmationCheckbox(theme, isDark, l10n),
                        SizedBox(height: 16.h),

                        // Terms
                        _buildTermsCheckbox(theme, isDark),
                        SizedBox(height: 16.h),

                        // Important Notice
                        _buildImportantNotice(theme, isDark, l10n),
                      ],
                    ),
                  ),

                  // Bottom Button
                  _buildBottomButton(theme, isDark, l10n),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildTotalAmountCard(
    ThemeData theme,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final formatter = NumberFormat.currency(
      locale: 'ru_RU',
      symbol: '',
      decimalDigits: 0,
    );

    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryColor,
            AppTheme.primaryColor.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            l10n.totalAmountToPay,
            style: TextStyle(
              fontSize: 16.sp,
              color: Colors.white.withOpacity(0.9),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            '${formatter.format(widget.transfer.totalAmount)} ${widget.transfer.sendCurrency}',
            style: TextStyle(
              fontSize: 28.sp,
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentAccountCard(
    ThemeData theme,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final account = widget.paymentAccount;
    final cardFormatter = CardNumberFormatter();

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(isDark ? 0.15 : 0.05),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppTheme.primaryColor.withOpacity(isDark ? 0.4 : 0.3),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.transfer.sendingMethodName,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primaryColor,
                ),
              ),
              Icon(
                Icons.account_balance_rounded,
                color: AppTheme.primaryColor,
                size: 24.sp,
              ),
            ],
          ),
          SizedBox(height: 16.h),
          _buildAccountDetailItem(
            theme,
            isDark,
            l10n.accountNumber,
            cardFormatter.format(account.accountNumber),
            onCopy: () => _copyToClipboard(account.accountNumber, l10n),
          ),
          SizedBox(height: 12.h),
          _buildAccountDetailItem(
            theme,
            isDark,
            l10n.accountHolder,
            account.accountName,
            onCopy: () => _copyToClipboard(account.accountName, l10n),
          ),
          SizedBox(height: 12.h),
          _buildAccountDetailItem(
            theme,
            isDark,
            l10n.bankOrService,
            account.bankName,
          ),
          if (account.instructions != null) ...[
            SizedBox(height: 16.h),
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(isDark ? 0.2 : 0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: AppTheme.primaryColor,
                    size: 18.sp,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      account.instructions!,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAccountDetailItem(
    ThemeData theme,
    bool isDark,
    String label,
    String value, {
    VoidCallback? onCopy,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
          ),
        ),
        SizedBox(height: 4.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withOpacity(0.05)
                : Colors.grey.shade50,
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
                child: Text(
                  value,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Monospace',
                    color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                  ),
                ),
              ),
              if (onCopy != null) ...[
                SizedBox(width: 8.w),
                InkWell(
                  onTap: onCopy,
                  borderRadius: BorderRadius.circular(6.r),
                  child: Container(
                    padding: EdgeInsets.all(6.w),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(
                        isDark ? 0.2 : 0.1,
                      ),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Icon(
                      Icons.copy_rounded,
                      size: 16.sp,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailsCard(
    ThemeData theme,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final formatter = NumberFormat.currency(
      symbol: '',
      decimalDigits: 0,
      locale: 'ru_RU',
    );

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
        children: [
          _buildDetailRow(
            theme,
            isDark,
            l10n.recipient,
            widget.transfer.recipientName,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.country,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Row(
                children: [
                  Text(
                    widget.transfer.recipientCountryFlag,
                    style: TextStyle(fontSize: 20.sp),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    widget.transfer.destinationCountryName,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 8.h),
          _buildDetailRow(
            theme,
            isDark,
            l10n.phone,
            widget.transfer.recipientPhone.formatPhone(
              widget.transfer.recipientCountryCode,
            ),
          ),
          _buildDetailRow(
            theme,
            isDark,
            l10n.amountToSend,
            '${formatter.format(widget.transfer.sendAmount)} ${widget.transfer.sendCurrency}',
          ),
          _buildDetailRow(
            theme,
            isDark,
            l10n.amountReceived,
            '${formatter.format(widget.transfer.receiveAmount)} ${widget.transfer.receiveCurrency}',
          ),
          _buildDetailRow(
            theme,
            isDark,
            l10n.fees,
            '${formatter.format(widget.transfer.fees)} ${widget.transfer.sendCurrency}',
          ),
          _buildDetailRow(
            theme,
            isDark,
            l10n.total,
            '${formatter.format(widget.transfer.totalAmount)} ${widget.transfer.sendCurrency}',
            isHighlighted: true,
          ),
          _buildDetailRow(
            theme,
            isDark,
            l10n.payment,
            widget.transfer.senderPaymentMethod!.name,
          ),
          _buildDetailRow(
            theme,
            isDark,
            l10n.reception,
            widget.transfer.recipientPaymentMethod!.name,
          ),
          Divider(
            height: 24.h,
            color: isDark
                ? Colors.white.withOpacity(0.1)
                : AppTheme.borderColor,
          ),
          _buildDetailRow(
            theme,
            isDark,
            l10n.estimatedTime,
            estimatedTime,
            icon: Icons.access_time_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentConfirmationCheckbox(
    ThemeData theme,
    bool isDark,
    AppLocalizations l10n,
  ) {
    return InkWell(
      onTap: () => setState(() => _paymentConfirmed = !_paymentConfirmed),
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withOpacity(0.05)
              : AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: _paymentConfirmed
                ? Colors.green
                : (isDark
                      ? Colors.white.withOpacity(0.1)
                      : AppTheme.borderColor),
            width: _paymentConfirmed ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 24.w,
              height: 24.w,
              decoration: BoxDecoration(
                color: _paymentConfirmed ? Colors.green : Colors.transparent,
                borderRadius: BorderRadius.circular(6.r),
                border: Border.all(
                  color: _paymentConfirmed
                      ? Colors.green
                      : (isDark
                            ? Colors.white.withOpacity(0.3)
                            : AppTheme.borderColor),
                  width: 2,
                ),
              ),
              child: _paymentConfirmed
                  ? Icon(Icons.check_rounded, color: Colors.white, size: 18.sp)
                  : null,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.iHaveMadePayment,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    l10n.confirmAfterTransfer,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: isDark
                          ? Colors.white70
                          : AppTheme.textSecondaryColor,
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

  Widget _buildTermsCheckbox(ThemeData theme, bool isDark) {
    return InkWell(
      onTap: () => setState(() => _termsAccepted = !_termsAccepted),
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withOpacity(0.05)
              : AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: _termsAccepted
                ? AppTheme.primaryColor
                : (isDark
                      ? Colors.white.withOpacity(0.1)
                      : AppTheme.borderColor),
            width: _termsAccepted ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 24.w,
              height: 24.w,
              decoration: BoxDecoration(
                color: _termsAccepted
                    ? AppTheme.primaryColor
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(6.r),
                border: Border.all(
                  color: _termsAccepted
                      ? AppTheme.primaryColor
                      : (isDark
                            ? Colors.white.withOpacity(0.3)
                            : AppTheme.borderColor),
                  width: 2,
                ),
              ),
              child: _termsAccepted
                  ? Icon(Icons.check_rounded, color: Colors.white, size: 18.sp)
                  : null,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                  ),
                  children: [
                    const TextSpan(text: 'J\'accepte les '),
                    TextSpan(
                      text: 'conditions générales',
                      style: TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImportantNotice(
    ThemeData theme,
    bool isDark,
    AppLocalizations l10n,
  ) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppTheme.warningColor.withOpacity(isDark ? 0.2 : 0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppTheme.warningColor.withOpacity(isDark ? 0.5 : 0.3),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: AppTheme.warningColor,
            size: 24.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.important,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.warningColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  l10n.makePaymentToAccount,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.warningColor,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton(
    ThemeData theme,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final isEnabled =
        _termsAccepted && _paymentConfirmed && !_isProcessing && !_isExpired;

    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: ElevatedButton(
          onPressed: isEnabled ? () => _confirmTransferPaid(l10n) : null,
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 56.h),
            backgroundColor: isEnabled ? AppTheme.primaryColor : Colors.grey,
          ),
          child: _isProcessing
              ? SizedBox(
                  width: 24.w,
                  height: 24.w,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      size: 24.sp,
                      color: Colors.white,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      _isExpired ? l10n.transferExpired : l10n.confirmTransfer,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    ThemeData theme,
    bool isDark,
    String label,
    String value, {
    bool isHighlighted = false,
    IconData? icon,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 18.sp,
                  color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
                ),
                SizedBox(width: 8.w),
              ],
              Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: isHighlighted
                      ? (isDark ? Colors.white : AppTheme.textPrimaryColor)
                      : (isDark ? Colors.white70 : AppTheme.textSecondaryColor),

                  fontWeight: isHighlighted ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ],
          ),
          Flexible(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,

                color: isHighlighted
                    ? AppTheme.primaryColor
                    : (isDark ? Colors.white : AppTheme.textPrimaryColor),
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(
    ThemeData theme,
    bool isDark,
    String title, {
    bool isImportant = false,
  }) {
    return Row(
      children: [
        if (isImportant) ...[
          Icon(Icons.star_rounded, color: AppTheme.primaryColor, size: 20.sp),
          SizedBox(width: 8.w),
        ],
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: isImportant
                ? AppTheme.primaryColor
                : (isDark ? Colors.white : AppTheme.textPrimaryColor),
          ),
        ),
      ],
    );
  }
}
