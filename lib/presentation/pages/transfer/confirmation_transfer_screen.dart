import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/data/country_data.dart';
import 'package:intl/intl.dart';
import '../../../data/models/transfer_model.dart';
import '../../../data/services/transfer_service.dart';
import '../../widgets/card_formatter.dart';
import 'payment_helper_screen.dart';
import 'transfer_success_screen.dart';

class ConfirmationScreen extends StatefulWidget {
  final double sendAmount;
  final String sendCurrency;
  final double receiveAmount;
  final String receiveCurrency;
  final Country recipientCountry;
  final String recipientName;
  final String recipientPhone;
  final PaymentMethod recipientMethod;
  final PaymentMethod senderMethod;
  final double exchangeRate;
  final double fees;
  final double totalAmount;
  final String? existingTransferId; // Pour reprendre un transfert existant

  const ConfirmationScreen({
    super.key,
    required this.sendAmount,
    required this.sendCurrency,
    required this.receiveAmount,
    required this.receiveCurrency,
    required this.recipientCountry,
    required this.recipientName,
    required this.recipientPhone,
    required this.recipientMethod,
    required this.senderMethod,
    required this.exchangeRate,
    required this.fees,
    required this.totalAmount,
    this.existingTransferId,
  });

  @override
  State<ConfirmationScreen> createState() => _ConfirmationScreenState();
}

class _ConfirmationScreenState extends State<ConfirmationScreen> {
  bool _isProcessing = false;
  bool _termsAccepted = false;
  bool _paymentConfirmed = false;
  bool _isSaving = false;

  Transfer? _currentTransfer;
  bool _hasUnsavedChanges = true;

  String get estimatedTime {
    if (widget.recipientMethod.type == PaymentMethodType.mobileMoney) {
      return '2-5 minutes';
    } else if (widget.recipientMethod.type == PaymentMethodType.bankTransfer) {
      return '1-2 heures';
    }
    return '5-10 minutes';
  }

  PaymentAccount? get _paymentAccount {
    return widget.senderMethod.defaultPaymentAccount;
  }

