import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:rubipay/core/utils/app_localization.dart';

import '../../data/models/api_models.dart';
import '../../l10n/generated/app_localizations.dart';

class TransferDetails extends StatelessWidget {
  final Transfer transfer;
  const TransferDetails({super.key, required this.transfer});

  Color get _statusColor {
    switch (transfer.status) {
      case TransferStatus.awaitingPayment:
        return Colors.amber.shade800;
      case TransferStatus.completed:
        return Colors.green;
      case TransferStatus.processing:
        return Colors.blue;
      case TransferStatus.failed:
      case TransferStatus.cancelled:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getStatusLabel(AppLocalizations l10n) {
    switch (transfer.status) {
      case TransferStatus.awaitingPayment:
        return l10n.statusAwaitingPayment;
      case TransferStatus.completed:
        return l10n.statusCompleted;
      case TransferStatus.processing:
        return l10n.statusProcessing;
      case TransferStatus.failed:
        return l10n.statusFailed;
      case TransferStatus.cancelled:
        return l10n.statusCancelled;
      default:
        return l10n.statusUnknown;
    }
  }

  String _getPaymentMethodLabel(AppLocalizations l10n) {
    return transfer.senderPaymentMethod?.displayName ?? l10n.unknown;
  }

  String _getReceivingMethodLabel(AppLocalizations l10n) {
    return transfer.recipientPaymentMethod?.displayName ?? l10n.unknown;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    // Format de date avec locale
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
                    transfer.status == TransferStatus.completed
                        ? Icons.check_circle
                        : transfer.status == TransferStatus.awaitingPayment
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
                        dateFormat.format(transfer.createdAt),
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

            // Montants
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
                        '${transfer.sendAmount.toStringAsFixed(0)} ${transfer.sendCurrency}',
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
                        '${transfer.receiveAmount.toStringAsFixed(0)} ${transfer.receiveCurrency}',
                    theme: theme,
                    alignEnd: true,
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),

            // Informations
            Text(
              l10n.information,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 16.h),

            _DetailRow(
              label: l10n.transactionId,
              value: transfer.transferId,
              isMono: true,
            ),
            _DetailRow(label: l10n.recipient, value: transfer.recipientName),
            _DetailRow(
              label: l10n.country,
              value: l10n.countryWithFlag(transfer.recipientCountryCode),
            ),
            _DetailRow(
              label: l10n.status,
              value: _getStatusLabel(l10n),
              valueColor: _statusColor,
            ),
            _DetailRow(
              label: l10n.sendingMethod,
              value: _getPaymentMethodLabel(l10n),
            ),
            _DetailRow(
              label: l10n.receivingMethod,
              value: _getReceivingMethodLabel(l10n),
            ),

            // Frais (si disponibles)
            if (transfer.fees > 0)
              _DetailRow(
                label: l10n.fees,
                value:
                    '${transfer.fees.toStringAsFixed(2)} ${transfer.sendCurrency}',
                valueColor: Colors.orange,
              ),

            // // Date de traitement
            // if (transfer.processedAt != null)
            //   _DetailRow(
            //     label: l10n.processedAt,
            //     value: dateFormat.format(transfer.processedAt!),
            //   ),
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

// === Widgets réutilisables ===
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
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Flexible(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: valueColor ?? theme.colorScheme.onSurface,
                fontWeight: FontWeight.w800,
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
