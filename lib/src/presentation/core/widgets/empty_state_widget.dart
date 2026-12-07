import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Shared empty-data state matching Figma (`62 No data`) with an elevated
/// circular icon, two-tone Light + SemiBold title, and subtitle.
///
/// When [titlePrefix], [titleEmphasis], or [subtitle] are omitted, common
/// localized fallback copy is used automatically.
class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    super.key,
    this.titlePrefix,
    this.titleEmphasis,
    this.subtitle,
    this.iconAsset,
    this.padding,
  });

  final String? titlePrefix;
  final String? titleEmphasis;
  final String? subtitle;
  final String? iconAsset;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    final hasCustomTitle = titlePrefix != null || titleEmphasis != null;
    final effectivePrefix = hasCustomTitle
        ? (titlePrefix ?? '')
        : l10n.emptyStateDefaultTitlePrefix;
    final effectiveEmphasis = hasCustomTitle
        ? (titleEmphasis ?? '')
        : l10n.emptyStateDefaultTitleEmphasis;
    final effectiveSubtitle = subtitle ?? l10n.emptyStateDefaultSubtitle;

    return Center(
      child: Padding(
        padding:
            padding ??
            EdgeInsetsDirectional.symmetric(horizontal: 24.dp, vertical: 32.dp),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsetsDirectional.all(26.dp),
              decoration: BoxDecoration(
                color: colors.cardBg,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: colors.shadowColor.withValues(alpha: 0.12),
                    offset: Offset(0, 8.dp),
                    blurRadius: 24.dp,
                  ),
                ],
              ),
              child: SvgPicture.asset(
                iconAsset ?? AppImages.icFile,
                width: 34.dp,
                height: 34.dp,
                colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
              ),
            ),
            Gap(18.dp),
            Text.rich(
              TextSpan(
                children: [
                  if (effectivePrefix.isNotEmpty)
                    TextSpan(
                      text: effectivePrefix,
                      style: AppTypography.light(context).copyWith(
                        fontSize: 20.sp,
                        height: 1.31,
                        color: colors.textPrimary,
                      ),
                    ),
                  if (effectiveEmphasis.isNotEmpty)
                    TextSpan(
                      text: effectiveEmphasis,
                      style: AppTypography.semiBold(context).copyWith(
                        fontSize: 20.sp,
                        height: 1.31,
                        color: colors.textPrimary,
                      ),
                    ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            if (effectiveSubtitle.isNotEmpty) ...[
              Gap(4.dp),
              Text(
                effectiveSubtitle,
                textAlign: TextAlign.center,
                style: AppTypography.regular(context).copyWith(
                  fontSize: 12.sp,
                  height: 18 / 12,
                  letterSpacing: (-0.036).sp,
                  color: colors.textSecondary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
