import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rubbi_transfer_app/l10n/generated/app_localizations.dart';
import '../../../core/data/list_transactions_data.dart';

import '../../widgets/transaction_detail.dart';
import '../../widgets/transaction_item.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  String _selectedFilter = 'Tous';

  final List<Transaction> _allTransactions = TransactionsData.transactions;

  List<Transaction> get _filteredTransactions {
    switch (_selectedFilter) {
      case 'Terminés':
        return _allTransactions
            .where((t) => t.status == TransactionStatus.completed)
            .toList();
      case 'En cours':
        return _allTransactions
            .where((t) => t.status == TransactionStatus.pending)
            .toList();
      case 'Échoués':
        return _allTransactions
            .where((t) => t.status == TransactionStatus.failed)
            .toList();
      default:
        return _allTransactions;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.transactionHistory),
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: theme.colorScheme.onSurface,
      ),
      //   backgroundColor: theme.colorScheme.background,
      body: Column(
        children: [
          // Filtres simples
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip(
                    context,
                    l10n.allTransactions,
                    _allTransactions.length,
                  ),
                  SizedBox(width: 8.w),
                  _buildFilterChip(
                    context,
                    l10n.completedTransactions,
                    _allTransactions
                        .where((t) => t.status == TransactionStatus.completed)
                        .length,
                  ),
                  SizedBox(width: 8.w),
                  _buildFilterChip(
                    context,
                    'En cours',
                    _allTransactions
                        .where((t) => t.status == TransactionStatus.pending)
                        .length,
                  ),
                  SizedBox(width: 8.w),
                  _buildFilterChip(
                    context,
                    'Échoués',
                    _allTransactions
                        .where((t) => t.status == TransactionStatus.failed)
                        .length,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 8.h),

          // Liste des transactions
          Expanded(
            child: _filteredTransactions.isEmpty
                ? _buildEmptyState(context)
                : ListView.builder(
                    padding: EdgeInsets.all(16.w),
                    itemCount: _filteredTransactions.length,
                    itemBuilder: (context, index) {
                      return TransactionItem(
                        transaction: _filteredTransactions[index],
                        onTap: () => _showTransactionDetails(
                          context,
                          _filteredTransactions[index],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(BuildContext context, String label, int count) {
    final theme = Theme.of(context);
    final isSelected = _selectedFilter == label;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilter = label;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? theme.colorScheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isSelected ? theme.colorScheme.primary : theme.dividerColor,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                color: isSelected ? Colors.white : theme.colorScheme.onSurface,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (count > 0) ...[
              SizedBox(width: 6.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  count.toString(),
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: isSelected
                        ? theme.colorScheme.primary
                        : Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.history_rounded,
            size: 64.sp,
            color: theme.colorScheme.onSurface.withOpacity(0.3),
          ),
          SizedBox(height: 16.h),
          Text(
            'Aucune transaction',
            style: TextStyle(
              fontSize: 16.sp,
              color: theme.colorScheme.onSurface.withOpacity(0.6),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            _selectedFilter == 'Tous'
                ? 'Vos transactions apparaîtront ici'
                : 'Aucune transaction ${_selectedFilter.toLowerCase()}',
            style: TextStyle(
              fontSize: 14.sp,
              color: theme.colorScheme.onSurface.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }

  void _showTransactionDetails(BuildContext context, Transaction transaction) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.4 : 0.2),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              margin: EdgeInsets.only(top: 12.h),
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: isDark ? Colors.white24 : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            // Transaction Details
            TransactionDetails(transaction: transaction),
          ],
        ),
      ),
    );
  }
}
