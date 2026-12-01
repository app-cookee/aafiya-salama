import 'dart:ui';

import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Reusable rounded-top modal bottom sheet shell matching Figma (`36.dp` top
/// radius, `#BFD8D5` drag handle, padding-first layout).
class CustomBottomSheetWidget extends StatelessWidget {
  const CustomBottomSheetWidget({
    super.key,
    required this.child,
    this.padding,
    this.backgroundColor,
    this.handleColor,
    this.borderRadius,
    this.showDragHandle = true,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Color? handleColor;
  final double? borderRadius;
  final bool showDragHandle;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final effectiveBg = backgroundColor ?? colors.scaffoldBg;
    final effectiveHandle = handleColor ?? colors.paleTeal;
    final effectiveRadius = borderRadius ?? 36.dp;
    final effectivePadding =
        padding ?? EdgeInsetsDirectional.fromSTEB(24.dp, 12.dp, 24.dp, 24.dp);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: effectiveBg,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(effectiveRadius),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: effectivePadding,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showDragHandle) ...[
                Container(
                  width: 45.dp,
                  height: 5.dp,
                  decoration: BoxDecoration(
                    color: effectiveHandle,
                    borderRadius: BorderRadius.circular(30.dp),
                  ),
                ),
                Gap(16.dp),
              ],
              child,
            ],
          ),
        ),
      ),
    );
  }
}

/// Shows a blurred deep-green backdrop modal sheet wrapping [child] inside
/// [CustomBottomSheetWidget].
Future<T?> showCustomBottomSheet<T>({
  required BuildContext context,
  required Widget child,
  bool isDismissible = true,
  bool enableDrag = true,
  EdgeInsetsGeometry? padding,
}) {
  final colors = context.brandColors;

  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    backgroundColor: Colors.transparent,
    barrierColor: colors.primary.withValues(alpha: 0.65),
    builder: (sheetContext) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
        child: CustomBottomSheetWidget(padding: padding, child: child),
      );
    },
  );
}
