import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Shadow presets matching the Figma elevation tokens.
enum CardElevation { none, low, medium }

/// Reusable white-label card container with consistent surface color,
/// border, elevation shadow, optional clipping, and optional [TapScale].
class AppCardContainer extends StatelessWidget {
  const AppCardContainer({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.width,
    this.borderRadius,
    this.backgroundColor,
    this.borderColor,
    this.borderWidth,
    this.elevation = CardElevation.low,
    this.boxShadow,
    this.clipContent = true,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? borderRadius;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderWidth;
  final CardElevation elevation;
  final List<BoxShadow>? boxShadow;
  final bool clipContent;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final effectiveRadius = borderRadius ?? 24.dp;
    final resolvedRadius = BorderRadius.circular(effectiveRadius);

    final effectiveShadows =
        boxShadow ??
        switch (elevation) {
          CardElevation.none => null,
          CardElevation.low => [
            BoxShadow(
              color: colors.shadowColor.withValues(alpha: 0.08),
              offset: Offset(0, 2.dp),
              blurRadius: 8.dp,
            ),
          ],
          CardElevation.medium => [
            BoxShadow(
              color: colors.shadowColor.withValues(alpha: 0.12),
              offset: Offset(0, 8.dp),
              blurRadius: 24.dp,
            ),
          ],
        };

    final Border? effectiveBorder = (borderColor != null || borderWidth != null)
        ? Border.all(
            color: borderColor ?? colors.cardBorder,
            width: borderWidth ?? 1.dp,
          )
        : null;

    Widget content = padding != null
        ? Padding(padding: padding!, child: child)
        : child;

    if (clipContent) {
      content = ClipRRect(borderRadius: resolvedRadius, child: content);
    }

    Widget card = Container(
      width: width,
      margin: margin,
      decoration: BoxDecoration(
        color: backgroundColor ?? colors.cardBg,
        borderRadius: resolvedRadius,
        border: effectiveBorder,
        boxShadow: effectiveShadows,
      ),
      child: content,
    );

    if (onTap != null) {
      card = TapScale(onTap: onTap, child: card);
    }

    return card;
  }
}
