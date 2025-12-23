import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:rubipay/core/utils/app_localization.dart';
import '../../data/models/api_models.dart';
import '../../l10n/generated/app_localizations.dart';

class TransferItem extends StatelessWidget {
  final Transfer transfer;
  final VoidCallback onTap;

  const TransferItem({super.key, required this.transfer, required this.onTap});

  Color get _statusColor {
    switch (transfer.status) {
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
      case TransferStatus.completed:
        return '✓';
      case TransferStatus.processing:
        return '...';
      case TransferStatus.failed:
        return '✗';
      default:
        return '•';
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // Format de date avec locale
    final locale = Localizations.localeOf(context).toString();
    final dateFormat = DateFormat('dd MMM, HH:mm', locale);

    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      //   leading: Text(
      //     transfer.recipientCountryFlag,
      //     style: TextStyle(fontSize: 28.sp),
      //   ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              transfer.recipientName,
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
            ),
          ),
          Text(
            '-${transfer.sendAmount.toStringAsFixed(0)} ${transfer.sendCurrency}',
            style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w700),
          ),
        ],
      ),
      subtitle: Row(
        children: [
          Text(
            l10n.localizedCountryName(transfer.recipientCountryCode),
            style: TextStyle(fontSize: 13.sp, color: Colors.grey),
          ),
          Spacer(),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
            decoration: BoxDecoration(
              color: _statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Text(
                  _getStatusLabel(l10n),
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: _statusColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 4.w),
                Text(
                  dateFormat.format(transfer.displayDate),
                  style: TextStyle(fontSize: 11.sp, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
      onTap: onTap,
    );
  }
}
