import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Descriptor for a single row inside [ProfileMenuCard].
class ProfileMenuItem {
  const ProfileMenuItem({
    required this.label,
    required this.onTap,
    this.iconAsset,
    this.fallbackIcon,
    this.isDestructive = false,
  });

  final String label;
  final String? iconAsset;
  final IconData? fallbackIcon;
  final bool isDestructive;
  final VoidCallback onTap;
}

/// Grouped navigation and account action list card on the Profile screen.
class ProfileMenuCard extends StatelessWidget {
  const ProfileMenuCard({super.key, required this.items});

  final List<ProfileMenuItem> items;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return AppCardContainer(
      width: double.infinity,
      padding: EdgeInsets.all(12.dp),
      borderRadius: 18.dp,
      elevation: CardElevation.medium,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            _ProfileMenuRow(item: items[i]),
            if (i < items.length - 1) ...[
              Gap(8.dp),
              Divider(height: 1.dp, thickness: 1.dp, color: colors.border),
              Gap(8.dp),
            ],
          ],
        ],
      ),
    );
  }
}

class _ProfileMenuRow extends StatelessWidget {
  const _ProfileMenuRow({required this.item});

  final ProfileMenuItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final foreground = item.isDestructive ? colors.error : colors.textPrimary;
    final badgeBg = item.isDestructive
        ? colors.error.withValues(alpha: 0.1)
        : colors.subtleSurface;

    return TapScale(
      onTap: item.onTap,
      child: Row(
        children: [
          Container(
            width: 36.dp,
            height: 36.dp,
            decoration: BoxDecoration(shape: BoxShape.circle, color: badgeBg),
            alignment: Alignment.center,
            child: item.iconAsset != null
                ? SvgPicture.asset(
                    item.iconAsset!,
                    width: 16.dp,
                    height: 16.dp,
                    colorFilter: ColorFilter.mode(foreground, BlendMode.srcIn),
                  )
                : Icon(
                    item.fallbackIcon ?? Icons.circle_outlined,
                    size: 16.dp,
                    color: foreground,
                  ),
          ),
          Gap(8.dp),
          Expanded(
            child: Text(
              item.label,
              style: AppTypography.medium(context).copyWith(
                fontSize: 14.sp,
                height: 21 / 14,
                letterSpacing: (-0.003 * 14).sp,
                color: foreground,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Gap(14.dp),
          SvgPicture.asset(
            AppImages.icChevronRight,
            width: 24.dp,
            height: 24.dp,
            matchTextDirection: true,
            colorFilter: ColorFilter.mode(foreground, BlendMode.srcIn),
          ),
        ],
      ),
    );
  }
}
