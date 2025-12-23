import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routes/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/api_models.dart';
import '../../../core/navigation/payment_method_args.dart';
import '../../../data/models/payment_models.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../widgets/phone_input_formatter.dart';
import '../../bloc/country/country_bloc.dart';
import '../../bloc/country/country_event.dart';
import '../../bloc/country/country_state.dart';
import '../../bloc/receive_method/receive_method_bloc.dart';
import 'country_selector_screen.dart';

class RecipientDetailsScreen extends StatefulWidget {
  final TransferQuoteResponse quote;

  const RecipientDetailsScreen({super.key, required this.quote});

  @override
  State<RecipientDetailsScreen> createState() => _RecipientDetailsScreenState();
}

class _RecipientDetailsScreenState extends State<RecipientDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _clientNameController = TextEditingController();
  final _phoneController = TextEditingController();
  Country? _selectedCountry;
  PaymentMethod? _selectReceiveMethod;
  bool _isLoading = false;

  bool get _isRussia => widget.quote.receiveCurrency == 'RUB';

  @override
  void initState() {
    super.initState();

    if (_isRussia) {
      context.read<CountryBloc>().add(CountryGetByCode(countryCode: 'RU'));
    }
  }

  @override
  void dispose() {
    _clientNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _selectCountry() async {
    final country = await Navigator.push<Country>(
      context,
      MaterialPageRoute(
        builder: (context) => BlocProvider.value(
          value: context.read<CountryBloc>(),
          child: CountrySelectorScreen(
            currencyCode: widget.quote.receiveCurrency,
            sendToOnly: true,
          ),
        ),
      ),
    );
    if (country != null) {
      setState(() {
        _selectedCountry = country;
        _selectReceiveMethod = null;
        _phoneController.clear();
      });

      // Charger les méthodes de paiement pour ce pays
      context.read<ReceiveMethodBloc>().add(
        ReceiveMethodLoad(countryCode: country.code, activeOnly: true),
      );
    }
  }

  void _selectPaymentMethod(PaymentMethod method) {
    setState(() => _selectReceiveMethod = method);
  }

  Future<void> _continueToPayment() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCountry == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.selectCountryError),
        ),
      );
      return;
    }
    if (_selectReceiveMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.selectMethodError),
        ),
      );
      return;
    }

    // Vérifier que la méthode peut recevoir le montant
    if (widget.quote.receiveAmount < _selectReceiveMethod!.minAmount ||
        widget.quote.receiveAmount > _selectReceiveMethod!.maxAmount) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Le montant doit être entre ${_selectReceiveMethod!.minAmount} et ${_selectReceiveMethod!.maxAmount} ${widget.quote.receiveCurrency}.',
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    setState(() => _isLoading = false);
    final paymentData = PaymentMethodScreenArgs(
      quote: widget.quote,
      country: _selectedCountry!,
      recipientName: _clientNameController.text.trim(),
      recipientPhone: _phoneController.text.trim(),
      receiveMethod: _selectReceiveMethod!,
    );

    context.push(AppRoutes.paymentMethod, extra: paymentData);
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final formatter = NumberFormat.currency(
      symbol: '',
      decimalDigits: 0,
      locale: 'ru_RU',
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.recipientDetailsTitle),
        backgroundColor: colorScheme.surface,
      ),
      body: BlocListener<CountryBloc, CountryState>(
        listener: (context, state) {
          if (state is CountryDetail) {
            setState(() => _selectedCountry = state.country);
            context.read<ReceiveMethodBloc>().add(
              ReceiveMethodLoad(
                countryCode: state.country.code,
                activeOnly: true,
              ),
            );
          }
        },
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: EdgeInsets.all(24.w),
                  children: [
                    _buildAmountSummary(theme, colorScheme, l10n, formatter),
                    SizedBox(height: 32.h),

                    if (!_isRussia)
                      _buildCountrySelection(theme, colorScheme, l10n),
                    if (_selectedCountry != null ||
                        widget.quote.receiveCurrency == 'RUB') ...[
                      SizedBox(height: 32.h),
                      _buildRecipientName(theme, l10n),
                      SizedBox(height: 24.h),
                      _buildPhoneNumber(theme, l10n),
                      SizedBox(height: 32.h),
                      _buildReceiveMethodSelection(theme, colorScheme, l10n),
                    ],
                  ],
                ),
              ),
              _buildBottomButton(theme, colorScheme, l10n),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAmountSummary(
    ThemeData theme,
    ColorScheme colors,
    AppLocalizations l10n,
    NumberFormat formatter,
  ) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colors.primary, colors.primary.withOpacity(0.85)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withOpacity(0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            l10n.amountToSendLabel,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onPrimary.withOpacity(0.9),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            '${formatter.format(widget.quote.sendAmount)} ${widget.quote.sendCurrency}',
            style: theme.textTheme.displaySmall?.copyWith(
              color: colors.onPrimary,
              fontWeight: FontWeight.w900,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            l10n.toCurrency(widget.quote.receiveCurrency),
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onPrimary.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountrySelection(
    ThemeData theme,
    ColorScheme colors,
    AppLocalizations l10n,
  ) {
    final bool isDark = theme.brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.destinationCountry,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 12.h),
        InkWell(
          onTap: _selectCountry,
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: _selectedCountry != null
                    ? colors.primary
                    : isDark
                    ? AppTheme.darkBorderColor
                    : AppTheme.borderColor,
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
                          _selectedCountry!.nameFr!,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        BlocBuilder<ReceiveMethodBloc, ReceiveMethodState>(
                          builder: (context, state) {
                            int methodsCount = 0;
                            if (state is ReceiveMethodLoaded) {
                              methodsCount = state.receiveMethods.length;
                            }
                            return Text(
                              l10n.availableMethods(methodsCount),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurface.withOpacity(0.6),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ] else ...[
                  Icon(
                    Icons.public_rounded,
                    size: 32.sp,
                    color: colors.onSurface.withOpacity(0.5),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Text(
                      l10n.selectCountry,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 20.sp,
                  color: colors.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRecipientName(ThemeData theme, AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.recipientNameLabel,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 12.h),
        TextFormField(
          controller: _clientNameController,
          decoration: InputDecoration(
            labelText: l10n.nameHint,
            hintText: l10n.nameExample,
            prefixIcon: const Icon(Icons.person_outline_rounded),
          ),
          textCapitalization: TextCapitalization.words,
          validator: (value) =>
              (value == null || value.isEmpty) ? l10n.nameRequired : null,
        ),
      ],
    );
  }

  Widget _buildPhoneNumber(ThemeData theme, AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.phoneNumberLabel,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 12.h),
        TextFormField(
          controller: _phoneController,
          decoration: InputDecoration(
            labelText: l10n.phoneHint,
            hintText: _selectedCountry != null
                ? _selectedCountry!.phoneFormatExample
                      .replaceFirst(_selectedCountry!.phoneCode, '')
                      .trim()
                : '07 XX XX XX XX',
            prefixIcon: const Icon(Icons.phone_outlined),
            prefixText: _selectedCountry?.phoneCode != null
                ? '${_selectedCountry!.phoneCode} '
                : '',
            prefixStyle: theme.textTheme.bodyLarge,
          ),
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(
              _selectedCountry?.phoneNumberLength ?? 10,
            ),
            if (_selectedCountry != null)
              PhoneInputFormatter(countryCode: _selectedCountry!.code),
          ],
          validator: (value) {
            if (value == null || value.isEmpty) return l10n.phoneRequired;
            final digitsOnly = value.replaceAll(' ', '');
            final expectedLength = _selectedCountry?.phoneNumberLength ?? 9;
            if (digitsOnly.length < expectedLength) {
              return l10n.phoneInvalid(digitsOnly.length, expectedLength);
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildReceiveMethodSelection(
    ThemeData theme,
    ColorScheme colors,
    AppLocalizations l10n,
  ) {
    final bool isDark = theme.brightness == Brightness.dark;
    return BlocBuilder<ReceiveMethodBloc, ReceiveMethodState>(
      builder: (context, state) {
        if (state is ReceiveMethodLoading) {
          return Center(
            child: Column(
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16.h),
                Text('Chargement ....'),
              ],
            ),
          );
        }
        if (state is ReceiveMethodError) {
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
        if (state is ReceiveMethodLoaded) {
          // Filtrer les méthodes par pays et qui peuvent recevoir
          methods = state.receiveMethods;
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.receiveMethodLabel,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12.h),
            ...methods.map((method) {
              final isSelected = _selectReceiveMethod?.id == method.id;
              return Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: InkWell(
                  onTap: () => _selectPaymentMethod(method),
                  borderRadius: BorderRadius.circular(12.r),
                  child: Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? theme.colorScheme.primary.withOpacity(
                              isDark ? 0.15 : 0.05,
                            )
                          : (isDark
                                ? Colors.white.withOpacity(0.05)
                                : theme.colorScheme.surface),
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: isSelected
                            ? theme.colorScheme.primary
                            : (isDark
                                  ? AppTheme.darkBorderColor
                                  : AppTheme.borderColor),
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
                                method.name,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: isSelected
                                      ? colors.primary
                                      : colors.onSurface,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              //   Text(
                              //     method.description!,
                              //     style: theme.textTheme.bodySmall?.copyWith(
                              //       color: colors.onSurface.withOpacity(0.6),
                              //     ),
                              //   ),
                            ],
                          ),
                        ),
                        if (isSelected)
                          Icon(
                            Icons.check_circle_rounded,
                            color: colors.primary,
                            size: 24.sp,
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }

  /// 🔥 Widget séparé pour gérer proprement l’image / logo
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
                width: 40.w,
                height: 40.w,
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

  Widget _buildBottomButton(
    ThemeData theme,
    ColorScheme colors,
    AppLocalizations l10n,
  ) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: colors.surface,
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
          onPressed: _selectedCountry != null && _selectReceiveMethod != null
              ? _continueToPayment
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: colors.primary,
            foregroundColor: colors.onPrimary,
            minimumSize: Size(double.infinity, 52.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14.r),
            ),
          ),
          child: _isLoading
              ? SizedBox(
                  width: 24.w,
                  height: 24.w,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(colors.onPrimary),
                  ),
                )
              : Text(l10n.continueToPayment),
        ),
      ),
    );
  }
}
