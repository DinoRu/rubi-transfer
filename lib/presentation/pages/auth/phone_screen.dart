import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rubipay/l10n/generated/app_localizations.dart';
import 'package:rubipay/presentation/bloc/user/user_event.dart';

import '../../../core/constants/phone_format.dart';
import '../../../core/routes/routes.dart';

import '../../../core/utils/country_detection_service.dart';
import '../../../core/utils/dynamic_phone_formatter.dart';
import '../../bloc/user/user_bloc.dart';
import 'auth/auth_bloc.dart';
import 'auth/auth_event.dart';
import 'auth/auth_state.dart';
import 'otp/otp_bloc.dart';
import 'otp/otp_event.dart';
import 'otp/otp_state.dart';

// import '../../../core/widgets/country_mock_debug_widget.dart'; // Décommenter pour widget debug

/// 📱 Écran unifié pour téléphone avec détection automatique du pays
///
/// Fonctionnalités :
/// - ✅ Détection SIM sur appareil réel
/// - ✅ Mock configurable sur émulateur
/// - ✅ Formatage dynamique par pays
/// - ✅ Validation temps réel avec préfixes
/// - ✅ Gestion OTP intégrée
/// - ✅ Changement manuel de pays possible
class PhoneScreen extends StatefulWidget {
  final String? initialCountryCode;
  final String? initialDialCode;
  final String? initialPhone;

  const PhoneScreen({
    super.key,
    this.initialCountryCode,
    this.initialDialCode,
    this.initialPhone,
  });

  @override
  State<PhoneScreen> createState() => _PhoneScreenState();
}

class _PhoneScreenState extends State<PhoneScreen> {
  // Controllers
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  final _focusNode = FocusNode();
  final _otpFocusNode = FocusNode();

  // État du pays
  String _countryCode = 'CI';
  String _dialCode = '+225';
  PhoneFormat? _currentFormat;

  // État de l'interface
  bool _showOTPField = false;
  String? _errorMessage;
  bool _isDetectingCountry = true;

  // Timer pour resend OTP
  Timer? _resendTimer;
  int _resendCountdown = 0;

  @override
  void initState() {
    super.initState();
    _initializeCountry();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    _focusNode.dispose();
    _otpFocusNode.dispose();
    _resendTimer?.cancel();
    super.dispose();
  }

