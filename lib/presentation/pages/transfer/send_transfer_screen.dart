import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:rubbi_transfer_app/l10n/generated/app_localizations.dart';
import 'package:rubbi_transfer_app/presentation/widgets/thousand_input_formatter.dart';
import '../../../core/theme/app_theme.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/currency_selector.dart';

class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({super.key});

  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();

  String _sourceCurrency = 'RUB';
  String _destinationCurrency = 'XOF';
  final double _exchangeRate = 7.01; // Mock exchange rate
  final double _commission = 0.015; // 1.5%

  double get _sendAmount =>
      double.tryParse(_amountController.text.replaceAll(' ', '')) ?? 0.0;

  double get _receiveAmount => _sendAmount * _exchangeRate;

  double get _commissionAmount => _sendAmount * _commission;

  double get _totalAmount => _sendAmount + _commissionAmount;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _onContinue() {
    if (_formKey.currentState?.validate() ?? false) {
      // TODO: Navigate to recipient selection
      Navigator.pushNamed(
        context,
        '/recipient-details',
        arguments: {
          'sourceCurrency': _sourceCurrency,
          'currencyCode': _destinationCurrency,
          'sendAmount': _sendAmount,
          'totalAmount': _totalAmount,
          'receiveAmount': _receiveAmount,
          'fees': _commissionAmount,
          'exchangeRate': _exchangeRate,
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;

    final l10n = AppLocalizations.of(context)!;

    final formatter = NumberFormat.currency(
      symbol: '',
      decimalDigits: 0,
      locale: 'ru_RU',
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.sendMoneyTitle),
        backgroundColor: Colors.transparent,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(AppTheme.spacing16.w),
          children: [
            // Exchange Rate Card
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(isDark ? 0.15 : 0.05),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: AppTheme.primaryColor.withOpacity(isDark ? 0.3 : 0.2),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.trending_up_rounded,
                    color: AppTheme.primaryColor,
                    size: 20.sp,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    '1 $_sourceCurrency = ${formatter.format(_exchangeRate)} $_destinationCurrency',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),

            // You Send Section
            Text(
              l10n.youSend,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : AppTheme.textPrimaryColor,
              ),
            ),
            SizedBox(height: 12.h),

            // Container unifié pour le montant et la devise
            Container(
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withOpacity(0.1)
                      : AppTheme.borderColor,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: CustomTextField(
                        controller: _amountController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          ThousandsSeparatorInputFormatter(),
                        ],
                        hint: '0',
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return l10n.enterAmount;
                          }
                          final amount =
                              double.tryParse(value!.replaceAll(' ', '')) ?? 0;
                          if (amount < 1000) {
                            return l10n.minimumAmount;
                          }
                          if (amount > 600000) {
                            return l10n.maximumAmount;
                          }
                          return null;
                        },
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                  ),

                  // Séparateur vertical
                  Container(
                    width: 1,
                    height: 40.h,
                    color: isDark
                        ? Colors.white.withOpacity(0.1)
                        : AppTheme.borderColor,
                  ),

                  // Sélecteur de devise
                  Expanded(
                    child: CurrencySelector(
                      key: ValueKey(_sourceCurrency),
                      selectedCurrency: _sourceCurrency,
                      onChanged: (currency) {
                        setState(() {
                          _sourceCurrency = currency;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),

            // Recipient Receives Section
            Text(
              l10n.recipientReceives,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : AppTheme.textPrimaryColor,
              ),
            ),
            SizedBox(height: 12.h),

            // Container unifié pour le montant reçu et la devise
            Container(
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withOpacity(0.1)
                      : AppTheme.borderColor,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 16.h,
                      ),
                      child: Text(
                        formatter.format(_receiveAmount),
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.successColor,
                        ),
                      ),
                    ),
                  ),

                  // Séparateur vertical
                  Container(
                    width: 1,
                    height: 40.h,
                    color: isDark
                        ? Colors.white.withOpacity(0.1)
                        : AppTheme.borderColor,
                  ),

                  // Sélecteur de devise
                  Expanded(
                    child: CurrencySelector(
                      key: ValueKey(_destinationCurrency),
                      selectedCurrency: _destinationCurrency,
                      onChanged: (currency) {
                        setState(() {
                          _destinationCurrency = currency;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.h),

            // Transaction Details
            _buildDetailRow(
              context,
              l10n.amountToSend,
              '${formatter.format(_sendAmount)} $_sourceCurrency',
            ),
            SizedBox(height: 12.h),
            _buildDetailRow(
              context,
              l10n.transferFees,
              '${formatter.format(_commissionAmount)} $_sourceCurrency',
            ),
            SizedBox(height: 12.h),
            Divider(color: isDark ? Colors.white24 : AppTheme.borderColor),
            SizedBox(height: 12.h),
            _buildDetailRow(
              context,
              l10n.totalToPay,
              '${formatter.format(_totalAmount)} $_sourceCurrency',
              isTotal: true,
            ),
            SizedBox(height: 32.h),

            // Continue Button
            ElevatedButton(
              onPressed: _sendAmount > 0 ? _onContinue : null,
              child: Text(l10n.continueButton),
            ),
            SizedBox(height: 16.h),

            // Info Text
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: AppTheme.infoColor.withOpacity(isDark ? 0.15 : 0.05),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: AppTheme.infoColor,
                    size: 20.sp,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      l10n.exchangeRateGuaranteed,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.infoColor,
                      ),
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

  Widget _buildDetailRow(
    BuildContext context,
    String label,
    String value, {
    bool isTotal = false,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: isTotal
                ? (isDark ? Colors.white : AppTheme.textPrimaryColor)
                : (isDark ? Colors.white70 : AppTheme.textSecondaryColor),
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
        Text(
          value,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : AppTheme.textPrimaryColor,
          ),
        ),
      ],
    );
  }
}
