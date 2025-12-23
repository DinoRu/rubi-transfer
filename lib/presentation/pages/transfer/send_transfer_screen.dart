import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/api_models.dart';
import '../../../data/services/exchange_rate_calculator_service.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/currency_selector.dart';

import '../../../l10n/generated/app_localizations.dart';

import '../../bloc/exchange_rate/exchange_rate_bloc.dart';
import '../../bloc/exchange_rate/exchange_rate_state.dart';
import '../../bloc/quote/quote_bloc.dart';
import '../../bloc/transfer/transfer_bloc.dart';
import '../../bloc/transfer/transfer_state.dart';
import '../../widgets/thousand_input_formatter.dart';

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

  TransferQuoteResponse? _quote;

  // Debouncer pour éviter trop d'appels API
  Timer? _debounceTimer;
  final Duration _debounceDuration = const Duration(milliseconds: 800);

  @override
  void initState() {
    super.initState();
    _amountController.addListener(_onAmountChanged);
  }

  @override
  void dispose() {
    _amountController.removeListener(_onAmountChanged);
    _amountController.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }

  double get _sendAmount =>
      double.tryParse(_amountController.text.replaceAll(' ', '')) ?? 0.0;

  /// Appelé quand l'utilisateur tape un montant
  void _onAmountChanged() {
    // Annuler le timer précédent
    _debounceTimer?.cancel();

    // Valider le formulaire
    _formKey.currentState?.validate();

    // Si montant invalide, reset le quote
    if (_sendAmount <= 0) {
      setState(() {
        _quote = null;
      });
      return;
    }

    // Créer un nouveau timer
    _debounceTimer = Timer(_debounceDuration, () {
      _getQuote();
    });
  }

  /// Obtenir le devis depuis l'API
  void _getQuote() {
    if (_sendAmount <= 0) return;

    context.read<QuoteBloc>().add(
      QuoteGet(
        sendAmount: _sendAmount,
        sendCurrency: _sourceCurrency,
        receiveCurrency: _destinationCurrency,
      ),
    );
  }

  void _onContinue() {
    if (_formKey.currentState?.validate() ?? false) {
      if (_quote == null) {
        return;
      }

      _continueToNextScreen(_quote!);
    }
  }

  void _continueToNextScreen(TransferQuoteResponse quote) {
    // Navigator.pushNamed(context, '/recipient-details', arguments: quote);
    context.push('/recipient-details', extra: quote);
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

    final rateFormatter = NumberFormat.currency(
      symbol: '',
      decimalDigits: 2,
      locale: 'ru_RU',
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.sendMoneyTitle),
        backgroundColor: Colors.transparent,
      ),
      body: MultiBlocListener(
        listeners: [
          // Écouter le TransferBloc pour le quote
          BlocListener<QuoteBloc, QuoteState>(
            listener: (context, state) {
              if (state is QuoteLoaded) {
                setState(() {
                  _quote = state.quote;
                });
              } else if (state is QuoteError) {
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
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: ListView(
            padding: EdgeInsets.all(AppTheme.spacing16.w),
            children: [
              // Exchange Rate Card - Affichage du taux réel
              BlocBuilder<ExchangeRateBloc, ExchangeRateState>(
                builder: (context, state) {
                  double? currentRate;

                  if (state is ExchangeRateLoaded) {
                    try {
                      final rate = state.rates.firstWhere(
                        (r) =>
                            r.fromCurrency == _sourceCurrency &&
                            r.toCurrency == _destinationCurrency,
                      );
                      currentRate = rate.rate;
                    } catch (_) {}
                  }

                  if (_quote != null) {
                    currentRate = _quote!.exchangeRate;
                  }

                  return Container(
                    padding: EdgeInsets.all(20.w),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(
                        isDark ? 0.15 : 0.05,
                      ),
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: AppTheme.primaryColor.withOpacity(
                          isDark ? 0.3 : 0.2,
                        ),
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
                          currentRate != null
                              ? '1 $_sourceCurrency  = ${rateFormatter.format(currentRate)} $_destinationCurrency'
                              : "Chargement...",
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (state is ExchangeRateLoading)
                          Padding(
                            padding: EdgeInsets.only(left: 8.w),
                            child: SizedBox(
                              width: 16.w,
                              height: 16.w,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation(
                                  AppTheme.primaryColor,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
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
                                double.tryParse(value!.replaceAll(' ', '')) ??
                                0;

                            // Valider avec le service
                            final validation =
                                ExchangeRateCalculatorService.validateAmount(
                                  amount: amount,
                                  currency: _sourceCurrency,
                                );
                            if (!validation.isValid) {
                              return validation.errorMessage;
                            }
                            return null;
                          },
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
                            _quote = null;
                          });

                          if (_sendAmount > 0) {
                            _getQuote();
                          }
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
                        child: BlocBuilder<TransferBloc, TransferState>(
                          builder: (context, state) {
                            if (state is TransferLoading) {
                              return Row(
                                children: [
                                  SizedBox(
                                    width: 20.w,
                                    height: 20.w,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                                  SizedBox(width: 12.w),
                                  Text(
                                    'En cours...',
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                ],
                              );
                            }

                            return Text(
                              _quote != null
                                  ? formatter.format(_quote!.receiveAmount)
                                  : '0',
                              style: theme.textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: _quote != null
                                    ? AppTheme.successColor
                                    : (isDark
                                          ? Colors.white54
                                          : AppTheme.textSecondaryColor),
                              ),
                            );
                          },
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
                            _quote = null;
                          });

                          if (_sendAmount > 0) {
                            _getQuote();
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32.h),

              // Transaction Details
              if (_quote != null) ...[
                _buildDetailRow(
                  context,
                  l10n.amountToSend,
                  '${formatter.format(_quote!.sendAmount)} ',
                ),
                SizedBox(height: 12.h),
                _buildDetailRow(
                  context,
                  l10n.transferFees,
                  '${formatter.format(_quote!.fees)} ',
                ),
                SizedBox(height: 12.h),
                Divider(color: isDark ? Colors.white24 : AppTheme.borderColor),
                SizedBox(height: 12.h),
                _buildDetailRow(
                  context,
                  l10n.totalToPay,
                  '${formatter.format(_quote!.totalAmount)} ',
                  isTotal: true,
                ),
                SizedBox(height: 12.h), // Délai de livraison estimé
                if (_quote!.estimatedDeliveryMinutes != null) ...[
                  SizedBox(height: 12.h),
                  _buildDetailRow(
                    context,
                    l10n.estimatedTime,
                    _quote!.estimatedDeliveryMinutes! < 60
                        ? '${_quote!.estimatedDeliveryMinutes} min'
                        : '${(_quote!.estimatedDeliveryMinutes! / 60).ceil()}h',
                  ),
                ],
                SizedBox(height: 32.h),
              ],

              // Continue Button
              BlocBuilder<TransferBloc, TransferState>(
                builder: (context, state) {
                  final isLoading = state is TransferLoading;
                  final canContinue = _quote != null && !isLoading;
                  return ElevatedButton(
                    onPressed: canContinue ? _onContinue : null,
                    child: isLoading
                        ? SizedBox(
                            width: 20.w,
                            height: 20.w,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          )
                        : Text(l10n.continueButton),
                  );
                },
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
                        _quote != null
                            ? l10n.quoteValidUntil(
                                DateFormat('HH:mm').format(_quote!.expiresAt),
                              )
                            : l10n.exchangeRateGuaranteed,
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
