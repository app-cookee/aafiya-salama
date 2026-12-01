import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Option item for [CustomSegmentedTabs].
@immutable
class SegmentTabOption<T> {
  const SegmentTabOption({required this.value, required this.label});

  final T value;
  final String label;
}

/// Reusable pill segmented tab control matching Figma's pale-teal track
/// with a smoothly sliding white active pill (LTR & RTL safe).
class CustomSegmentedTabs<T> extends StatelessWidget {
  const CustomSegmentedTabs({
    super.key,
    required this.options,
    required this.selectedValue,
    required this.onChanged,
    this.trackColor,
    this.activeTabColor,
    this.activeTextColor,
    this.inactiveTextColor,
    this.trackPadding,
    this.tabPadding,
    this.borderRadius,
    this.tabBorderRadius,
    this.tabMinHeight,
    this.textStyle,
    this.duration = const Duration(milliseconds: 240),
    this.curve = Curves.easeOutCubic,
  });

  final List<SegmentTabOption<T>> options;
  final T selectedValue;
  final ValueChanged<T> onChanged;
  final Color? trackColor;
  final Color? activeTabColor;
  final Color? activeTextColor;
  final Color? inactiveTextColor;
  final EdgeInsetsGeometry? trackPadding;
  final EdgeInsetsGeometry? tabPadding;
  final double? borderRadius;
  final double? tabBorderRadius;
  final double? tabMinHeight;
  final TextStyle? textStyle;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    if (options.isEmpty) return const SizedBox.shrink();

    final colors = context.brandColors;
    final effectiveTrackColor = trackColor ?? colors.paleTeal;
    final effectiveActiveBg = activeTabColor ?? colors.onPrimary;
    final effectiveActiveText = activeTextColor ?? colors.textPrimary;
    final effectiveInactiveText = inactiveTextColor ?? colors.textPrimary;
    final effectiveTrackPadding = trackPadding ?? EdgeInsets.all(4.dp);
    final effectiveTabPadding =
        tabPadding ??
        EdgeInsetsDirectional.symmetric(horizontal: 8.dp, vertical: 6.dp);
    final effectiveRadius = borderRadius ?? 999.dp;
    final effectiveTabRadius = tabBorderRadius ?? 99.dp;
    final effectiveMinHeight = tabMinHeight ?? 32.dp;
    final baseStyle = textStyle ?? AppTypography.semiBold(context);
    final foundIndex = options.indexWhere((o) => o.value == selectedValue);
    final selectedIndex = foundIndex < 0 ? 0 : foundIndex;

    return Container(
      width: double.infinity,
      padding: effectiveTrackPadding,
      decoration: BoxDecoration(
        color: effectiveTrackColor,
        borderRadius: BorderRadius.circular(effectiveRadius),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tabWidth = constraints.maxWidth / options.length;

          return Stack(
            children: [
              AnimatedPositionedDirectional(
                duration: duration,
                curve: curve,
                top: 0,
                bottom: 0,
                start: selectedIndex * tabWidth,
                width: tabWidth,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: effectiveActiveBg,
                    borderRadius: BorderRadius.circular(effectiveTabRadius),
                  ),
                ),
              ),
              Row(
                children: options.map((option) {
                  final isSelected = option.value == selectedValue;
                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => onChanged(option.value),
                      child: Container(
                        constraints: BoxConstraints(
                          minHeight: effectiveMinHeight,
                        ),
                        padding: effectiveTabPadding,
                        alignment: Alignment.center,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: AnimatedDefaultTextStyle(
                            duration: duration,
                            curve: curve,
                            style: baseStyle.copyWith(
                              fontSize: 12.sp,
                              height: 20 / 12,
                              color: isSelected
                                  ? effectiveActiveText
                                  : effectiveInactiveText,
                            ),
                            child: Text(
                              option.label,
                              maxLines: 1,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}
