import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Reusable OTP/PIN input matching Figma (`48.dp` boxes, `12.dp` radius,
/// active brand border, elevation shadow, instant typing, paste & backspace).
///
/// Uses a single hidden [TextField] backed by one [TextEditingController] and
/// one [FocusNode] over the visual boxes so fast typing never drops digits due
/// to IME focus-switching delays. Always renders LTR so digits enter left-to-right.
class OtpCodeInput extends StatefulWidget {
  const OtpCodeInput({
    super.key,
    this.length = 6,
    this.onChanged,
    this.onCompleted,
    this.boxHeight,
    this.borderRadius,
    this.activeBorderColor,
    this.inactiveBorderColor,
    this.backgroundColor,
    this.initialValue,
    this.obscureText = false,
    this.autofocus = false,
  });

  final int length;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final double? boxHeight;
  final double? borderRadius;
  final Color? activeBorderColor;
  final Color? inactiveBorderColor;
  final Color? backgroundColor;
  final String? initialValue;
  final bool obscureText;
  final bool autofocus;

  @override
  State<OtpCodeInput> createState() => _OtpCodeInputState();
}

class _OtpCodeInputState extends State<OtpCodeInput> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  late final Listenable _mergedListenable;

  @override
  void initState() {
    super.initState();
    final initial = (widget.initialValue ?? '').replaceAll(RegExp(r'\D'), '');
    final clamped = initial.length > widget.length
        ? initial.substring(0, widget.length)
        : initial;
    _controller = TextEditingController(text: clamped);
    _focusNode = FocusNode();
    _mergedListenable = Listenable.merge([_controller, _focusNode]);
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _handleChanged(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    final code = digits.length > widget.length
        ? digits.substring(0, widget.length)
        : digits;

    if (code != _controller.text) {
      _controller.value = TextEditingValue(
        text: code,
        selection: TextSelection.collapsed(offset: code.length),
      );
    }

    widget.onChanged?.call(code);
    if (code.length == widget.length) {
      _focusNode.unfocus();
      widget.onCompleted?.call(code);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final effectiveHeight = widget.boxHeight ?? 48.dp;
    final effectiveRadius = widget.borderRadius ?? 12.dp;
    final effectiveActiveBorder = widget.activeBorderColor ?? colors.primary;
    final effectiveInactiveBorder = widget.inactiveBorderColor ?? colors.border;
    final effectiveBg = widget.backgroundColor ?? colors.cardBg;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        alignment: Alignment.center,
        children: [
          IgnorePointer(
            child: ListenableBuilder(
              listenable: _mergedListenable,
              builder: (context, _) {
                final text = _controller.text;
                final hasFocus = _focusNode.hasFocus;

                return Row(
                  spacing: 8.dp,
                  children: List.generate(widget.length, (index) {
                    final hasValue = index < text.length;
                    final isActiveSlot =
                        hasFocus &&
                        (index == text.length ||
                            (text.length == widget.length &&
                                index == widget.length - 1));
                    final borderColor = (hasValue || isActiveSlot)
                        ? effectiveActiveBorder
                        : effectiveInactiveBorder;
                    final displayChar = hasValue
                        ? (widget.obscureText ? '●' : text[index])
                        : '';

                    return Expanded(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 120),
                        constraints: BoxConstraints(minHeight: effectiveHeight),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: effectiveBg,
                          borderRadius: BorderRadius.circular(effectiveRadius),
                          border: Border.all(color: borderColor, width: 1.dp),
                          boxShadow: [
                            BoxShadow(
                              color: colors.shadowColor.withValues(alpha: 0.08),
                              offset: Offset(0, 2.dp),
                              blurRadius: 8.dp,
                            ),
                          ],
                        ),
                        child: Text(
                          displayChar,
                          style: AppTypography.semiBold(context).copyWith(
                            fontSize: 18.sp,
                            height: 24 / 18,
                            letterSpacing: (-0.054).sp,
                            color: colors.textPrimary,
                          ),
                        ),
                      ),
                    );
                  }),
                );
              },
            ),
          ),
          Positioned.fill(
            child: Opacity(
              opacity: 0.0,
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                autofocus: widget.autofocus,
                keyboardType: TextInputType.number,
                maxLength: widget.length,
                showCursor: false,
                enableInteractiveSelection: false,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: _handleChanged,
                decoration: const InputDecoration(
                  counterText: '',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
