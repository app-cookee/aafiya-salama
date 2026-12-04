import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Reusable pill/rounded text field styled from [BrandColors] & Figma elevation.
///
/// Owns its [ValueNotifier]s for password visibility & focus state so zero
/// `setState` calls are needed.
class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.label,
    this.isRequired = false,
    this.hintText,
    this.prefixIconAsset,
    this.prefixWidget,
    this.suffixWidget,
    this.isPassword = false,
    this.readOnly = false,
    this.enabled = true,
    this.onTap,
    this.onChanged,
    this.validator,
    this.errorText,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.maxLines = 1,
    this.textDirection,
    this.backgroundColor,
    this.borderColor,
    this.focusedBorderColor,
    this.borderRadius,
    this.contentPadding,
    this.minHeight,
    this.showShadow = true,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? label;
  final bool isRequired;
  final String? hintText;
  final String? prefixIconAsset;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final bool isPassword;
  final bool readOnly;
  final bool enabled;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final String? errorText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final int maxLines;
  final TextDirection? textDirection;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final double? minHeight;
  final bool showShadow;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late final FocusNode _focusNode;
  late final bool _ownsFocusNode;
  late final ValueNotifier<bool> _obscureNotifier;
  late final ValueNotifier<bool> _focusedNotifier;

  @override
  void initState() {
    super.initState();
    _ownsFocusNode = widget.focusNode == null;
    _focusNode = widget.focusNode ?? FocusNode();
    _obscureNotifier = ValueNotifier<bool>(widget.isPassword);
    _focusedNotifier = ValueNotifier<bool>(_focusNode.hasFocus);
    _focusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    _focusedNotifier.value = _focusNode.hasFocus;
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    if (_ownsFocusNode) {
      _focusNode.dispose();
    }
    _obscureNotifier.dispose();
    _focusedNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final effectiveBg = widget.backgroundColor ?? colors.cardBg;
    final effectiveRadius = widget.borderRadius ?? 99.dp;
    final effectiveMinHeight = widget.minHeight ?? 48.dp;
    final effectivePadding =
        widget.contentPadding ??
        EdgeInsetsDirectional.symmetric(horizontal: 14.dp, vertical: 12.dp);

    return FormField<String>(
      initialValue: widget.controller?.text ?? '',
      validator: widget.validator,
      builder: (field) {
        final effectiveError = widget.errorText ?? field.errorText;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.label != null) ...[
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: widget.label!,
                      style: AppTypography.medium(context).copyWith(
                        fontSize: 14.sp,
                        height: 20 / 14,
                        letterSpacing: (-0.042).sp,
                        color: colors.textSecondary,
                      ),
                    ),
                    if (widget.isRequired)
                      TextSpan(
                        text: ' *',
                        style: AppTypography.medium(context).copyWith(
                          fontSize: 14.sp,
                          height: 20 / 14,
                          color: colors.error,
                        ),
                      ),
                  ],
                ),
              ),
              Gap(8.dp),
            ],
            ListenableBuilder(
              listenable: Listenable.merge([
                _obscureNotifier,
                _focusedNotifier,
              ]),
              builder: (context, _) {
                final isFocused = widget.enabled && _focusedNotifier.value;
                final isObscured = _obscureNotifier.value;
                final activeBorderColor = effectiveError != null
                    ? colors.error
                    : isFocused
                    ? (widget.focusedBorderColor ?? colors.primary)
                    : (widget.borderColor ?? colors.border);

                return GestureDetector(
                  onTap: widget.readOnly ? widget.onTap : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 140),
                    width: double.infinity,
                    constraints: BoxConstraints(minHeight: effectiveMinHeight),
                    padding: effectivePadding,
                    decoration: BoxDecoration(
                      color: effectiveBg,
                      borderRadius: BorderRadius.circular(effectiveRadius),
                      border: Border.all(color: activeBorderColor, width: 1.dp),
                      boxShadow: widget.showShadow
                          ? [
                              BoxShadow(
                                color: colors.shadowColor.withValues(
                                  alpha: 0.08,
                                ),
                                offset: Offset(0, 2.dp),
                                blurRadius: 8.dp,
                              ),
                            ]
                          : null,
                    ),
                    child: Row(
                      children: [
                        if (widget.prefixWidget != null) ...[
                          widget.prefixWidget!,
                          Gap(8.dp),
                        ] else if (widget.prefixIconAsset != null) ...[
                          SvgPicture.asset(
                            widget.prefixIconAsset!,
                            width: 24.dp,
                            height: 24.dp,
                            colorFilter: ColorFilter.mode(
                              colors.primary,
                              BlendMode.srcIn,
                            ),
                          ),
                          Gap(8.dp),
                        ],
                        Expanded(
                          child: TextField(
                            controller: widget.controller,
                            focusNode: _focusNode,
                            enabled: widget.enabled,
                            readOnly: widget.readOnly,
                            onTap: widget.onTap,
                            obscureText: widget.isPassword && isObscured,
                            keyboardType: widget.keyboardType,
                            textInputAction: widget.textInputAction,
                            inputFormatters: widget.inputFormatters,
                            maxLines: widget.isPassword ? 1 : widget.maxLines,
                            textDirection: widget.textDirection,
                            onChanged: (value) {
                              field.didChange(value);
                              widget.onChanged?.call(value);
                            },
                            style: AppTypography.medium(context).copyWith(
                              fontSize: 16.sp,
                              height: 24 / 16,
                              letterSpacing: (-0.048).sp,
                              color: colors.textPrimary,
                            ),
                            decoration: InputDecoration(
                              isDense: true,
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                              hintText: widget.hintText,
                              hintStyle: AppTypography.medium(context).copyWith(
                                fontSize: 16.sp,
                                height: 24 / 16,
                                letterSpacing: (-0.048).sp,
                                color: colors.textMuted,
                              ),
                            ),
                          ),
                        ),
                        if (widget.isPassword) ...[
                          Gap(8.dp),
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => _obscureNotifier.value =
                                !_obscureNotifier.value,
                            child: Opacity(
                              opacity: isObscured ? 1.0 : 0.55,
                              child: SvgPicture.asset(
                                AppImages.icEye,
                                width: 24.dp,
                                height: 24.dp,
                                colorFilter: ColorFilter.mode(
                                  colors.primary,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                        ] else if (widget.suffixWidget != null) ...[
                          Gap(8.dp),
                          widget.suffixWidget!,
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
            if (effectiveError != null) ...[
              Gap(4.dp),
              Padding(
                padding: EdgeInsetsDirectional.only(start: 12.dp),
                child: Text(
                  effectiveError,
                  style: AppTypography.regular(context).copyWith(
                    fontSize: 12.sp,
                    height: 16 / 12,
                    color: colors.error,
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
