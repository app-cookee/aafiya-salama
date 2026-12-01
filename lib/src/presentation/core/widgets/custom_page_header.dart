import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Reusable page header with an elevated circular back button (44.dp touch
/// target, RTL-mirrored chevron) and a two-tone Light + SemiBold title.
class CustomPageHeader extends StatelessWidget {
  const CustomPageHeader({
    super.key,
    required this.titlePrefix,
    required this.titleEmphasis,
    this.onBack,
    this.trailing,
    this.padding,
    this.showBackButton = true,
  });

  final String titlePrefix;
  final String titleEmphasis;
  final VoidCallback? onBack;
  final Widget? trailing;
  final EdgeInsetsGeometry? padding;
  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final effectivePadding =
        padding ?? EdgeInsetsDirectional.fromSTEB(24.dp, 8.dp, 24.dp, 8.dp);

    return Padding(
      padding: effectivePadding,
      child: Row(
        children: [
          if (showBackButton) ...[
            TapScale(
              onTap: onBack ?? () => context.router.maybePop(),
              child: Container(
                width: 44.dp,
                height: 44.dp,
                alignment: Alignment.center,
                child: Container(
                  width: 32.dp,
                  height: 32.dp,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.onPrimary,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: colors.shadowColor.withValues(alpha: 0.12),
                        offset: Offset(0, 8.dp),
                        blurRadius: 12.dp,
                      ),
                    ],
                  ),
                  child: SvgPicture.asset(
                    AppImages.icChevronLeft,
                    width: 24.dp,
                    height: 24.dp,
                    matchTextDirection: true,
                    colorFilter: ColorFilter.mode(
                      colors.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
            Gap(6.dp),
          ],
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: titlePrefix,
                    style: AppTypography.light(context).copyWith(
                      fontSize: 18.sp,
                      height: 26 / 18,
                      letterSpacing: (-0.3).sp,
                      color: colors.textPrimary,
                    ),
                  ),
                  TextSpan(
                    text: titleEmphasis,
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 18.sp,
                      height: 26 / 18,
                      letterSpacing: (-0.3).sp,
                      color: colors.textPrimary,
                    ),
                  ),
                ],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (trailing != null) ...[Gap(8.dp), trailing!],
        ],
      ),
    );
  }
}
