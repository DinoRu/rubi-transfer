import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rubipay/core/routes/routes.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/api_models.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../bloc/exchange_rate/exchange_rate_bloc.dart';
import '../../bloc/exchange_rate/exchange_rate_event.dart';
import '../../bloc/exchange_rate/exchange_rate_state.dart';
import '../../bloc/transfer/transfer_bloc.dart';
import '../../bloc/transfer/transfer_event.dart';
import '../../bloc/transfer/transfer_state.dart';
import '../../widgets/transaction_detail.dart';
import '../../widgets/transaction_item.dart';
import '../auth/auth/auth_bloc.dart';
import '../auth/auth/auth_state.dart';

class HomeScreen extends StatefulWidget {
  final void Function(int) onNavigateToTab;
  const HomeScreen({super.key, required this.onNavigateToTab});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  bool _isRatesExpanded = false;
  late AnimationController _animationController;
  late Animation<double> _rotationAnimation;
  final Map<String, bool> _invertedRates = {};

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _rotationAnimation = Tween<double>(begin: 0, end: 0.5).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleRates() {
    setState(() {
      _isRatesExpanded = !_isRatesExpanded;
      if (_isRatesExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  void _showTransactionDetails(BuildContext context, Transfer transaction) {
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
            TransferDetails(transfer: transaction),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        String userName = 'Utilisateur';

        if (authState is AuthAuthenticated) {
          userName = authState.user.fullName ?? authState.user.phone;
        } else if (authState is AuthInitial) {
          userName = 'Utilisateur';
        } else if (authState is AuthLoading) {
          userName = "Chargement...";
        }
        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          body: CustomScrollView(
            slivers: [
              // Enhanced App Bar with Action Buttons - Section utilisateur épinglée
              SliverAppBar(
                expandedHeight: 150.h,
                collapsedHeight: 80.h,
                floating: false,
                pinned: true,
                elevation: 0,
                backgroundColor: theme.colorScheme.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(32.r),
                    bottomRight: Radius.circular(32.r),
                  ),
                ),
                // Partie qui reste épinglée lors du scroll
                title: Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          context.push(AppRoutes.personalInfo);
                        },
                        borderRadius: BorderRadius.circular(50),
                        child: CircleAvatar(
                          radius: 20.r,
                          backgroundColor: Colors.white.withOpacity(0.2),
                          child: Icon(
                            Icons.person_rounded,
                            color: Colors.white,
                            size: 26.sp,
                          ),
                        ),
                      ),

                      SizedBox(width: 12.w),
                      // User info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              l10n.hello,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Text(
                              userName,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 16.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                actions: [
                  // Notification button
                  Container(
                    margin: EdgeInsets.only(right: 16.w),
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.notifications_outlined,
                        color: Colors.white,
                        size: 22.sp,
                      ),
                      onPressed: () {},
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: ClipRRect(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(32.r),
                      bottomRight: Radius.circular(32.r),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            theme.colorScheme.primary,
                            theme.colorScheme.primary.withOpacity(0.85),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        image: DecorationImage(
                          image: const AssetImage('assets/icons/globe.png'),
                          fit: BoxFit.cover,
                          opacity: 0.1, // Opacité faible pour un effet subtil
                          colorFilter: ColorFilter.mode(
                            theme.colorScheme.primary.withOpacity(
                              0.5,
                            ), // Teinte violette pour matcher le thème
                            BlendMode
                                .multiply, // Mode de fusion pour intégrer les points
                          ),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: theme.colorScheme.primary.withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: SafeArea(
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(20.w, 50.h, 20.w, 24.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              // Action Buttons
                              Row(
                                children: [
                                  // Exchange Rates Button
                                  Expanded(
                                    child: _buildActionButton(
                                      icon: Icons.currency_exchange_rounded,
                                      label: l10n.rates,
                                      onTap: _toggleRates,
                                      hasArrow: true,
                                    ),
                                  ),
                                  SizedBox(width: 12.w),
                                  // Transfer Button
                                  Expanded(
                                    child: _buildActionButton(
                                      icon: Icons.send_rounded,
                                      label: l10n.transfer,
                                      onTap: () => widget.onNavigateToTab(2),
                                      isPrimary: true,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // Content
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Collapsible Exchange Rates
                    AnimatedSize(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      child: _isRatesExpanded
                          ? _buildExchangeRatesCard(context, l10n)
                          : const SizedBox.shrink(),
                    ),
                    Padding(
                      padding: EdgeInsets.all(AppTheme.spacing16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (!_isRatesExpanded) SizedBox(height: 8.h),
                          // Pending Transfers
                          //   const PendingTransfersBanner(),
                          SizedBox(height: 10.h),
                          // Recent Transactions Header
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                l10n.recentTransactions,
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: isDark
                                      ? Colors.white
                                      : AppTheme.textPrimaryColor,
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  widget.onNavigateToTab(1);
                                },
                                child: Text(
                                  l10n.seeAll,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          //   SizedBox(height: 16.h),
                          // Recent Transactions List
                          _buildRecentTransactions(context),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isPrimary = false,
    bool hasArrow = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: isPrimary ? Colors.white : Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: isPrimary
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isPrimary ? AppTheme.primaryColor : Colors.white,
              size: 20.sp,
            ),
            SizedBox(width: 8.w),
            Text(
              label,
              style: TextStyle(
                color: isPrimary ? AppTheme.primaryColor : Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 14.sp,
              ),
            ),
            if (hasArrow) ...[
              SizedBox(width: 4.w),
              RotationTransition(
                turns: _rotationAnimation,
                child: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: isPrimary ? AppTheme.primaryColor : Colors.white,
                  size: 20.sp,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // NOUVEAU DESIGN - Option 1: Cartes horizontales compactes
  Widget _buildExchangeRatesCard(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    return BlocBuilder<ExchangeRateBloc, ExchangeRateState>(
      builder: (context, state) {
        if (state is ExchangeRateLoading) {
          return Container(
            margin: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
            padding: EdgeInsets.all(40.w),
            child: const Center(child: CircularProgressIndicator()),
          );
        }
        if (state is ExchangeRateLoaded) {
          // Grouper les taux de manière intelligente
          final rubRates = state.rates
              .where((r) => r.fromCurrency == 'RUB')
              .toList();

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
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 6.h,
                      ),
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

                // Exchange Rates List
                if (rubRates.isEmpty)
                  Padding(
                    padding: EdgeInsets.all(20.w),
                    child: Center(
                      child: Text(
                        'Aucun taux disponible',
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  )
                else
                  // Exchange Rates Cards
                  ...rubRates.asMap().entries.map((entry) {
                    final index = entry.key;
                    final rate = entry.value;
                    final isLast = index == rubRates.length - 1;
                    return Column(
                      children: [
                        _buildRateCardItem(context, rate, l10n, state.rates),
                        if (!isLast) SizedBox(height: 12.h),
                      ],
                    );
                  }),
              ],
            ),
          );
        }
        if (state is ExchangeRateError) {
          return Container(
            margin: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Column(
              children: [
                Icon(Icons.error_outline, color: Colors.red, size: 32.sp),
                SizedBox(height: 8.h),
                Text(
                  state.message,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(color: Colors.red),
                ),
                SizedBox(height: 12.h),
                ElevatedButton.icon(
                  onPressed: () {
                    context.read<ExchangeRateBloc>().add(
                      const ExchangeRateRefresh(),
                    );
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Réessayer'),
                ),
              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildRateCardItem(
    BuildContext context,
    ExchangeRate rate,
    AppLocalizations l10n,
    List<ExchangeRate> allRates,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final key = '${rate.fromCurrency}-${rate.toCurrency}';
    final isInverted = _invertedRates[key] ?? false;

    final currentRate = isInverted
        ? allRates.firstWhere(
            (r) =>
                r.fromCurrency == rate.toCurrency &&
                r.toCurrency == rate.fromCurrency,
            orElse: () => ExchangeRate(
              fromCurrency: rate.toCurrency,
              toCurrency: rate.fromCurrency,
              rate: rate.rate > 0 ? 1 / rate.rate : 0.0,
              updatedAt: rate.updatedAt,
            ),
          )
        : rate;
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colorScheme.primary.withOpacity(0.08),
            colorScheme.primary.withOpacity(0.03),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: colorScheme.primary.withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // From Currency
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.fromLabel,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 11.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  currentRate.fromCurrency,
                  style: textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface,
                    fontSize: 15.sp,
                  ),
                ),
              ],
            ),
          ),
          // Arrow Icon
          // Arrow Icon - cliquable
          GestureDetector(
            onTap: () {
              setState(() {
                _invertedRates[key] = !isInverted;
              });
            },
            child: Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: colorScheme.primary.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: AnimatedRotation(
                turns: isInverted ? 1 : 0,
                duration: const Duration(milliseconds: 300),
                child: Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 18.sp,
                  color: colorScheme.primary,
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          // To Currency
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.toLabel,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 11.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  currentRate.toCurrency,
                  style: textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface,
                    fontSize: 15.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          // Rate Value
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: colorScheme.primary,
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.primary.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              currentRate.formattedRate,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: Colors.white,
                fontSize: 16.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentTransactions(BuildContext context) {
    return BlocBuilder<TransferBloc, TransferState>(
      builder: (context, transferState) {
        if (transferState is TransferLoading) {
          return _buildLoadingTransactionItem();
        } else if (transferState is TransferListLoaded) {
          final recentTransfers = transferState.transfers.take(3).toList();

          if (recentTransfers.isEmpty) {
            return _buildEmptyState(context);
          }

          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.only(top: 8.h, bottom: 8.h),
            itemCount: recentTransfers.length,
            itemBuilder: (context, i) {
              return TransferItem(
                transfer: recentTransfers[i],
                onTap: () =>
                    _showTransactionDetails(context, recentTransfers[i]),
              );
            },
          );
        } else if (transferState is TransferError) {
          return _buildErrorState(context, transferState.message);
        } else {
          return _buildEmptyState(context);
        }
      },
    );
  }

  Widget _buildLoadingTransactionItem() {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          // Skeleton pour l'avatar
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 12.w),
          // Skeleton pour le texte
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 120.w,
                  height: 16.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                SizedBox(height: 8.h),
                Container(
                  width: 80.w,
                  height: 14.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: EdgeInsets.all(32.w),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.history_rounded,
              size: 48.sp,
              color: theme.colorScheme.onSurface.withOpacity(0.3),
            ),
            SizedBox(height: 16.h),
            Text(
              // l10n.noRecentTransactions,
              l10n.noTransactions,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.5),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String errorMessage) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(16.w),
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.red.shade100),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, color: Colors.red, size: 20.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              'Erreur de chargement: $errorMessage',
              style: theme.textTheme.bodySmall?.copyWith(color: Colors.red),
            ),
          ),
          TextButton(
            onPressed: () {
              context.read<TransferBloc>().add(const TransferLoadList());
            },
            child: Text(
              'Réessayer',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