  /// 🌍 Initialise le pays (détection auto ou valeurs fournies)
  Future<void> _initializeCountry() async {
    setState(() {
      _isDetectingCountry = true;
    });

    // Si des valeurs sont fournies via paramètres, les utiliser
    if (widget.initialCountryCode != null) {
      setState(() {
        _countryCode = widget.initialCountryCode!;
        _dialCode = widget.initialDialCode ?? '+225';
        _isDetectingCountry = false;
      });
    } else {
      // Sinon, détecter automatiquement (SIM ou Mock)
      try {
        final countryInfo = await CountryDetectionService.getCountryInfo();

        setState(() {
          _countryCode = countryInfo['countryCode']!;
          _dialCode = countryInfo['dialCode']!;
          _isDetectingCountry = false;
        });

        // Afficher une notification subtile
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '✓ Pays détecté: ${_getCountryName(_countryCode)}',
                style: const TextStyle(color: Colors.white),
              ),
              duration: const Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.green.shade600,
              margin: const EdgeInsets.all(16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          );
        }
      } catch (e) {
        print('❌ Erreur détection pays: $e');
        // Fallback sur CI
        setState(() {
          _countryCode = 'CI';
          _dialCode = '+225';
          _isDetectingCountry = false;
        });
      }
    }

    // Charger le format du pays
    _loadCountryFormat();

    // Pré-remplir le téléphone si fourni
    if (widget.initialPhone != null && _currentFormat != null) {
      _phoneController.text = PhoneValidator.format(
        widget.initialPhone!,
        _currentFormat!,
      );
    }

    // Écouter les changements du téléphone pour validation temps réel
    _phoneController.addListener(_validatePhone);

    // Auto-focus sur le champ téléphone
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusNode.requestFocus();
      }
    });
  }

  /// 📋 Charge le format du pays sélectionné
  void _loadCountryFormat() {
    _currentFormat = PhoneFormats.getFormat(_countryCode);
    _currentFormat ??= PhoneFormats.getFormat('CI');
  }

  /// ✅ Valide le numéro de téléphone en temps réel
  void _validatePhone() {
    if (_currentFormat == null) return;

    setState(() {
      _errorMessage = PhoneValidator.getErrorMessage(
        _phoneController.text,
        _currentFormat!,
      );
    });
  }

  /// 🔍 Vérifie si le numéro est valide
  bool _isPhoneValid() {
    if (_currentFormat == null) return false;
    return PhoneValidator.isValid(_phoneController.text, _currentFormat!);
  }

  /// 🧹 Retourne le numéro nettoyé (sans formatage)
  String _getCleanedPhone() {
    return _phoneController.text.replaceAll(RegExp(r'[^\d]'), '');
  }

  /// 🌍 Change de pays manuellement
  void _changeCountry() {
    context.push(AppRoutes.countrySelection).then((result) {
      if (result != null && result is Map) {
        setState(() {
          _countryCode = result['code'];
          _dialCode = result['dialCode'];

          // Recharger le format
          _loadCountryFormat();

          // Vider le champ téléphone
          _phoneController.clear();
          _errorMessage = null;
        });
      }
    });
  }

  /// ⏱️ Démarre le compte à rebours pour renvoyer OTP
  void _startResendCountdown(int seconds) {
    setState(() {
      _resendCountdown = seconds;
    });

    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_resendCountdown > 0) {
          _resendCountdown--;
        } else {
          timer.cancel();
        }
      });
    });
  }

  /// 📤 Envoie le code OTP
  void _handleSendOTP() {
    if (!_isPhoneValid()) return;

    context.read<OTPBloc>().add(
      OTPEvent.sendOTP(phone: _getCleanedPhone(), countryCode: _countryCode),
    );
  }

  /// ✅ Vérifie le code OTP
  void _handleVerifyOTP() {
    if (_otpController.text.length < 4) return;

    context.read<OTPBloc>().add(
      OTPEvent.verifyOTP(
        phone: _getCleanedPhone(),
        countryCode: _countryCode,
        otpCode: _otpController.text,
      ),
    );
  }

  /// 🔄 Renvoie le code OTP
  void _handleResendOTP() {
    if (_resendCountdown > 0) return;

    context.read<OTPBloc>().add(
      OTPEvent.resendOTP(phone: _getCleanedPhone(), countryCode: _countryCode),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    // 🔄 Loader pendant la détection du pays
    if (_isDetectingCountry) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  const Color(0xFFFF6B35),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                l10n.phoneScreenDetectingCountry,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return MultiBlocListener(
      listeners: [
        // 📨 Écoute les événements OTP
        BlocListener<OTPBloc, OTPState>(
          listener: (context, state) {
            if (state is OTPSent) {
              setState(() {
                _showOTPField = true;
              });

              // Focus sur le champ OTP
              Future.delayed(const Duration(milliseconds: 300), () {
                if (mounted) {
                  _otpFocusNode.requestFocus();
                }
              });

              // Démarrer le compte à rebours
              _startResendCountdown(state.otpData.expiresInSeconds);

              // Afficher le code dev si disponible
              if (state.otpData.devCode != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '🔧 ${l10n.phoneScreenDevCode("${state.otpData.devCode}")}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    backgroundColor: Colors.orange.shade700,
                    duration: const Duration(seconds: 10),
                  ),
                );
              }
            }

            if (state is OTPVerified) {
              // Vérifier l'authentification
              context.read<AuthBloc>().add(const AuthCheckRequested());

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green.shade600,
                ),
              );
            }

            if (state is OTPError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red.shade600,
                  duration: const Duration(seconds: 4),
                ),
              );
            }
          },
        ),
        // 🔐 Écoute les événements d'authentification
        BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthAuthenticated) {
              // Rediriger vers l'écran principal
              context.read<UserBloc>().add(UserLoadProfile());
              context.go(AppRoutes.main);
            }

            if (state is AuthError) {
              // Rediriger vers login si erreur
              context.go(AppRoutes.phoneLogin);
            }
          },
        ),
      ],
      child: Scaffold(
        // backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: _showOTPField
              ? IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.grey.shade800),
                  onPressed: () {
                    setState(() {
                      _showOTPField = false;
                      _otpController.clear();
                    });
                    context.read<OTPBloc>().add(const OTPEvent.reset());
                  },
                )
              : null,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🎨 Widget debug (seulement en mode debug)
                // if (kDebugMode) CountryMockDebugWidget(), // Décommenter si widget copié

                // 📱 Titre
                Text(
                  _showOTPField
                      ? l10n.phoneScreenTitleVerify
                      : l10n.phoneScreenTitleLogin,
                  style: theme.textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _showOTPField
                      ? l10n.phoneScreenSubtitleOtp(
                          _dialCode,
                          _phoneController.text,
                        )
                      : l10n.phoneScreenSubtitlePhone,
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                ),

                const SizedBox(height: 40),

                // 📞 Champ téléphone
                if (!_showOTPField) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🌍 Sélecteur de pays
                      GestureDetector(
                        onTap: _changeCountry,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey.shade300,
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _getFlag(_countryCode),
                                style: const TextStyle(fontSize: 24),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _dialCode,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.arrow_drop_down,
                                color: Colors.grey.shade600,
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      // ⌨️ Input téléphone
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: _isPhoneValid()
                                      ? Colors.green
                                      : (_errorMessage != null &&
                                            _phoneController.text.isNotEmpty)
                                      ? Colors.red
                                      : Colors.grey.shade300,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: TextField(
                                controller: _phoneController,
                                focusNode: _focusNode,
                                keyboardType: TextInputType.phone,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(
                                    _currentFormat?.length ?? 15,
                                  ),
                                  if (_currentFormat != null)
                                    DynamicPhoneInputFormatter(_currentFormat!),
                                ],
                                decoration: InputDecoration(
                                  hintText:
                                      _currentFormat?.example ??
                                      '07 98 90 38 09',
                                  hintStyle: TextStyle(
                                    color: Colors.grey.shade300,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  border: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  fillColor: Colors.transparent,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                ),
                              ),
                            ),

                            // ❌ Message d'erreur
                            if (_errorMessage != null &&
                                _phoneController.text.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Text(
                                _errorMessage!,
                                style: TextStyle(
                                  color: Colors.red.shade600,
                                  fontSize: 12,
                                ),
                              ),
                            ],

                            // ℹ️ Infos format
                            if (_currentFormat != null &&
                                _phoneController.text.isEmpty) ...[
                              const SizedBox(height: 8),
                              Text(
                                l10n.phoneScreenFormatHint(
                                  _currentFormat!.length,
                                  _currentFormat!.formatPattern,
                                ),

                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),
                              if (_currentFormat!.validPrefixes.isNotEmpty)
                                Text(
                                  l10n.phoneScreenValidPrefixes(
                                    _currentFormat!.validPrefixes.join(", "),
                                  ),

                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 12,
                                  ),
                                ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ],

                // 🔐 Champ OTP
                if (_showOTPField) ...[
                  TextField(
                    controller: _otpController,
                    focusNode: _otpFocusNode,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 8,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: '• • • •',
                      hintStyle: TextStyle(
                        color: Colors.grey.shade300,
                        letterSpacing: 8,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Colors.grey.shade300,
                          width: 1.5,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Color(0xFFFF6B35),
                          width: 2,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 20),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 🔄 Bouton renvoyer
                  Center(
                    child: TextButton(
                      onPressed: _resendCountdown > 0 ? null : _handleResendOTP,
                      child: Text(
                        _resendCountdown > 0
                            ? l10n.phoneScreenResendIn(_resendCountdown)
                            : l10n.phoneScreenResendCode,
                        style: TextStyle(
                          color: _resendCountdown > 0
                              ? Colors.grey
                              : const Color(0xFFFF6B35),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],

                const Spacer(),

                // 🚀 Bouton d'action
                BlocBuilder<OTPBloc, OTPState>(
                  builder: (context, state) {
                    final isLoading =
                        state is OTPSending || state is OTPVerifying;
                    final bool canSubmit = _showOTPField
                        ? (_otpController.text.length >= 4)
                        : _isPhoneValid();

                    return SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: (!isLoading && canSubmit)
                            ? (_showOTPField
                                  ? _handleVerifyOTP
                                  : _handleSendOTP)
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF6B35),
                          disabledBackgroundColor: Colors.grey.shade300,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: isLoading
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                _showOTPField
                                    ? l10n.phoneScreenVerifyButton
                                    : l10n.phoneScreenContinueButton,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 🏳️ Retourne le drapeau du pays
  String _getFlag(String countryCode) {
    const flags = {
      'CI': '🇨🇮',
      'CM': '🇨🇲',
      'SN': '🇸🇳',
      'ML': '🇲🇱',
      'BF': '🇧🇫',
      'GN': '🇬🇳',
      'TG': '🇹🇬',
      'BJ': '🇧🇯',
      'NE': '🇳🇪',
      'CG': '🇨🇬',
      'GA': '🇬🇦',
      'TD': '🇹🇩',
      'RU': '🇷🇺',
    };
    return flags[countryCode] ?? '🌍';
  }

  /// 📛 Retourne le nom du pays
  String _getCountryName(String code) {
    const names = {
      'CI': 'Côte d\'Ivoire',
      'CM': 'Cameroun',
      'SN': 'Sénégal',
      'ML': 'Mali',
      'BF': 'Burkina Faso',
      'GN': 'Guinée',
      'TG': 'Togo',
      'BJ': 'Bénin',
      'NE': 'Niger',
      'CG': 'Congo',
      'GA': 'Gabon',
      'TD': 'Tchad',
      'RU': 'Russie',
    };
    return names[code] ?? code;
  }
}
