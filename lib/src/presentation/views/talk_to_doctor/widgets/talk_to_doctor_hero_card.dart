import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Hero photograph card with bottom gradient overlay on [TalkToDoctorScreen].
class TalkToDoctorHeroCard extends StatelessWidget {
  const TalkToDoctorHeroCard({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return Container(
      width: double.infinity,
      height: 182.dp,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.dp),
        border: Border.all(color: colors.cardBorder, width: 1.dp),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(11.dp),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              AppImages.talkToDoctorHero,
              fit: BoxFit.cover,
              matchTextDirection: true,
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [colors.primary.withValues(alpha: 0), colors.primary],
                ),
              ),
            ),
            PositionedDirectional(
              start: 0,
              end: 0,
              bottom: 0,
              child: Padding(
                padding: EdgeInsets.all(16.dp),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 259.dp),
                    child: Text(
                      title,
                      style: AppTypography.medium(context).copyWith(
                        fontSize: 16.sp,
                        height: 24 / 16,
                        letterSpacing: (-0.003 * 16).sp,
                        color: colors.onPrimary,
                        shadows: [
                          Shadow(
                            color: colors.shadowColor.withValues(alpha: 0.08),
                            offset: Offset(0, 2.dp),
                            blurRadius: 8.dp,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
