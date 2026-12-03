import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Card displaying masked or unmasked personal contact details with a toggle.
class ProfileDetailsCard extends StatelessWidget {
  const ProfileDetailsCard({
    super.key,
    required this.showDetails,
    required this.onToggleDetails,
  });

  final bool showDetails;
  final VoidCallback onToggleDetails;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    final rows = [
      (
        label: l10n.emiratesId,
        value: showDetails
            ? l10n.profileEmiratesIdFull
            : l10n.profileEmiratesIdMasked,
      ),
      (
        label: l10n.emailLabel,
        value: showDetails ? l10n.profileEmailFull : l10n.profileEmailMasked,
      ),
      (
        label: l10n.profileMobileLabel,
        value: showDetails ? l10n.profileMobileFull : l10n.profileMobileMasked,
      ),
    ];

    return AppCardContainer(
      width: double.infinity,
      padding: EdgeInsets.all(12.dp),
      borderRadius: 18.dp,
      elevation: CardElevation.medium,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final row in rows) ...[
            _DetailRow(label: row.label, value: row.value),
            Gap(8.dp),
            Divider(height: 1.dp, thickness: 1.dp, color: colors.border),
            Gap(8.dp),
          ],
          TapScale(
            key: const Key('profile_toggle_details_button'),
            onTap: onToggleDetails,
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 8.dp,
                vertical: 2.dp,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    showDetails ? AppImages.icEyeOff : AppImages.icEye,
                    width: 18.dp,
                    height: 18.dp,
                    colorFilter: ColorFilter.mode(
                      colors.primaryAccent,
                      BlendMode.srcIn,
                    ),
                  ),
                  Gap(8.dp),
                  Text(
                    showDetails
                        ? l10n.profileHideDetails
                        : l10n.profileShowDetails,
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 14.sp,
                      height: 24 / 14,
                      letterSpacing: (-0.003 * 14).sp,
                      color: colors.primaryAccent,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final style = AppTypography.regular(context).copyWith(
      fontSize: 14.sp,
      height: 21 / 14,
      letterSpacing: (-0.003 * 14).sp,
      color: colors.textPrimary,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Gap(14.dp),
        Flexible(
          child: Text(
            value,
            style: style,
            textAlign: TextAlign.end,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
