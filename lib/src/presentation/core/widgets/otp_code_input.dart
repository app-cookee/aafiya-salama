import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Reusable 6-digit OTP input matching Figma (`48.dp` boxes, `12.dp` radius,
/// active brand border, elevation shadow, paste & backspace support).
///
/// Always renders LTR regardless of locale so verification digits enter left
/// to right. Uses controllers & focus nodes with zero `setState`.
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

  @override
  State<OtpCodeInput> createState() => _OtpCodeInputState();
}

class _OtpCodeInputState extends State<OtpCodeInput> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;
  late final Listenable _mergedListenable;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialValue ?? '';
    _controllers = List.generate(widget.length, (i) {
      final char = i < initial.length ? initial[i] : '';
      return TextEditingController(text: char);
    });
    _focusNodes = List.generate(widget.length, (_) => FocusNode());
    _mergedListenable = Listenable.merge([..._controllers, ..._focusNodes]);
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  String get _currentCode => _controllers.map((c) => c.text).join();

  void _emitCode() {
    final code = _currentCode;
    widget.onChanged?.call(code);
    if (code.length == widget.length) {
      widget.onCompleted?.call(code);
    }
  }

  void _handleChanged(int index, String value) {
    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length > 1) {
      // Handle paste across boxes.
      for (var i = 0; i < widget.length; i++) {
        final targetIndex = index + i;
        if (targetIndex >= widget.length) break;
        _controllers[targetIndex].text = i < digitsOnly.length
            ? digitsOnly[i]
            : '';
      }
      final nextIndex = (index + digitsOnly.length).clamp(0, widget.length - 1);
      _focusNodes[nextIndex].requestFocus();
      _emitCode();
      return;
    }

    if (digitsOnly.isEmpty) {
      _controllers[index].clear();
      if (index > 0) {
        _focusNodes[index - 1].requestFocus();
      }
      _emitCode();
      return;
    }

    _controllers[index].text = digitsOnly;
    _controllers[index].selection = const TextSelection.collapsed(offset: 1);
    if (index + 1 < widget.length) {
      _focusNodes[index + 1].requestFocus();
    } else {
      _focusNodes[index].unfocus();
    }
    _emitCode();
  }

  KeyEventResult _handleKeyEvent(int index, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace &&
        _controllers[index].text.isEmpty &&
        index > 0) {
      _controllers[index - 1].clear();
      _focusNodes[index - 1].requestFocus();
      _emitCode();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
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
      child: ListenableBuilder(
        listenable: _mergedListenable,
        builder: (context, _) {
          return Row(
            spacing: 8.dp,
            children: List.generate(widget.length, (index) {
              final hasValue = _controllers[index].text.isNotEmpty;
              final isFocused = _focusNodes[index].hasFocus;
              final borderColor = (hasValue || isFocused)
                  ? effectiveActiveBorder
                  : effectiveInactiveBorder;

              return Expanded(
                child: Focus(
                  onKeyEvent: (_, event) => _handleKeyEvent(index, event),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 140),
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
                    child: TextField(
                      controller: _controllers[index],
                      focusNode: _focusNodes[index],
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      obscureText: widget.obscureText,
                      obscuringCharacter: '●',
                      maxLength: widget.length,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (val) => _handleChanged(index, val),
                      style: AppTypography.semiBold(context).copyWith(
                        fontSize: 18.sp,
                        height: 24 / 18,
                        letterSpacing: (-0.054).sp,
                        color: colors.textPrimary,
                      ),
                      decoration: const InputDecoration(
                        counterText: '',
                        isDense: true,
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}
