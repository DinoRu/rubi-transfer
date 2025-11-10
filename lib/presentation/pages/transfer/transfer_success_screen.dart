import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/data/country_data.dart';
import 'package:confetti/confetti.dart';
import 'dart:math' as math;

class TransferSuccessScreen extends StatefulWidget {
  final String transactionId;
  final double sendAmount;
  final String sendCurrency;
  final double receiveAmount;
  final String receiveCurrency;
  final String recipientName;
  final String recipientPhone;
  final Country recipientCountry;
  final PaymentMethod recipientMethod;
  final String estimatedTime;

  const TransferSuccessScreen({
    super.key,
    required this.transactionId,
    required this.sendAmount,
    required this.sendCurrency,
    required this.receiveAmount,
    required this.receiveCurrency,
    required this.recipientName,
    required this.recipientPhone,
    required this.recipientCountry,
    required this.recipientMethod,
    required this.estimatedTime,
  });

  @override
  State<TransferSuccessScreen> createState() => _TransferSuccessScreenState();
}

class _TransferSuccessScreenState extends State<TransferSuccessScreen>
    with TickerProviderStateMixin {
  late AnimationController _checkController;
  late AnimationController _scaleController;
  late Animation<double> _checkAnimation;
  late Animation<double> _scaleAnimation;
  late ConfettiController _confettiController;

  String _currentStatus = 'Traitement en cours';
  int _currentStep = 0;

  final List<Map<String, dynamic>> _steps = [
    {
      'title': 'Paiement reçu',
      'icon': Icons.payment_rounded,
      'completed': true,
    },
    {
      'title': 'Vérification',
      'icon': Icons.verified_user_rounded,
      'completed': false,
    },
    {
      'title': 'Transfert en cours',
      'icon': Icons.sync_rounded,
      'completed': false,
    },
    {
      'title': 'Livraison',
      'icon': Icons.check_circle_rounded,
      'completed': false,
    },
  ];

  @override
  void initState() {
    super.initState();

    _checkController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _checkAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _checkController, curve: Curves.elasticOut),
    );

    _scaleAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _scaleController, curve: Curves.easeOut));

    _confettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );

    _startAnimations();
    _simulateProgress();
  }

  void _startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _scaleController.forward();
    await Future.delayed(const Duration(milliseconds: 200));
    _checkController.forward();
    await Future.delayed(const Duration(milliseconds: 500));
    _confettiController.play();
  }

  void _simulateProgress() async {
    for (int i = 0; i < _steps.length; i++) {
      await Future.delayed(Duration(seconds: 2 + i));
      if (mounted) {
        setState(() {
          _currentStep = i;
          _steps[i]['completed'] = true;
          if (i == _steps.length - 1) {
            _currentStatus = 'Transfert terminé !';
          } else {
            _currentStatus = _steps[i + 1]['title'];
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _checkController.dispose();
    _scaleController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void _copyTransactionId() {
    Clipboard.setData(ClipboardData(text: widget.transactionId));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('ID de transaction copié'),
        backgroundColor: AppTheme.successColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          // Confetti
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: math.pi / 2,
              blastDirectionality: BlastDirectionality.explosive,
              emissionFrequency: 0.05,
              numberOfParticles: 20,
              gravity: 0.3,
              colors: [
                AppTheme.primaryColor,
                AppTheme.successColor,
                AppTheme.warningColor,
                Colors.pink,
                Colors.purple,
              ],
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.of(
                            context,
                          ).popUntil((route) => route.isFirst);
                        },
                        icon: Icon(
                          Icons.close_rounded,
                          color: isDark
                              ? Colors.white
                              : AppTheme.textPrimaryColor,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {
                          // TODO: Share receipt
                        },
                        icon: Icon(
                          Icons.share_rounded,
                          color: isDark
                              ? Colors.white70
                              : AppTheme.primaryColor,
                        ),
                        label: Text(
                          'Partager',
                          style: TextStyle(
                            color: isDark
                                ? Colors.white70
                                : AppTheme.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: ListView(
                    padding: EdgeInsets.all(24.w),
                    children: [
                      // Success Animation
                      _buildSuccessAnimation(isDark),

                      SizedBox(height: 32.h),

                      // Status
                      _buildStatusCard(theme, isDark),

                      SizedBox(height: 24.h),

                      // Transaction Details
                      _buildTransactionDetails(theme, isDark),

                      SizedBox(height: 24.h),

                      // Actions
                      _buildActionButtons(theme, isDark),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessAnimation(bool isDark) {
    return Column(
      children: [
        ScaleTransition(
          scale: _scaleAnimation,
          child: Container(
            width: 120.w,
            height: 120.w,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.successColor,
                  AppTheme.successColor.withOpacity(0.7),
                ],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.successColor.withOpacity(0.3),
                  blurRadius: 30,
                  spreadRadius: 10,
                ),
              ],
            ),
            child: AnimatedBuilder(
              animation: _checkAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _checkAnimation.value,
                  child: Icon(
                    Icons.check_rounded,
                    size: 60.sp,
                    color: Colors.white,
                  ),
                );
              },
            ),
          ),
        ),

        SizedBox(height: 24.h),

        Text(
          'Transfert effectué !',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w900,
            color: AppTheme.successColor,
          ),
        ),

        SizedBox(height: 8.h),

        Text(
          'Votre argent est en route',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusCard(ThemeData theme, bool isDark) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor.withOpacity(isDark ? 0.2 : 0.1),
            AppTheme.primaryColor.withOpacity(isDark ? 0.15 : 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppTheme.primaryColor.withOpacity(isDark ? 0.4 : 0.2),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(isDark ? 0.2 : 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              _steps[_currentStep]['icon'],
              color: AppTheme.primaryColor,
              size: 24.sp,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _currentStatus,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.primaryColor,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Temps estimé: ${widget.estimatedTime}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: isDark
                        ? Colors.white70
                        : AppTheme.textSecondaryColor,
                  ),
                ),
              ],
            ),
          ),
          if (_currentStep < _steps.length - 1)
            SizedBox(
              width: 20.w,
              height: 20.w,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation(AppTheme.primaryColor),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTransactionDetails(ThemeData theme, bool isDark) {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Détails de la transaction',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : AppTheme.textPrimaryColor,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppTheme.successColor.withOpacity(isDark ? 0.2 : 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  'Succès',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppTheme.successColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 16.h),

          InkWell(
            onTap: _copyTransactionId,
            borderRadius: BorderRadius.circular(8.r),
            child: Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withOpacity(0.05)
                    : AppTheme.backgroundColor,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withOpacity(0.1)
                      : AppTheme.borderColor,
                  width: 0.5,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ID de transaction',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: isDark
                                ? Colors.white70
                                : AppTheme.textSecondaryColor,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          widget.transactionId,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            fontFamily: 'monospace',
                            color: isDark
                                ? Colors.white
                                : AppTheme.textPrimaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.copy_rounded,
                    size: 20.sp,
                    color: AppTheme.primaryColor,
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 16.h),
          Divider(
            color: isDark
                ? Colors.white.withOpacity(0.1)
                : AppTheme.borderColor,
          ),
          SizedBox(height: 16.h),

          _buildDetailRow(
            theme,
            isDark,
            'Montant envoyé',
            '${widget.sendAmount.toStringAsFixed(0)} ${widget.sendCurrency}',
          ),
          SizedBox(height: 12.h),
          _buildDetailRow(
            theme,
            isDark,
            'Montant reçu',
            '${widget.receiveAmount.toStringAsFixed(0)} ${widget.receiveCurrency}',
          ),
          SizedBox(height: 12.h),
          _buildDetailRow(
            theme,
            isDark,
            'Date',
            DateTime.now().toString().substring(0, 16),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressTracker(ThemeData theme, bool isDark) {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Suivi du transfert',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : AppTheme.textPrimaryColor,
            ),
          ),
          SizedBox(height: 20.h),
          ..._steps.asMap().entries.map((entry) {
            final index = entry.key;
            final step = entry.value;
            final isLast = index == _steps.length - 1;
            final isCompleted = step['completed'];
            final isCurrent = index == _currentStep;

            return _buildProgressStep(
              theme,
              isDark,
              step['title'],
              step['icon'],
              isCompleted: isCompleted,
              isCurrent: isCurrent,
              isLast: isLast,
            );
          }),
        ],
      ),
    );
  }

  Widget _buildProgressStep(
    ThemeData theme,
    bool isDark,
    String title,
    IconData icon, {
    required bool isCompleted,
    required bool isCurrent,
    required bool isLast,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: isCompleted
                    ? AppTheme.successColor
                    : isCurrent
                    ? AppTheme.primaryColor
                    : (isDark
                          ? Colors.white.withOpacity(0.05)
                          : AppTheme.backgroundColor),
                shape: BoxShape.circle,
                border: Border.all(
                  color: isCompleted || isCurrent
                      ? Colors.transparent
                      : (isDark
                            ? Colors.white.withOpacity(0.2)
                            : AppTheme.borderColor),
                  width: 2,
                ),
              ),
              child: Icon(
                isCompleted ? Icons.check_rounded : icon,
                color: isCompleted || isCurrent
                    ? Colors.white
                    : (isDark ? Colors.white38 : AppTheme.textTertiaryColor),
                size: 20.sp,
              ),
            ),
            if (!isLast)
              Container(
                width: 2.w,
                height: 40.h,
                margin: EdgeInsets.symmetric(vertical: 4.h),
                color: isCompleted
                    ? AppTheme.successColor
                    : (isDark
                          ? Colors.white.withOpacity(0.1)
                          : AppTheme.borderColor),
              ),
          ],
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: 8.h, bottom: isLast ? 0 : 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isCompleted || isCurrent
                        ? (isDark ? Colors.white : AppTheme.textPrimaryColor)
                        : (isDark
                              ? Colors.white70
                              : AppTheme.textSecondaryColor),
                  ),
                ),
                if (isCurrent)
                  Padding(
                    padding: EdgeInsets.only(top: 4.h),
                    child: Text(
                      'En cours...',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.primaryColor,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(ThemeData theme, bool isDark) {
    return Column(
      children: [
        ElevatedButton.icon(
          onPressed: () {
            // TODO: Download receipt
          },
          icon: const Icon(Icons.download_rounded),
          label: const Text('Télécharger le reçu'),
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.colorScheme.primary,
            foregroundColor: Colors.white,
            minimumSize: Size(double.infinity, 50.h),
          ),
        ),
        SizedBox(height: 12.h),
        OutlinedButton.icon(
          onPressed: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
          icon: Icon(
            Icons.home_rounded,
            color: isDark ? Colors.white70 : AppTheme.primaryColor,
          ),
          label: Text(
            'Retour à l\'accueil',
            style: TextStyle(
              color: isDark ? Colors.white70 : AppTheme.primaryColor,
            ),
          ),
          style: OutlinedButton.styleFrom(
            side: BorderSide(
              color: isDark
                  ? Colors.white.withOpacity(0.3)
                  : AppTheme.primaryColor,
            ),
            minimumSize: Size(double.infinity, 50.h),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(
    ThemeData theme,
    bool isDark,
    String label,
    String value,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: isDark ? Colors.white70 : AppTheme.textSecondaryColor,
          ),
        ),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : AppTheme.textPrimaryColor,
          ),
        ),
      ],
    );
  }
}
