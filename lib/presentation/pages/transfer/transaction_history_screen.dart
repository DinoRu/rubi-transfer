import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../data/models/api_models.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../bloc/transfer/transfer_bloc.dart';
import '../../bloc/transfer/transfer_event.dart';
import '../../bloc/transfer/transfer_state.dart';
import '../../widgets/transaction_detail.dart';
import '../../widgets/transaction_item.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  final RefreshController _refreshController = RefreshController(
    initialRefresh: false,
  );
  String _selectedFilter = 'Tous';

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  void _onRefresh() {
    context.read<TransferBloc>().add(const TransferLoadList());
  }

  void _onLoadMore() {
    final state = context.read<TransferBloc>().state;
    if (state is TransferListLoaded && state.hasMore) {
      context.read<TransferBloc>().add(
        TransferLoadList(page: state.currentPage + 1),
      );
    } else {
      _refreshController.loadComplete();
    }
  }

  void _onFilterChanged(String filter) {
    setState(() => _selectedFilter = filter);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.transactionHistory),
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: theme.colorScheme.onSurface,
      ),
      body: Column(
        children: [
          // Filtres
          //   _buildFilterBar(context, l10n),
          SizedBox(height: 8.h),

          // Liste + État
          Expanded(
            child: BlocConsumer<TransferBloc, TransferState>(
              listener: (context, state) {
                if (state is TransferListLoaded) {
                  _refreshController.refreshCompleted();
                  _refreshController.loadComplete();
                } else if (state is TransferError) {
                  _refreshController.refreshFailed();
                  _refreshController.loadFailed();
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              builder: (context, state) {
                if (state is TransferLoading && state.message != null) {
                  return _buildLoadingState();
                }

                if (state is TransferListLoaded) {
                  final transfers = _applyFilter(state.transfers);
                  if (transfers.isEmpty) {
                    return _buildEmptyState(context, l10n);
                  }

                  return SmartRefresher(
                    controller: _refreshController,
                    enablePullDown: true,
                    enablePullUp: state.hasMore,
                    onRefresh: _onRefresh,
                    onLoading: _onLoadMore,
                    child: ListView.builder(
                      padding: EdgeInsets.all(16.w),
                      itemCount: transfers.length,
                      itemBuilder: (context, index) {
                        final transfer = transfers[index];
                        return TransferItem(
                          transfer: transfer,
                          onTap: () =>
                              _showTransactionDetails(context, transfer),
                        );
                      },
                    ),
                  );
                }

                if (state is TransferError) {
                  return _buildErrorState(context, state.message, l10n);
                }

                return _buildLoadingState();
              },
            ),
          ),
        ],
      ),
    );
  }

  List<Transfer> _applyFilter(List<Transfer> transfers) {
    switch (_selectedFilter) {
      case 'Terminés':
        return transfers.where((t) => t.status.isCompleted).toList();
      case 'En cours':
        return transfers.where((t) => t.status.isAwaitingPayment).toList();
      case 'Échoués':
        return transfers.where((t) => t.status.isFailed).toList();
      case 'Annulés':
        return transfers.where((t) => t.status.isCancelled).toList();
      default:
        return transfers;
    }
  }

  Widget _buildFilterBar(BuildContext context, AppLocalizations l10n) {
    return BlocBuilder<TransferBloc, TransferState>(
      builder: (context, state) {
        final counts = _getFilterCounts(state);
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip(
                  context,
                  l10n.allTransactions,
                  counts['all'] ?? 0,
                ),
                SizedBox(width: 8.w),
                _buildFilterChip(
                  context,
                  l10n.completedTransactions,
                  counts['completed'] ?? 0,
                ),
                SizedBox(width: 8.w),
                _buildFilterChip(context, 'En cours', counts['pending'] ?? 0),
                SizedBox(width: 8.w),
                _buildFilterChip(context, 'Échoués', counts['failed'] ?? 0),
                SizedBox(width: 8.w),
                _buildFilterChip(context, 'Annulés', counts['cancelled'] ?? 0),
              ],
            ),
          ),
        );
      },
    );
  }

  Map<String, int> _getFilterCounts(TransferState state) {
    if (state is! TransferListLoaded) {
      return {'all': 0, 'completed': 0, 'pending': 0, 'failed': 0};
    }
    return {
      'all': state.total,
      'completed': state.completedTransfers.length,
      'pending': state.awaitingPaymentTransfers.length,
      'failed': state.failedTransfers.length,
    };
  }

  Widget _buildFilterChip(BuildContext context, String label, int count) {
    final theme = Theme.of(context);
    final isSelected = _selectedFilter == label;

    return GestureDetector(
      onTap: () => _onFilterChanged(label),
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

  Widget _buildLoadingState() {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildEmptyState(BuildContext context, AppLocalizations l10n) {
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
            l10n.noTransactions,
            style: TextStyle(
              fontSize: 16.sp,
              color: theme.colorScheme.onSurface.withOpacity(0.6),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            _selectedFilter == 'Tous'
                ? l10n.noTransactionsYet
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

  Widget _buildErrorState(
    BuildContext context,
    String message,
    AppLocalizations l10n,
  ) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 48.sp, color: Colors.red),
          SizedBox(height: 16.h),
          Text(message, textAlign: TextAlign.center),
          SizedBox(height: 16.h),
          ElevatedButton(onPressed: _onRefresh, child: Text(l10n.retry)),
        ],
      ),
    );
  }

  void _showTransactionDetails(BuildContext context, Transfer transfer) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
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
            Container(
              margin: EdgeInsets.only(top: 12.h),
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: isDark ? Colors.white24 : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            TransferDetails(transfer: transfer),
          ],
        ),
      ),
    );
  }
}
