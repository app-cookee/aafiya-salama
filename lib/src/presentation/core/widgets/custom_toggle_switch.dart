import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Reusable pill toggle switch wired to [BrandColors] and RTL directionality.
class CustomToggleSwitch extends StatelessWidget {
  const CustomToggleSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.enabled = true,
    this.activeTrackColor,
    this.inactiveTrackColor,
    this.thumbColor,
    this.width,
    this.height,
    this.thumbSize,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final bool enabled;
  final Color? activeTrackColor;
  final Color? inactiveTrackColor;
  final Color? thumbColor;
  final double? width;
  final double? height;
  final double? thumbSize;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final effectiveEnabled = enabled && onChanged != null;
    final effectiveWidth = width ?? 34.dp;
    final effectiveHeight = height ?? 20.dp;
    final effectiveThumbSize = thumbSize ?? 14.dp;
    final effectiveTrackColor = value
        ? (activeTrackColor ?? colors.tealAccent)
        : (inactiveTrackColor ?? colors.disabledSurface);

    return TapScale(
      enabled: effectiveEnabled,
      onTap: effectiveEnabled ? () => onChanged!(!value) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        width: effectiveWidth,
        height: effectiveHeight,
        padding: EdgeInsets.all(3.dp),
        decoration: BoxDecoration(
          color: effectiveEnabled
              ? effectiveTrackColor
              : effectiveTrackColor.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(999.dp),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 160),
          alignment: value
              ? AlignmentDirectional.centerEnd
              : AlignmentDirectional.centerStart,
          child: Container(
            width: effectiveThumbSize,
            height: effectiveThumbSize,
            decoration: BoxDecoration(
              color: thumbColor ?? colors.onPrimary,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
