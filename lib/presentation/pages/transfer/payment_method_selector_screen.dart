import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/navigation/payment_method_args.dart';
import '../../../core/routes/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/api_models.dart';
import '../../../data/models/payment_models.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../bloc/payment_account/payment_account_bloc.dart';
import '../../bloc/payment_method/payment_method_bloc.dart';
import '../../bloc/payment_method/payment_method_event.dart';
import '../../bloc/payment_method/payment_method_state.dart';
import '../../bloc/transfer_action/transfer_action_bloc.dart';
import 'country_selector_screen.dart';

class PaymentMethodSelectorScreen extends StatefulWidget {
  final PaymentMethodScreenArgs paymentData;

  const PaymentMethodSelectorScreen({super.key, required this.paymentData});

  @override
  State<PaymentMethodSelectorScreen> createState() =>
      _PaymentMethodSelectorScreenState();
}

class _PaymentMethodSelectorScreenState
    extends State<PaymentMethodSelectorScreen> {
  Country? _selectedCountry;
  PaymentMethod? _selectedPaymentMethod;
  PaymentAccountPublic? _paymentAccount;
  final bool _isLoading = false;
  bool _isLoadingAccount = false;
  bool _isCreatingTransfer = false;

  bool get _needsCountrySelection =>
      widget.paymentData.quote.sendCurrency == 'XOF' ||
      widget.paymentData.quote.sendCurrency == 'XAF';

  @override
  void initState() {
    super.initState();
    // Charger les méthodes d'envoi
    if (!_needsCountrySelection) {
      // Pour RUB, charger directement les méthodes
      context.read<PaymentMethodBloc>().add(
        PaymentMethodLoadSend(countryCode: 'RU'),
      );
    }
  }

  /// Fonction plus simple et directe
  String fixLocalhost(String url) {
    if (kReleaseMode) return url;

    // Seulement pour Android en développement
    if (!kIsWeb && Platform.isAndroid) {
      if (url.contains('localhost')) {
        return url.replaceAll('localhost', '192.168.88.107');
      }
      if (url.contains('127.0.0.1')) {
        return url.replaceAll('127.0.0.1', '10.0.2.2');
      }
    }

    return url;
  }

  Future<void> _selectCountry() async {
    final country = await Navigator.push<Country>(
      context,
      MaterialPageRoute(
        builder: (context) => CountrySelectorScreen(
          currencyCode: widget.paymentData.quote.sendCurrency,
          sendFromOnly: true, // Pays d'envoi uniquement
        ),
      ),
    );

    if (country != null) {
      setState(() {
        _selectedCountry = country;
        _selectedPaymentMethod = null;
        _paymentAccount = null;
      });

      // Charger les méthodes de paiement pour ce pays
      context.read<PaymentMethodBloc>().add(
        PaymentMethodLoadSend(countryCode: country.code),
      );
    }
  }

  void _selectPaymentMethod(PaymentMethod method) {
    setState(() {
      _selectedPaymentMethod = method;
    });

    // Obtenir un compte pour ce montant
    _getAccountForTransfer(method);
  }

  Future<void> _getAccountForTransfer(PaymentMethod method) async {
    setState(() => _isLoadingAccount = true);

    context.read<PaymentAccountBloc>().add(
      PaymentAccountGetForTransfer(
        paymentMethodId: method.id,
        amount: widget.paymentData.quote.sendAmount,
      ),
    );
  }

  /// ✅ CRÉER LE TRANSFERT AUTOMATIQUEMENT
  Future<void> _createAndContinue(AppLocalizations l10n) async {
    if (_selectedPaymentMethod == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.pleaseSelectPaymentMethod)));
      return;
    }

    if (_paymentAccount == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.paymentAccountUnavailable),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isCreatingTransfer = true);

    // Créer le transfert via API
    final transferRequest = TransferCreateRequest(
      sendAmount: widget.paymentData.quote.sendAmount,
      sendCurrencyCode: widget.paymentData.quote.sendCurrency,
      receiveAmount: widget.paymentData.quote.receiveAmount,
      receiveCurrencyCode: widget.paymentData.quote.receiveCurrency,
      exchangeRate: widget.paymentData.quote.exchangeRate,
      fees: widget.paymentData.quote.fees,
      recipientName: widget.paymentData.recipientName,
      recipientPhone: widget.paymentData.recipientPhone,
      recipientCountryCode: widget.paymentData.country.code,
      senderPaymentMethodId: _selectedPaymentMethod!.id,
      recipientPaymentMethodId: widget.paymentData.receiveMethod.id,
    );

    context.read<TransferActionBloc>().add(
      TransferActionCreate(request: transferRequest),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    final formatter = NumberFormat.currency(
      symbol: '',
      decimalDigits: 0,
      locale: 'ru_RU',
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.paymentMethods,
          style: TextStyle(
            color: isDark ? Colors.white : AppTheme.textPrimaryColor,
          ),
        ),
        backgroundColor: theme.colorScheme.surface,
        iconTheme: IconThemeData(
          color: isDark ? Colors.white : AppTheme.textPrimaryColor,
        ),
        elevation: 0,
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<PaymentAccountBloc, PaymentAccountState>(
            listener: (context, state) {
              if (state is PaymentAccountLoaded) {
                setState(() {
                  _paymentAccount = state.account;
                  _isLoadingAccount = false;
                });
              } else if (state is PaymentAccountError) {
                setState(() => _isLoadingAccount = false);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
          ),
          BlocListener<TransferActionBloc, TransferActionState>(
            listener: (context, state) {
              if (state is TransferActionCreated) {
                setState(() => _isCreatingTransfer = false);
                // Naviguer vers l'écran de confirmation avec le transfert créé
                context.go(
                  AppRoutes.confirmation,
                  extra: {
                    "transfer": state.transfer,
                    "paymentAccount": _paymentAccount!,
                  },
                );
              } else if (state is TransferActionFailure) {
                setState(() => _isCreatingTransfer = false);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
          ),
        ],
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(24.w),
                children: [
                  // Amount Summary
                  _buildAmountSummary(theme, formatter, l10n),
                  SizedBox(height: 32.h),

                  // Country Selection (only for XOF/XAF)
                  if (_needsCountrySelection) ...[
                    _buildCountrySelection(theme, isDark, l10n),
                    SizedBox(height: 24.h),
                  ],

                  // Payment Methods
                  _buildPaymentMethods(theme, isDark, l10n),
                ],
              ),
            ),

            // Bottom Button
            _buildBottomButton(theme, l10n),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountSummary(
    ThemeData theme,
    NumberFormat formatter,
    AppLocalizations l10n,
  ) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primary.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.amountToPay,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                '${formatter.format(widget.paymentData.quote.totalAmount)} ${widget.paymentData.quote.sendCurrency}',
                style: theme.textTheme.displaySmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.payment_rounded,
              color: Colors.white,
              size: 32.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountrySelection(
    ThemeData theme,
    bool isDark,
    AppLocalizations l10n,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.sendingCountry,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : AppTheme.textPrimaryColor,
          ),
        ),
        SizedBox(height: 12.h),
        InkWell(
          onTap: _selectCountry,
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(0.05)
                  : theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: _selectedCountry != null
                    ? theme.colorScheme.primary
                    : (isDark
                          ? Colors.white.withOpacity(0.1)
                          : theme.dividerColor),
                width: _selectedCountry != null ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                if (_selectedCountry != null) ...[
                  Text(
                    _selectedCountry!.flagEmoji,
                    style: TextStyle(fontSize: 32.sp),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _selectedCountry!.displayName,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? Colors.white
                                : AppTheme.textPrimaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ] else ...[
                  Icon(
                    Icons.public_rounded,
                    size: 32.sp,
                    color: isDark
                        ? Colors.white.withOpacity(0.4)
                        : AppTheme.textSecondaryColor.withOpacity(0.4),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Text(
                      l10n.selectCountry,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: isDark
                            ? Colors.white60
                            : AppTheme.textSecondaryColor,
                      ),
                    ),
                  ),
                ],
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 20.sp,
                  color: isDark
                      ? Colors.white.withOpacity(0.4)
                      : AppTheme.textSecondaryColor.withOpacity(0.4),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentMethods(
    ThemeData theme,
    bool isDark,
    AppLocalizations l10n,
  ) {
    return BlocBuilder<PaymentMethodBloc, PaymentMethodState>(
      builder: (context, state) {
        if (state is PaymentMethodLoading &&
            state is! PaymentMethodAccountLoading) {
          return Center(
            child: Column(
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16.h),
                Text('Chargement des méthodes...'),
              ],
            ),
          );
        }

        if (state is PaymentMethodError) {
          return Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Icon(Icons.error_outline, color: Colors.red),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    state.message,
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),
          );
        }

        List<PaymentMethod> methods = [];
        if (state is PaymentMethodLoaded) {
          methods = state.methods;
        }
        final isAccountLoading = state is PaymentMethodAccountLoading;

        if (methods.isEmpty && !isAccountLoading) {
          return Container(
            padding: EdgeInsets.all(32.w),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(0.05)
                  : theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.payment_outlined,
                  size: 64.sp,
                  color: isDark
                      ? Colors.white.withOpacity(0.3)
                      : AppTheme.textSecondaryColor.withOpacity(0.3),
                ),
                SizedBox(height: 16.h),
                Text(
                  l10n.noPaymentMethodAvailable,
                  style: theme.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.paymentMethod,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : AppTheme.textPrimaryColor,
              ),
            ),
            SizedBox(height: 16.h),

            // Grouper par type
            ...methods.map(
              (method) => Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: _buildPaymentMethodCard(method, theme, isDark, l10n),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildMethodLogo(PaymentMethod method) {
    final bool hasUrl =
        method.logoUrl != null &&
        (method.logoUrl!.startsWith("http") ||
            method.logoUrl!.startsWith("https"));

    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.r),
        child: hasUrl
            ? Image.network(
                fixLocalhost(method.logoUrl!),
                width: 45.w,
                height: 45.w,
                fit: BoxFit.cover,
              )
            : Image.asset(
                'assets/images/default.png',
                width: 40.w,
                height: 40.w,
                fit: BoxFit.contain,
              ),
      ),
    );
  }

  Widget _buildPaymentMethodCard(
    PaymentMethod method,
    ThemeData theme,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final isSelected = _selectedPaymentMethod?.id == method.id;

    return InkWell(
      onTap: () => _selectPaymentMethod(method),
      borderRadius: BorderRadius.circular(16.r),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.colorScheme.primary.withOpacity(isDark ? 0.15 : 0.05)
              : (isDark
                    ? Colors.white.withOpacity(0.05)
                    : theme.colorScheme.surface),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected
                ? theme.colorScheme.primary
                : (isDark ? AppTheme.darkBorderColor : AppTheme.borderColor),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: theme.colorScheme.primary.withOpacity(
                      isDark ? 0.2 : 0.1,
                    ),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Row(
          children: [
            _buildMethodLogo(method),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    method.displayName,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? theme.colorScheme.primary
                          : (isDark ? Colors.white : AppTheme.textPrimaryColor),
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    method.displayDescription,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: isDark
                          ? Colors.white70
                          : AppTheme.textSecondaryColor,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 28.w,
              height: 28.w,
              decoration: BoxDecoration(
                color: isSelected
                    ? theme.colorScheme.primary
                    : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? theme.colorScheme.primary
                      : (isDark
                            ? AppTheme.darkBorderColor
                            : AppTheme.borderColor),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Icon(Icons.check_rounded, color: Colors.white, size: 18.sp)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  //   Widget _buildPaymentAccountInfo(
  //     ThemeData theme,
  //     bool isDark,
  //     AppLocalizations l10n,
  //   ) {
  //     return Container(
  //       padding: EdgeInsets.all(20.w),
  //       decoration: BoxDecoration(
  //         color: theme.colorScheme.primary.withOpacity(isDark ? 0.1 : 0.05),
  //         borderRadius: BorderRadius.circular(16.r),
  //         border: Border.all(
  //           color: theme.colorScheme.primary.withOpacity(isDark ? 0.3 : 0.2),
  //           width: 1,
  //         ),
  //       ),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Row(
  //             children: [
  //               Icon(
  //                 Icons.info_outline,
  //                 color: theme.colorScheme.primary,
  //                 size: 24.sp,
  //               ),
  //               SizedBox(width: 12.w),
  //               Text(
  //                 'Coordonnées de paiement',
  //                 style: theme.textTheme.titleMedium?.copyWith(
  //                   fontWeight: FontWeight.w600,
  //                   color: theme.colorScheme.primary,
  //                 ),
  //               ),
  //             ],
  //           ),
  //           SizedBox(height: 16.h),
  //           _buildAccountDetail('Nom', _paymentAccount!.accountName, theme),
  //           if (_paymentAccount!.bankName != null) ...[
  //             SizedBox(height: 12.h),
  //             _buildAccountDetail('Banque', _paymentAccount!.bankName!, theme),
  //           ],
  //           if (_paymentAccount!.instructions != null) ...[
  //             SizedBox(height: 12.h),
  //             Container(
  //               padding: EdgeInsets.all(12.w),
  //               decoration: BoxDecoration(
  //                 color: isDark
  //                     ? Colors.white.withOpacity(0.05)
  //                     : Colors.white.withOpacity(0.5),
  //                 borderRadius: BorderRadius.circular(8.r),
  //               ),
  //               child: Text(
  //                 _paymentAccount!.instructions!,
  //                 style: theme.textTheme.bodySmall?.copyWith(
  //                   color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ],
  //       ),
  //     );
  //   }

  //   Widget _buildAccountDetail(String label, String value, ThemeData theme) {
  //     return Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         Text(
  //           label,
  //           style: theme.textTheme.bodyMedium?.copyWith(
  //             color: theme.colorScheme.onSurface.withOpacity(0.7),
  //           ),
  //         ),
  //         Text(
  //           value,
  //           style: theme.textTheme.bodyMedium?.copyWith(
  //             fontWeight: FontWeight.w600,
  //           ),
  //         ),
  //       ],
  //     );
  //   }

  Widget _buildBottomButton(ThemeData theme, AppLocalizations l10n) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: ElevatedButton(
          onPressed:
              _selectedPaymentMethod != null &&
                  !_isLoadingAccount &&
                  !_isCreatingTransfer
              ? () => _createAndContinue(l10n)
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.colorScheme.primary,
            foregroundColor: Colors.white,
            minimumSize: Size(double.infinity, 56.h),
          ),
          child: _isLoading || _isLoadingAccount
              ? SizedBox(
                  width: 24.w,
                  height: 24.w,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : Text(l10n.confirmPayment),
        ),
      ),
    );
  }

  IconData _getMethodIcon(PaymentMethodType type) {
    switch (type) {
      case PaymentMethodType.mobileMoney:
        return Icons.phone_android_rounded;
      case PaymentMethodType.bankTransfer:
        return Icons.account_balance_rounded;
      case PaymentMethodType.card:
        return Icons.credit_card_rounded;
      case PaymentMethodType.cash:
        return Icons.money_rounded;
      case PaymentMethodType.wallet:
        return Icons.account_balance_wallet_rounded;
    }
  }
}
