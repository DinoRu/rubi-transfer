import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:intl/intl.dart';

import '../../core/data/list_transactions_data.dart';
import '../../core/theme/app_theme.dart';
import '../../l10n/generated/app_localizations.dart';

class TransactionItem extends StatelessWidget {
  final Transaction transaction;
  final VoidCallback onTap;

  const TransactionItem({
    super.key,
    required this.transaction,
    required this.onTap,
  });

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
    final l10n = AppLocalizations.of(context)!;

    // Utiliser la locale actuelle pour le format de date
    final locale = Localizations.localeOf(context).toString();
    final dateFormat = DateFormat('dd MMM, HH:mm', locale);

    return Card(
      margin: EdgeInsets.only(bottom: 12.w),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Ligne supérieure
              Row(
                children: [
                  // Drapeau et nom
                  Row(
                    children: [
                      Text(
                        transaction.recipientFlag,
                        style: TextStyle(fontSize: 20.sp),
                      ),
                      SizedBox(width: 12.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            transaction.recipientName,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            transaction.recipientCountry,
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                  // Montant et statut
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '-${transaction.sendAmount.toStringAsFixed(0)} ${transaction.sendCurrency}',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        _getStatusLabel(l10n),
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: _statusColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              // Ligne inférieure
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 14.sp,
                    color: Colors.grey.shade500,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    dateFormat.format(transaction.date),
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  Spacer(),
                  Text(
                    l10n.viewDetails,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
