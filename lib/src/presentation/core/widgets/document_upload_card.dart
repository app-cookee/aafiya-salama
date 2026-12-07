import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/dashed_border_painter.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Dashed-border document upload card with a leading preview icon and upload/remove action.
class DocumentUploadCard extends StatelessWidget {
  const DocumentUploadCard({
    super.key,
    required this.label,
    required this.title,
    required this.subtitle,
    required this.iconAsset,
    required this.hasFile,
    required this.onTap,
    required this.onRemove,
    this.isRequired = false,
  });

  final String label;
  final String title;
  final String subtitle;
  final String iconAsset;
  final bool hasFile;
  final VoidCallback onTap;
  final VoidCallback onRemove;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: label,
                style: AppTypography.medium(context).copyWith(
                  fontSize: 14.sp,
                  height: 20 / 14,
                  letterSpacing: (-0.042).sp,
                  color: colors.textSecondary,
                ),
              ),
              if (isRequired)
                TextSpan(
                  text: ' *',
                  style: AppTypography.medium(context).copyWith(
                    fontSize: 14.sp,
                    height: 20 / 14,
                    color: colors.error,
                  ),
                ),
            ],
          ),
        ),
        Gap(8.dp),
        TapScale(
          onTap: onTap,
          child: CustomPaint(
            foregroundPainter: DashedBorderPainter(
              color: colors.border,
              strokeWidth: 1.dp,
              dashWidth: 5.dp,
              dashGap: 4.dp,
              radius: 16.dp,
            ),
            child: Container(
              padding: EdgeInsetsDirectional.fromSTEB(9.dp, 9.dp, 21.dp, 9.dp),
              decoration: BoxDecoration(
                color: colors.subtleSurface,
                borderRadius: BorderRadius.circular(16.dp),
                boxShadow: [
                  BoxShadow(
                    color: colors.shadowColor.withValues(alpha: 0.08),
                    offset: Offset(0, 2.dp),
                    blurRadius: 8.dp,
                  ),
                ],
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 56.dp,
                    height: 56.dp,
                    child: Image.asset(
                      iconAsset,
                      width: 56.dp,
                      height: 56.dp,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Gap(8.dp),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.medium(context).copyWith(
                            fontSize: 14.sp,
                            height: 20 / 14,
                            letterSpacing: (-0.042).sp,
                            color: colors.textPrimary,
                          ),
                        ),
                        Gap(2.dp),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.medium(context).copyWith(
                            fontSize: 12.sp,
                            height: 18 / 12,
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(8.dp),
                  if (hasFile)
                    TapScale(
                      onTap: onRemove,
                      child: SvgPicture.asset(
                        AppImages.icTrash,
                        width: 20.dp,
                        height: 20.dp,
                        colorFilter: ColorFilter.mode(
                          colors.error,
                          BlendMode.srcIn,
                        ),
                      ),
                    )
                  else
                    SvgPicture.asset(
                      AppImages.icUpload,
                      width: 20.dp,
                      height: 20.dp,
                      colorFilter: ColorFilter.mode(
                        colors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
