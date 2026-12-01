import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Reusable pill/rounded primary CTA button wired to [BrandColors].
class PrimaryButtonWidget extends StatelessWidget {
  const PrimaryButtonWidget({
    super.key,
    required this.label,
    this.onTap,
    this.leadingIconAsset,
    this.trailingIconAsset,
    this.leadingWidget,
    this.trailingWidget,
    this.matchIconDirection = true,
    this.isLoading = false,
    this.isEnabled = true,
    this.backgroundColor,
    this.disabledBackgroundColor,
    this.textColor,
    this.borderColor,
    this.borderRadius,
    this.padding,
    this.minHeight,
    this.width = double.infinity,
    this.textStyle,
  });

  final String label;
  final VoidCallback? onTap;
  final String? leadingIconAsset;
  final String? trailingIconAsset;
  final Widget? leadingWidget;
  final Widget? trailingWidget;
  final bool matchIconDirection;
  final bool isLoading;
  final bool isEnabled;
  final Color? backgroundColor;
  final Color? disabledBackgroundColor;
  final Color? textColor;
  final Color? borderColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final double? minHeight;
  final double? width;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final effectiveEnabled = isEnabled && !isLoading && onTap != null;
    final effectiveBg = effectiveEnabled
        ? (backgroundColor ?? colors.primary)
        : (disabledBackgroundColor ??
              (backgroundColor ?? colors.primary).withValues(alpha: 0.45));
    final effectiveFg = textColor ?? colors.onPrimary;
    final effectiveRadius = borderRadius ?? 999.dp;
    final effectiveMinHeight = minHeight ?? 44.dp;
    final effectivePadding =
        padding ??
        EdgeInsetsDirectional.symmetric(horizontal: 20.dp, vertical: 10.dp);

    return TapScale(
      enabled: effectiveEnabled,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        width: width,
        constraints: BoxConstraints(minHeight: effectiveMinHeight),
        padding: effectivePadding,
        decoration: BoxDecoration(
          color: effectiveBg,
          borderRadius: BorderRadius.circular(effectiveRadius),
          border: borderColor != null
              ? Border.all(color: borderColor!, width: 1.dp)
              : null,
        ),
        child: isLoading
            ? Center(
                child: SizedBox(
                  width: 20.dp,
                  height: 20.dp,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.dp,
                    valueColor: AlwaysStoppedAnimation<Color>(effectiveFg),
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: width == null
                    ? MainAxisSize.min
                    : MainAxisSize.max,
                children: [
                  if (leadingWidget != null) ...[
                    leadingWidget!,
                    Gap(8.dp),
                  ] else if (leadingIconAsset != null) ...[
                    SvgPicture.asset(
                      leadingIconAsset!,
                      width: 24.dp,
                      height: 24.dp,
                      matchTextDirection: matchIconDirection,
                      colorFilter: ColorFilter.mode(
                        effectiveFg,
                        BlendMode.srcIn,
                      ),
                    ),
                    Gap(8.dp),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style:
                          textStyle ??
                          AppTypography.semiBold(context).copyWith(
                            fontSize: 16.sp,
                            height: 24 / 16,
                            letterSpacing: (-0.048).sp,
                            color: effectiveFg,
                          ),
                    ),
                  ),
                  if (trailingWidget != null) ...[
                    Gap(8.dp),
                    trailingWidget!,
                  ] else if (trailingIconAsset != null) ...[
                    Gap(8.dp),
                    SvgPicture.asset(
                      trailingIconAsset!,
                      width: 24.dp,
                      height: 24.dp,
                      matchTextDirection: matchIconDirection,
                      colorFilter: ColorFilter.mode(
                        effectiveFg,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
