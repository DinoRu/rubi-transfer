import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_theme.dart';
import '../core/utils/phone_number.dart';
import '../data/models/api_models.dart';
import 'country_mock_debug.dart';

class PhoneNumberInput extends StatefulWidget {
  final TextEditingController controller;
  final Country country;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool enabled;
  final String? errorText;

  const PhoneNumberInput({
    super.key,
    required this.controller,
    required this.country,
    this.validator,
    this.onChanged,
    this.enabled = true,
    this.errorText,
  });

  @override
  State<PhoneNumberInput> createState() => _PhoneNumberInputState();
}

class _PhoneNumberInputState extends State<PhoneNumberInput> {
  late PhoneNumberFormatter? _formatter;
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
    _updateFormatter();
    _initializePhoneNumber();
  }

  @override
  void didUpdateWidget(PhoneNumberInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.country.code != widget.country.code) {
      _updateFormatter();
      _updatePhoneNumber();
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  void _updateFormatter() {
    _formatter = PhoneFormatters.getFormatterForCountry(widget.country.code);
  }

  void _initializePhoneNumber() {
    if (widget.controller.text.isEmpty) {
      widget.controller.text = '${widget.country.phoneCode} ';
    }
  }

  void _updatePhoneNumber() {
    // Keep only the digits
    final digits = widget.controller.text.replaceAll(RegExp(r'\D'), '');
    // Set new country code
    widget.controller.text = '${widget.country.phoneCode} ';
    widget.controller.selection = TextSelection.collapsed(
      offset: widget.controller.text.length,
    );
  }

  @override
  Widget build(BuildContext context) {
    final example = PhoneFormatters.getExampleForCountry(widget.country.code);
    final hasError = widget.errorText != null && widget.errorText!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (kDebugMode) CountryMockDebugWidget(),

        // Label
        Row(
          children: [
            Text(
              'Numéro de téléphone',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimaryColor,
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              '*',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.errorColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),

        SizedBox(height: 8.h),

        // Input Field
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surfaceColor,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: hasError
                  ? AppTheme.errorColor
                  : _isFocused
                  ? AppTheme.primaryColor
                  : AppTheme.borderColor,
              width: _isFocused ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              // Country Flag
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                decoration: BoxDecoration(
                  border: Border(
                    right: BorderSide(color: AppTheme.borderColor, width: 1),
                  ),
                ),
                child: Text(
                  widget.country.flagEmoji,
                  style: TextStyle(fontSize: 28.sp),
                ),
              ),

              // Phone Input
              Expanded(
                child: TextFormField(
                  controller: widget.controller,
                  focusNode: _focusNode,
                  enabled: widget.enabled,
                  keyboardType: TextInputType.phone,
                  inputFormatters: _formatter != null ? [_formatter!] : [],
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                  decoration: InputDecoration(
                    hintText: example,
                    hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppTheme.textTertiaryColor,
                      fontWeight: FontWeight.w400,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    suffixIcon: widget.controller.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(
                              Icons.clear_rounded,
                              size: 20.sp,
                              color: AppTheme.textSecondaryColor,
                            ),
                            onPressed: () {
                              widget.controller.clear();
                              _initializePhoneNumber();
                              if (widget.onChanged != null) {
                                widget.onChanged!('');
                              }
                            },
                          )
                        : null,
                  ),
                  validator:
                      widget.validator ??
                      (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Numéro requis';
                        }
                        if (!PhoneFormatters.isValidPhoneNumber(
                          value,
                          widget.country.code,
                        )) {
                          return 'Numéro invalide';
                        }
                        return null;
                      },
                  onChanged: widget.onChanged,
                ),
              ),
            ],
          ),
        ),

        // Helper Text or Error
        if (hasError) ...[
          SizedBox(height: 8.h),
          Row(
            children: [
              Icon(
                Icons.error_outline_rounded,
                size: 16.sp,
                color: AppTheme.errorColor,
              ),
              SizedBox(width: 6.w),
              Expanded(
                child: Text(
                  widget.errorText!,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppTheme.errorColor),
                ),
              ),
            ],
          ),
        ] else if (!_isFocused) ...[
          SizedBox(height: 8.h),
          Row(
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 16.sp,
                color: AppTheme.textTertiaryColor,
              ),
              SizedBox(width: 6.w),
              Expanded(
                child: Text(
                  'Format: $example',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.textTertiaryColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// Compact version for inline use
class PhoneNumberInputCompact extends StatelessWidget {
  final TextEditingController controller;
  final Country country;
  final bool enabled;

  const PhoneNumberInputCompact({
    super.key,
    required this.controller,
    required this.country,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final formatter = PhoneFormatters.getFormatterForCountry(country.code);
    final example = PhoneFormatters.getExampleForCountry(country.code);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Row(
        children: [
          // Flag
          Text(country.flagEmoji, style: TextStyle(fontSize: 24.sp)),
          SizedBox(width: 12.w),

          // Input
          Expanded(
            child: TextField(
              controller: controller,
              enabled: enabled,
              keyboardType: TextInputType.phone,
              inputFormatters: formatter != null ? [formatter] : [],
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              decoration: InputDecoration(
                hintText: example,
                hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textTertiaryColor,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