  @override
  void initState() {
    super.initState();
    // Sauvegarder automatiquement dès l'arrivée sur la page
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _autoSaveTransfer();
    });
  }

  /// Sauvegarde automatique du transfert en arrivant sur la page
  Future<void> _autoSaveTransfer() async {
    // Si c'est un transfert existant, le charger
    if (widget.existingTransferId != null) {
      await _loadExistingTransfer();
      return;
    }

    setState(() => _isSaving = true);

    try {
      final transferService = await TransferService.getInstance();

      final transfer = Transfer.draft(
        sendAmount: widget.sendAmount,
        sendCurrency: widget.sendCurrency,
        receiveAmount: widget.receiveAmount,
        receiveCurrency: widget.receiveCurrency,
        recipientName: widget.recipientName,
        recipientPhone: widget.recipientPhone,
        recipientCountry: widget.recipientCountry,
        recipientMethod: widget.recipientMethod,
        senderMethod: widget.senderMethod,
        paymentAccountId: _paymentAccount?.id,
        exchangeRate: widget.exchangeRate,
        fees: widget.fees,
      ).copyWith(status: TransferStatus.awaitingPayment);

      _currentTransfer = await transferService.saveTransfer(transfer);

      setState(() {
        _isSaving = false;
        _hasUnsavedChanges = false;
      });

      // Afficher une notification de succès
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                SizedBox(width: 8.w),
                const Expanded(
                  child: Text(
                    'Transfert sauvegardé. Vous pouvez revenir plus tard pour confirmer.',
                  ),
                ),
              ],
            ),
            backgroundColor: AppTheme.successColor,
            duration: const Duration(seconds: 4),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }

      print('✅ Transfert auto-sauvegardé: ${_currentTransfer!.id}');
    } catch (e) {
      print('❌ Erreur lors de la sauvegarde: $e');
      setState(() => _isSaving = false);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur lors de la sauvegarde: $e'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }

  /// Charger un transfert existant
  Future<void> _loadExistingTransfer() async {
    setState(() => _isSaving = true);

    try {
      final transferService = await TransferService.getInstance();
      _currentTransfer = await transferService.getTransferById(
        widget.existingTransferId!,
      );

      if (_currentTransfer != null) {
        setState(() {
          _isSaving = false;
          _hasUnsavedChanges = false;
        });

        print('✅ Transfert existant chargé: ${_currentTransfer!.id}');
      }
    } catch (e) {
      print('❌ Erreur lors du chargement: $e');
      setState(() => _isSaving = false);
    }
  }

  /// Gérer la sortie de la page
  Future<bool> _onWillPop() async {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Si le paiement est confirmé ou en cours de traitement, ne pas bloquer
    if (_paymentConfirmed || _isProcessing) {
      return true;
    }

    // Afficher un dialogue de confirmation
    final shouldLeave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: Row(
          children: [
            Icon(
              Icons.info_outline_rounded,
              color: AppTheme.warningColor,
              size: 24.sp,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                'Quitter la confirmation ?',
                style: TextStyle(
                  color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Votre transfert est sauvegardé.',
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : AppTheme.textPrimaryColor,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              'Vous pouvez retrouver ce transfert dans la section "Transferts en attente" pour le confirmer plus tard après avoir effectué le paiement.',
              style: TextStyle(
                fontSize: 14.sp,
                color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
                height: 1.4,
              ),
            ),
            SizedBox(height: 16.h),
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(isDark ? 0.2 : 0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.lightbulb_outline_rounded,
                    color: AppTheme.primaryColor,
                    size: 18.sp,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      'ID: ${_currentTransfer?.id ?? "Non disponible"}',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontFamily: 'monospace',
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              'Rester',
              style: TextStyle(
                color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
            ),
            child: const Text(
              'Quitter',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );

    // Si l'utilisateur veut quitter, le rediriger vers HomeScreen
    if (shouldLeave == true) {
      // Rediriger vers HomeScreen en supprimant toute la pile de navigation
      Navigator.of(context).popUntil((route) => route.isFirst);
      return false;
    }

    return false; // Rester sur la page
  }

  Future<void> _confirmTransfer() async {
    if (!_termsAccepted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez accepter les conditions'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (!_paymentConfirmed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Veuillez confirmer que vous avez effectué le paiement',
          ),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _isProcessing = true);

    try {
      // Mettre à jour le statut du transfert
      if (_currentTransfer != null) {
        final transferService = await TransferService.getInstance();
        await transferService.updateTransferStatus(
          _currentTransfer!.id,
          TransferStatus.paymentReceived,
        );
      }

      // Simuler l'appel API
      await Future.delayed(const Duration(seconds: 3));

      if (mounted) {
        setState(() => _isProcessing = false);

        // Marquer comme complété
        if (_currentTransfer != null) {
          final transferService = await TransferService.getInstance();
          await transferService.updateTransferStatus(
            _currentTransfer!.id,
            TransferStatus.completed,
            transactionId: 'RTF${DateTime.now().millisecondsSinceEpoch}',
          );
        }

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => TransferSuccessScreen(
              transactionId:
                  _currentTransfer?.transactionId ??
                  'RTF${DateTime.now().millisecondsSinceEpoch}',
              sendAmount: widget.sendAmount,
              sendCurrency: widget.sendCurrency,
              receiveAmount: widget.receiveAmount,
              receiveCurrency: widget.receiveCurrency,
              recipientName: widget.recipientName,
              recipientPhone: widget.recipientPhone,
              recipientCountry: widget.recipientCountry,
              recipientMethod: widget.recipientMethod,
              estimatedTime: estimatedTime,
            ),
          ),
        );
      }
    } catch (e) {
      setState(() => _isProcessing = false);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur: $e'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }

  void _openPaymentHelp() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PaymentHelpScreen(paymentMethod: widget.senderMethod.name),
      ),
    );
  }

  void _copyToClipboard(String text) {
    // Implémentez la logique de copie ici
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$text copié dans le presse-papier'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text(
            'Confirmer le transfert',
            style: TextStyle(
              color: isDark ? Colors.white : AppTheme.textPrimaryColor,
            ),
          ),
          iconTheme: IconThemeData(
            color: isDark ? Colors.white : AppTheme.textPrimaryColor,
          ),
          actions: [
            if (_currentTransfer != null)
              IconButton(
                icon: Icon(
                  Icons.info_outline_rounded,
                  color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                ),
                tooltip: 'Info transfert',
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      backgroundColor: theme.colorScheme.surface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      title: Text(
                        'Informations',
                        style: TextStyle(
                          color: isDark
                              ? Colors.white
                              : AppTheme.textPrimaryColor,
                        ),
                      ),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ID du transfert:',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: isDark
                                  ? Colors.white70
                                  : AppTheme.textSecondaryColor,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          SelectableText(
                            _currentTransfer!.id,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'monospace',
                              color: isDark
                                  ? Colors.white
                                  : AppTheme.textPrimaryColor,
                            ),
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            'Status:',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: isDark
                                  ? Colors.white70
                                  : AppTheme.textSecondaryColor,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            _currentTransfer!.statusLabel,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            'Fermer',
                            style: TextStyle(
                              color: isDark
                                  ? Colors.white70
                                  : AppTheme.primaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
        body: Column(
          children: [
            // Indicateur de sauvegarde
            if (_isSaving)
              Container(
                padding: EdgeInsets.symmetric(vertical: 8.h),
                color: AppTheme.primaryColor.withOpacity(isDark ? 0.2 : 0.1),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 16.w,
                      height: 16.w,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppTheme.primaryColor,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      'Sauvegarde en cours...',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              )
            else if (_currentTransfer != null)
              Container(
                padding: EdgeInsets.symmetric(vertical: 8.h),
                color: AppTheme.successColor.withOpacity(isDark ? 0.2 : 0.1),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: AppTheme.successColor,
                      size: 16.sp,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Transfert sauvegardé • ID: ${_currentTransfer!.id}',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppTheme.successColor,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
              ),

            Expanded(
              child: ListView(
                padding: EdgeInsets.all(24.w),
                children: [
                  // Amount Summary Card
                  _buildTotalAmountCard(),

                  SizedBox(height: 24.h),
                  if (_paymentAccount != null) ...[
                    _buildSectionTitle('Compte à créditer', isImportant: true),
                    SizedBox(height: 12.h),
                    _buildPaymentAccountCard(),
                    SizedBox(height: 16.h),
                    _buildHelpButton(),
                    SizedBox(height: 24.h),
                  ],

                  // Transfer Details
                  _buildSectionTitle('Détails du transfert'),
                  SizedBox(height: 12.h),
                  _buildDetailsCard(),

                  SizedBox(height: 24.h),

                  _buildPaymentConfirmationCheckbox(),
                  SizedBox(height: 16.h),
                  // Terms and Conditions
                  _buildTermsCheckbox(),

                  SizedBox(height: 16.h),

                  // Important Notice
                  _buildImportantNotice(),
                ],
              ),
            ),

            // Bottom Button
            _buildBottomButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsCard() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final formatter = NumberFormat.currency(
      symbol: '',
      decimalDigits: 0,
      locale: 'ru_RU',
    );

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : AppTheme.borderColor,
        ),
      ),
      child: Column(
        children: [
          _buildDetailRow("Destinataire", widget.recipientName),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Pays",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Row(
                children: [
                  Text(
                    widget.recipientCountry.flag,
                    style: TextStyle(fontSize: 20.sp),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    widget.recipientCountry.nameFr,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
          _buildDetailRow('Numero de telephone', widget.recipientPhone),
          _buildDetailRow(
            'Montant envoyé',
            '${formatter.format(widget.sendAmount)} ${widget.sendCurrency}',
          ),
          _buildDetailRow(
            "Montant à recevoir",
            '${formatter.format(widget.receiveAmount)} ${widget.receiveCurrency}',
          ),
          _buildDetailRow(
            'Frais de transfert',
            '${formatter.format(widget.fees)} ${widget.sendCurrency}',
          ),
          _buildDetailRow(
            'Total à payer',
            '${formatter.format(widget.totalAmount)} ${widget.sendCurrency}',
            isHighlighted: true,
          ),
          _buildDetailRow('Mode de paiement', widget.senderMethod.name),
          _buildDetailRow('Mode de receeption', widget.recipientMethod.name),
          _buildDivider(),
          _buildDetailRow(
            'Temps estimé',
            estimatedTime,
            icon: Icons.access_time_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildTotalAmountCard() {
    final formatter = NumberFormat.currency(
      locale: 'ru_RU',
      symbol: '',
      decimalDigits: 0,
    );

    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryColor,
            AppTheme.primaryColor.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Montant total à payer',
            style: TextStyle(
              fontSize: 16.sp,
              color: Colors.white.withOpacity(0.9),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            '${formatter.format(widget.totalAmount)} ${widget.sendCurrency}',
            style: TextStyle(
              fontSize: 28.sp,
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentAccountCard() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final account = _paymentAccount!;
    final cardFormatter = CardNumberFormatter();

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(isDark ? 0.15 : 0.05),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppTheme.primaryColor.withOpacity(isDark ? 0.4 : 0.3),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.senderMethod.name,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primaryColor,
                ),
              ),
              Icon(
                Icons.account_balance_rounded,
                color: AppTheme.primaryColor,
                size: 24.sp,
              ),
            ],
          ),

          SizedBox(height: 16.h),

          _buildAccountDetailItem(
            'Numéro de compte',
            cardFormatter.format(account.accountNumber),
            onCopy: () => _copyToClipboard(account.accountNumber),
          ),

          SizedBox(height: 12.h),

          _buildAccountDetailItem(
            'Titulaire du compte',
            account.accountName,
            onCopy: () => _copyToClipboard(account.accountName),
          ),

          SizedBox(height: 12.h),

          _buildAccountDetailItem('Banque / Service', account.bankName),

          if (account.instructions != null) ...[
            SizedBox(height: 16.h),
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(isDark ? 0.2 : 0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: AppTheme.primaryColor,
                    size: 18.sp,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      account.instructions!,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAccountDetailItem(
    String label,
    String value, {
    VoidCallback? onCopy,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
          ),
        ),
        SizedBox(height: 4.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withOpacity(0.05)
                : Colors.grey.shade50,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color: isDark
                  ? Colors.white.withOpacity(0.1)
                  : AppTheme.borderColor,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  value,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Monospace',
                    color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                  ),
                ),
              ),
              if (onCopy != null) ...[
                SizedBox(width: 8.w),
                InkWell(
                  onTap: onCopy,
                  borderRadius: BorderRadius.circular(6.r),
                  child: Container(
                    padding: EdgeInsets.all(6.w),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(
                        isDark ? 0.2 : 0.1,
                      ),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Icon(
                      Icons.copy_rounded,
                      size: 16.sp,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHelpButton() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return OutlinedButton.icon(
      onPressed: _openPaymentHelp,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppTheme.primaryColor,
        side: BorderSide(
          color: isDark
              ? AppTheme.primaryColor.withOpacity(0.7)
              : AppTheme.primaryColor,
        ),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      ),
      icon: Icon(Icons.help_outline_rounded, size: 20.sp),
      label: Text(
        'Comment effectuer le paiement ?',
        style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildPaymentConfirmationCheckbox() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return InkWell(
      onTap: () => setState(() => _paymentConfirmed = !_paymentConfirmed),
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withOpacity(0.05)
              : AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: _paymentConfirmed
                ? Colors.green
                : (isDark
                      ? Colors.white.withOpacity(0.1)
                      : AppTheme.borderColor),
            width: _paymentConfirmed ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 24.w,
              height: 24.w,
              decoration: BoxDecoration(
                color: _paymentConfirmed ? Colors.green : Colors.transparent,
                borderRadius: BorderRadius.circular(6.r),
                border: Border.all(
                  color: _paymentConfirmed
                      ? Colors.green
                      : (isDark
                            ? Colors.white.withOpacity(0.3)
                            : AppTheme.borderColor),
                  width: 2,
                ),
              ),
              child: _paymentConfirmed
                  ? Icon(Icons.check_rounded, color: Colors.white, size: 18.sp)
                  : null,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'J\'ai effectué le paiement sur le compte indiqué',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'Confirmez seulement après avoir effectué le virement',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: isDark
                          ? Colors.white70
                          : AppTheme.textSecondaryColor,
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

  Widget _buildTermsCheckbox() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return InkWell(
      onTap: () => setState(() => _termsAccepted = !_termsAccepted),
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withOpacity(0.05)
              : AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: _termsAccepted
                ? AppTheme.primaryColor
                : (isDark
                      ? Colors.white.withOpacity(0.1)
                      : AppTheme.borderColor),
            width: _termsAccepted ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 24.w,
              height: 24.w,
              decoration: BoxDecoration(
                color: _termsAccepted
                    ? AppTheme.primaryColor
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(6.r),
                border: Border.all(
                  color: _termsAccepted
                      ? AppTheme.primaryColor
                      : (isDark
                            ? Colors.white.withOpacity(0.3)
                            : AppTheme.borderColor),
                  width: 2,
                ),
              ),
              child: _termsAccepted
                  ? Icon(Icons.check_rounded, color: Colors.white, size: 18.sp)
                  : null,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                  ),
                  children: [
                    const TextSpan(text: 'J\'accepte les '),
                    TextSpan(
                      text: 'conditions générales',
                      style: TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const TextSpan(text: ' et la '),
                    TextSpan(
                      text: 'politique de confidentialité',
                      style: TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImportantNotice() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppTheme.warningColor.withOpacity(isDark ? 0.2 : 0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppTheme.warningColor.withOpacity(isDark ? 0.5 : 0.3),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: AppTheme.warningColor,
            size: 24.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Important',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.warningColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Effectuez le paiement sur le compte indiqué ci-dessus. Vous pouvez quitter cette page et revenir plus tard pour confirmer après avoir effectué le paiement.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.warningColor,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isEnabled = _termsAccepted && _paymentConfirmed && !_isProcessing;

    return Container(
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
          onPressed: isEnabled ? _confirmTransfer : null,
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 56.h),
            backgroundColor: isEnabled ? AppTheme.primaryColor : Colors.grey,
          ),
          child: _isProcessing
              ? SizedBox(
                  width: 24.w,
                  height: 24.w,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      size: 24.sp,
                      color: Colors.white,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Confirmer le transfert',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    String label,
    String value, {
    bool isHighlighted = false,
    IconData? icon,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 18.sp,
                  color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
                ),
                SizedBox(width: 8.w),
              ],
              Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isHighlighted
                      ? (isDark ? Colors.white : AppTheme.textPrimaryColor)
                      : (isDark ? Colors.white70 : AppTheme.textSecondaryColor),
                  fontWeight: isHighlighted ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ],
          ),
          Flexible(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: isHighlighted
                    ? AppTheme.primaryColor
                    : (isDark ? Colors.white : AppTheme.textPrimaryColor),
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, {bool isImportant = false}) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      children: [
        if (isImportant) ...[
          Icon(Icons.star_rounded, color: AppTheme.primaryColor, size: 20.sp),
          SizedBox(width: 8.w),
        ],
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: isImportant
                ? AppTheme.primaryColor
                : (isDark ? Colors.white : AppTheme.textPrimaryColor),
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Divider(
      height: 24.h,
      color: isDark ? Colors.white.withOpacity(0.1) : AppTheme.borderColor,
    );
  }
}
