import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:rubbi_transfer_app/l10n/generated/app_localizations.dart';
import 'package:rubbi_transfer_app/presentation/pages/transfer/country_selector_screen.dart';
import '../../../core/data/country_data.dart';
import '../../../core/theme/app_theme.dart';

class PaymentMethodSelectorScreen extends StatefulWidget {
  final double sendAmount;
  final double totalAmount;
  final String sourceCurrency;
  final Country country;
  final String recipientName;
  final String recipientPhone;
  final double fees;
  final double exchangeRate;
  final String receiveCurrency;
  final double receiveAmount;
  final PaymentMethod receiveMethod;
  const PaymentMethodSelectorScreen({
    super.key,
    required this.totalAmount,
    required this.sourceCurrency,
    required this.country,
    required this.recipientName,
    required this.recipientPhone,
    required this.fees,
    required this.exchangeRate,
    required this.receiveCurrency,
    required this.receiveAmount,
    required this.receiveMethod,
    required this.sendAmount,
  });

  @override
  State<PaymentMethodSelectorScreen> createState() =>
      _PaymentMethodSelectorScreenState();
}

class _PaymentMethodSelectorScreenState
    extends State<PaymentMethodSelectorScreen> {
  Country? _selectedCountry;
  PaymentMethod? _selectedPaymentMethod;
  bool _isLoading = false;

  bool get _needsCountrySelection =>
      widget.sourceCurrency == 'XOF' || widget.sourceCurrency == 'XAF';

  List<PaymentMethod> get _paymentMethods {
    if (widget.sourceCurrency == 'RUB') {
      return CountryData.russianPaymentMethods
          .where((method) => method.canBeUsedForPayment)
          .toList();
    }

    return _selectedCountry?.paymentMethods
            .where((method) => method.canBeUsedForPayment)
            .toList() ??
        [];
  }

  bool get _shouldShowPaymentMethods {
    if (!_needsCountrySelection) {
      return true;
    }
    return _selectedCountry != null;
  }

  int get _availableMethodsCount {
    if (_selectedCountry == null) return 0;

    return _selectedCountry!.paymentMethods
        .where(
          (method) =>
              method.paymentAccounts != null &&
              method.paymentAccounts!.isNotEmpty,
        )
        .length;
  }

  Future<void> _selectCountry() async {
    final country = await Navigator.push<Country>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            CountrySelectorScreen(currencyCode: widget.sourceCurrency),
      ),
    );

    if (country != null) {
      setState(() {
        _selectedCountry = country;
        _selectedPaymentMethod = null;
      });
    }
  }

  void _selectPaymentMethod(PaymentMethod method) {
    setState(() {
      _selectedPaymentMethod = method;
    });
  }

  Future<void> _continue() async {
    if (_selectedPaymentMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez sélectionner un mode de paiement'),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 500));

    if (mounted) {
      setState(() => _isLoading = false);
      // TODO: Navigate to confirmation screen
      Navigator.pushReplacementNamed(
        context,
        '/confirmation',
        arguments: {
          'sendAmount': widget.sendAmount.toDouble(),
          'senderMethod': _selectedPaymentMethod,
          'currencyCode': widget.sourceCurrency,
          "countryCode": "RU",
          'recipientName': widget.recipientName,
          'recipientPhone': widget.recipientPhone,
          'recipientCountry': widget.country,
          'totalAmount': widget.totalAmount.toDouble(),
          'exchangeRate': widget.exchangeRate,
          'fees': widget.fees,
          'sendCurrency': widget.sourceCurrency,
          'receiveCurrency': widget.receiveCurrency,
          'receiveAmount': widget.receiveAmount,
          'recipientMethod': widget.receiveMethod,
        },
      );
    }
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

    // Gradient dynamique basé sur le thème
    final primaryGradient = LinearGradient(
      colors: [
        theme.colorScheme.primary,
        theme.colorScheme.primary.withOpacity(0.8),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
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
      //   backgroundColor: theme.scaffoldBackgroundColor,
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(24.w),
              children: [
                // Amount Summary
                Container(
                  padding: EdgeInsets.all(20.w),
                  decoration: BoxDecoration(
                    gradient: primaryGradient,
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
                            l10n.amountToPayLabel,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            '${formatter.format(widget.totalAmount)} ${widget.sourceCurrency}',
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
                ),

                SizedBox(height: 32.h),

                // Country Selection (only for XOF/XAF)
                if (_needsCountrySelection) ...[
                  _buildCountrySelection(theme, isDark, l10n),
                  SizedBox(height: 24.h),
                ],

                // Payment Methods Content
                if (_shouldShowPaymentMethods) ...[
                  // Info Banner
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withOpacity(
                        isDark ? 0.2 : 0.1,
                      ),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: theme.colorScheme.primary.withOpacity(
                          isDark ? 0.4 : 0.3,
                        ),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: theme.colorScheme.primary,
                          size: 24.sp,
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Text(
                            l10n.choosePaymentMethod,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 24.h),

                  // Payment Methods Title
                  Text(
                    l10n.paymentMethodTitle,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Bank Transfers Section
                  if (_paymentMethods.any(
                    (m) => m.type == PaymentMethodType.bankTransfer,
                  )) ...[
                    _buildSectionTitle(
                      theme,
                      isDark,
                      l10n.bankTransfers,
                      Icons.account_balance_rounded,
                    ),
                    SizedBox(height: 12.h),
                    ...(_paymentMethods
                        .where((m) => m.type == PaymentMethodType.bankTransfer)
                        .map(
                          (method) => _buildPaymentMethodCard(
                            method,
                            theme,
                            isDark,
                            l10n,
                          ),
                        )
                        .toList()),
                    SizedBox(height: 24.h),
                  ],

                  // Card Payments Section
                  if (_paymentMethods.any(
                    (m) => m.type == PaymentMethodType.card,
                  )) ...[
                    _buildSectionTitle(
                      theme,
                      isDark,
                      l10n.cardPayments,
                      Icons.credit_card_rounded,
                    ),
                    SizedBox(height: 12.h),
                    ...(_paymentMethods
                        .where((m) => m.type == PaymentMethodType.card)
                        .map(
                          (method) => _buildPaymentMethodCard(
                            method,
                            theme,
                            isDark,
                            l10n,
                          ),
                        )
                        .toList()),
                    SizedBox(height: 24.h),
                  ],

                  // Mobile Money Section (for XOF/XAF countries)
                  if (_selectedCountry?.hasMobileMoney == true) ...[
                    _buildSectionTitle(
                      theme,
                      isDark,
                      'Mobile Money',
                      Icons.phone_iphone_rounded,
                    ),
                    SizedBox(height: 12.h),
                    ...(_paymentMethods
                        .where((m) => m.type == PaymentMethodType.mobileMoney)
                        .map(
                          (method) => _buildPaymentMethodCard(
                            method,
                            theme,
                            isDark,
                            l10n,
                          ),
                        )
                        .toList()),
                  ],
                ] else if (_needsCountrySelection) ...[
                  // Message when country needs to be selected
                  _buildCountrySelectionPrompt(theme, isDark, l10n),
                ],
              ],
            ),
          ),

          // Bottom Button
          Container(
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
                onPressed:
                    _shouldShowPaymentMethods && _selectedPaymentMethod != null
                    ? _continue
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 56.h),
                ),
                child: _isLoading
                    ? SizedBox(
                        width: 24.w,
                        height: 24.w,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : Text(l10n.confirmPayment),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountrySelectionPrompt(
    ThemeData theme,
    bool isDark,
    AppLocalizations l10n,
  ) {
    return Container(
      padding: EdgeInsets.all(32.w),
      margin: EdgeInsets.symmetric(vertical: 24.h),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.05)
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : theme.dividerColor,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.public_rounded,
            size: 64.sp,
            color: isDark
                ? Colors.white.withOpacity(0.3)
                : AppTheme.textSecondaryColor.withOpacity(0.3),
          ),
          SizedBox(height: 16.h),
          Text(
            l10n.selectSendingCountryPrompt,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : AppTheme.textPrimaryColor,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8.h),
          Text(
            l10n.selectSendingCountryMessage,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24.h),
          ElevatedButton(
            onPressed: _selectCountry,
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: Colors.white,
            ),
            child: Text(l10n.chooseSendingCountryButton),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(
    ThemeData theme,
    bool isDark,
    String title,
    IconData icon,
  ) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(isDark ? 0.2 : 0.1),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(icon, size: 20.sp, color: theme.colorScheme.primary),
        ),
        SizedBox(width: 12.w),
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
          ),
        ),
      ],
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
                    _selectedCountry!.flag,
                    style: TextStyle(fontSize: 32.sp),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _selectedCountry!.nameFr,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? Colors.white
                                : AppTheme.textPrimaryColor,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          l10n.availablePaymentMethods(_availableMethodsCount),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: isDark
                                ? Colors.white60
                                : AppTheme.textSecondaryColor,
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

  Widget _buildPaymentMethodCard(
    PaymentMethod method,
    ThemeData theme,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final isSelected = _selectedPaymentMethod?.id == method.id;

    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: InkWell(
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
              // Icon
              Container(
                padding: EdgeInsets.all(14.w),
                decoration: BoxDecoration(
                  color: isSelected
                      ? theme.colorScheme.primary.withOpacity(
                          isDark ? 0.25 : 0.15,
                        )
                      : (isDark
                            ? Colors.white.withOpacity(0.05)
                            : AppTheme.backgroundColor),
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: isSelected
                        ? theme.colorScheme.primary.withOpacity(
                            isDark ? 0.5 : 0.3,
                          )
                        : (isDark
                              ? AppTheme.darkBorderColor
                              : AppTheme.borderColor),
                    width: 1,
                  ),
                ),
                child: Image.asset(
                  method.logo ?? 'assets/images/default.png',
                  width: 40.w,
                  height: 40.w,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(width: 16.w),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      method.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isSelected
                            ? theme.colorScheme.primary
                            : (isDark
                                  ? Colors.white
                                  : AppTheme.textPrimaryColor),
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      method.description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark
                            ? Colors.white70
                            : AppTheme.textSecondaryColor,
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    // Limits
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withOpacity(0.05)
                            : AppTheme.backgroundColor,
                        borderRadius: BorderRadius.circular(6.r),
                        border: Border.all(
                          color: isDark
                              ? AppTheme.darkBorderColor
                              : AppTheme.borderColor,
                          width: 0.5,
                        ),
                      ),
                      child: Text(
                        l10n.paymentLimit(
                          method.minAmount.toInt(),
                          method.maxAmount.toInt(),
                          '₽',
                        ),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: isDark
                              ? Colors.white60
                              : AppTheme.textSecondaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 12.w),

              // Checkmark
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
                    ? Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 18.sp,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
