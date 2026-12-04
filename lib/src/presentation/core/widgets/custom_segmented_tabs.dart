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
class CustomSegmentedTabs<T> extends StatefulWidget {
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
  State<CustomSegmentedTabs<T>> createState() => _CustomSegmentedTabsState<T>();
}

class _CustomSegmentedTabsState<T> extends State<CustomSegmentedTabs<T>>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  double _alignmentForSelection() {
    if (widget.options.length <= 1) return 0.0;
    final foundIndex = widget.options.indexWhere(
      (o) => o.value == widget.selectedValue,
    );
    final selectedIndex = foundIndex < 0 ? 0 : foundIndex;
    return -1.0 + (2.0 * selectedIndex / (widget.options.length - 1));
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
      lowerBound: -1.0,
      upperBound: 1.0,
      value: _alignmentForSelection(),
    );
  }

  @override
  void didUpdateWidget(covariant CustomSegmentedTabs<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    final target = _alignmentForSelection();
    if (_controller.value != target) {
      _controller.animateTo(
        target,
        duration: widget.duration,
        curve: widget.curve,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.options.isEmpty) return const SizedBox.shrink();

    final colors = context.brandColors;
    final effectiveTrackColor = widget.trackColor ?? colors.paleTeal;
    final effectiveActiveBg = widget.activeTabColor ?? colors.onPrimary;
    final effectiveActiveText = widget.activeTextColor ?? colors.textPrimary;
    final effectiveInactiveText =
        widget.inactiveTextColor ?? colors.textPrimary;
    final effectiveTrackPadding = widget.trackPadding ?? EdgeInsets.all(4.dp);
    final effectiveTabPadding =
        widget.tabPadding ??
        EdgeInsetsDirectional.symmetric(horizontal: 8.dp, vertical: 6.dp);
    final effectiveRadius = widget.borderRadius ?? 999.dp;
    final effectiveTabRadius = widget.tabBorderRadius ?? 99.dp;
    final effectiveMinHeight = widget.tabMinHeight ?? 32.dp;
    final baseStyle = widget.textStyle ?? AppTypography.semiBold(context);

    return Container(
      width: double.infinity,
      padding: effectiveTrackPadding,
      decoration: BoxDecoration(
        color: effectiveTrackColor,
        borderRadius: BorderRadius.circular(effectiveRadius),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Align(
                  alignment: AlignmentDirectional(_controller.value, 0.0),
                  child: child,
                );
              },
              child: FractionallySizedBox(
                widthFactor: 1 / widget.options.length,
                heightFactor: 1.0,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: effectiveActiveBg,
                    borderRadius: BorderRadius.circular(effectiveTabRadius),
                  ),
                ),
              ),
            ),
          ),
          Row(
            children: widget.options.map((option) {
              final isSelected = option.value == widget.selectedValue;
              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => widget.onChanged(option.value),
                  child: Container(
                    constraints: BoxConstraints(minHeight: effectiveMinHeight),
                    padding: effectiveTabPadding,
                    alignment: Alignment.center,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: AnimatedDefaultTextStyle(
                        duration: widget.duration,
                        curve: widget.curve,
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
      ),
    );
  }
}
