import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Bottom action row for Steps 2–4: circular `42.dp` back button + primary CTA.
class ClaimStepActionsRow extends StatelessWidget {
  const ClaimStepActionsRow({
    super.key,
    required this.onBack,
    required this.primaryLabel,
    required this.onPrimaryTap,
    this.primaryLeadingIconAsset,
    this.primaryTrailingIconAsset,
    this.matchPrimaryIconDirection = true,
  });

  final VoidCallback onBack;
  final String primaryLabel;
  final VoidCallback onPrimaryTap;
  final String? primaryLeadingIconAsset;
  final String? primaryTrailingIconAsset;
  final bool matchPrimaryIconDirection;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return Row(
      children: [
        TapScale(
          onTap: onBack,
          child: Container(
            width: 42.dp,
            height: 42.dp,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.cardBg,
              shape: BoxShape.circle,
              border: Border.all(color: colors.border, width: 1.3.dp),
            ),
            child: SvgPicture.asset(
              AppImages.icChevronLeftLg,
              width: 30.dp,
              height: 30.dp,
              matchTextDirection: true,
              colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
            ),
          ),
        ),
        Gap(16.dp),
        Expanded(
          child: PrimaryButtonWidget(
            label: primaryLabel,
            leadingIconAsset: primaryLeadingIconAsset,
            trailingIconAsset: primaryTrailingIconAsset,
            matchIconDirection: matchPrimaryIconDirection,
            onTap: onPrimaryTap,
          ),
        ),
      ],
    );
  }
}
