import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../core/data/list_transactions_data.dart';
import '../../l10n/generated/app_localizations.dart';

class TransactionDetails extends StatelessWidget {
  final Transaction transaction;

  const TransactionDetails({super.key, required this.transaction});

  Color get _statusColor {
    switch (transaction.status) {
      case TransactionStatus.completed:
        return Colors.green;
      case TransactionStatus.pending:
        return Colors.orange;
      case TransactionStatus.failed:
        return Colors.red;
      case TransactionStatus.cancelled:
        return Colors.grey;
    }
  }

  String _getStatusLabel(AppLocalizations l10n) {
    switch (transaction.status) {
      case TransactionStatus.completed:
        return l10n.statusCompleted;
      case TransactionStatus.pending:
        return l10n.statusPending;
      case TransactionStatus.failed:
        return l10n.statusFailed;
      case TransactionStatus.cancelled:
        return l10n.statusCancelled;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    // Utiliser la locale actuelle pour le format de date
    final locale = Localizations.localeOf(context).toString();
    final dateFormat = DateFormat('dd MMMM yyyy, HH:mm', locale);

    return Container(
      color: theme.colorScheme.surface,
      padding: EdgeInsets.all(24.w),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  width: 48.w,
                  height: 48.w,
                  decoration: BoxDecoration(
                    color: _statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    transaction.status == TransactionStatus.completed
                        ? Icons.check_circle
                        : transaction.status == TransactionStatus.pending
                        ? Icons.access_time
                        : Icons.error,
                    color: _statusColor,
                    size: 24.sp,
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.transactionDetails,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        dateFormat.format(transaction.date),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 24.h),

            // Amount section
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: theme.colorScheme.primary.withOpacity(0.1),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _AmountColumn(
                    title: l10n.youSent,
                    amount:
                        '${transaction.sendAmount.toStringAsFixed(0)} ${transaction.sendCurrency}',
                    theme: theme,
                  ),
                  Icon(
                    Icons.arrow_forward,
                    color: theme.colorScheme.primary,
                    size: 20.sp,
                  ),
                  _AmountColumn(
                    title: l10n.received,
                    amount:
                        '${transaction.receiveAmount.toStringAsFixed(0)} ${transaction.receiveCurrency}',
                    theme: theme,
                    alignEnd: true,
                  ),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // Info Section
            Text(
              l10n.information,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 16.h),

            _DetailRow(
              label: l10n.transactionId,
              value: transaction.id,
              isMono: true,
            ),
            _DetailRow(label: l10n.recipient, value: transaction.recipientName),
            _DetailRow(
              label: l10n.country,
              value:
                  '${transaction.recipientFlag} ${transaction.recipientCountry}',
            ),
            _DetailRow(
              label: l10n.status,
              value: _getStatusLabel(l10n),
              valueColor: _statusColor,
            ),
            _DetailRow(
              label: l10n.sendingMethod,
              value: transaction.paymentMethod,
            ),
            _DetailRow(
              label: l10n.receivingMethod,
              value: transaction.receivingMethod,
            ),

            SizedBox(height: 24.h),

            // Actions
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.receiptDownloaded),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    icon: Icon(Icons.download, size: 18.sp),
                    label: Text(l10n.receipt),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.shared),
                          backgroundColor: Colors.blue,
                        ),
                      );
                    },
                    icon: Icon(Icons.share, size: 18.sp),
                    label: Text(l10n.share),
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
}

class _AmountColumn extends StatelessWidget {
  final String title;
  final String amount;
  final ThemeData theme;
  final bool alignEnd;

  const _AmountColumn({
    required this.title,
    required this.amount,
    required this.theme,
    this.alignEnd = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          amount,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isMono;

  const _DetailRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.isMono = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Flexible(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: valueColor ?? theme.colorScheme.onSurface,
                fontWeight: FontWeight.w500,
                fontFamily: isMono ? 'monospace' : null,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
