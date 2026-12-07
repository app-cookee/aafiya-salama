import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Descriptor for a single row inside [SettingsSectionCard].
class SettingsRowItem {
  const SettingsRowItem({
    required this.label,
    required this.iconAsset,
    this.trailingText,
    this.trailingWidget,
    this.onTap,
  });

  final String label;
  final String iconAsset;
  final String? trailingText;
  final Widget? trailingWidget;
  final VoidCallback? onTap;
}

/// Titled grouped settings card matching the Figma App Settings layout.
class SettingsSectionCard extends StatelessWidget {
  const SettingsSectionCard({
    super.key,
    required this.title,
    required this.items,
  });

  final String title;
  final List<SettingsRowItem> items;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: AppTypography.medium(context).copyWith(
            fontSize: 14.sp,
            height: 20 / 14,
            letterSpacing: (-0.042).sp,
            color: colors.textSecondary,
          ),
        ),
        Gap(12.dp),
        AppCardContainer(
          width: double.infinity,
          padding: EdgeInsets.all(12.dp),
          borderRadius: 18.dp,
          elevation: CardElevation.medium,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < items.length; i++) ...[
                _SettingsRow(item: items[i]),
                if (i < items.length - 1) ...[
                  Gap(8.dp),
                  Divider(height: 1.dp, thickness: 1.dp, color: colors.border),
                  Gap(8.dp),
                ],
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({required this.item});

  final SettingsRowItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    final row = Row(
      children: [
        Container(
          width: 36.dp,
          height: 36.dp,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors.subtleSurface,
          ),
          child: SvgPicture.asset(
            item.iconAsset,
            width: 16.dp,
            height: 16.dp,
            colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
          ),
        ),
        Gap(8.dp),
        Expanded(
          child: Text(
            item.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.medium(context).copyWith(
              fontSize: 14.sp,
              height: 21 / 14,
              letterSpacing: (-0.042).sp,
              color: colors.textPrimary,
            ),
          ),
        ),
        if (item.trailingWidget != null) ...[
          Gap(8.dp),
          item.trailingWidget!,
        ] else ...[
          if (item.trailingText != null) ...[
            Gap(8.dp),
            Text(
              item.trailingText!,
              style: AppTypography.regular(context).copyWith(
                fontSize: 12.sp,
                height: 18 / 12,
                color: colors.textSecondary,
              ),
            ),
          ],
          Gap(4.dp),
          SvgPicture.asset(
            AppImages.icChevronRight,
            width: 24.dp,
            height: 24.dp,
            matchTextDirection: true,
            colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
          ),
        ],
      ],
    );

    if (item.onTap == null) return row;
    return TapScale(onTap: item.onTap, child: row);
  }
}
