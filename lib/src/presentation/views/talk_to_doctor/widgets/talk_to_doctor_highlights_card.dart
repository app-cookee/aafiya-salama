import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Card displaying key telehealth highlights with check indicators.
class TalkToDoctorHighlightsCard extends StatelessWidget {
  const TalkToDoctorHighlightsCard({super.key, required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return AppCardContainer(
      width: double.infinity,
      borderRadius: 24.dp,
      elevation: CardElevation.low,
      padding: EdgeInsets.all(16.dp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) Gap(12.dp),
            Row(
              children: [
                Container(
                  width: 18.dp,
                  height: 18.dp,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.tealAccent,
                    shape: BoxShape.circle,
                  ),
                  child: SvgPicture.asset(
                    AppImages.icCheck,
                    width: 12.dp,
                    height: 12.dp,
                    colorFilter: ColorFilter.mode(
                      colors.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                Gap(10.dp),
                Expanded(
                  child: Text(
                    items[i],
                    style: AppTypography.medium(context).copyWith(
                      fontSize: 14.sp,
                      height: 20 / 14,
                      letterSpacing: (-0.003 * 14).sp,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
