import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_bottomsheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Upload source option returned by [UploadOptionBottomSheet].
enum UploadSourceOption { camera, files }

/// Modal bottom sheet prompting the user to pick Camera or Files.
class UploadOptionBottomSheet extends StatelessWidget {
  const UploadOptionBottomSheet({super.key});

  static Future<UploadSourceOption?> show(BuildContext context) {
    return showCustomBottomSheet<UploadSourceOption>(
      context: context,
      padding: EdgeInsetsDirectional.fromSTEB(24.dp, 12.dp, 24.dp, 24.dp),
      child: const UploadOptionBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: l10n.uploadOptionTitlePrefix,
                style: AppTypography.light(context).copyWith(
                  fontSize: 18.sp,
                  height: 26 / 18,
                  letterSpacing: (-0.054).sp,
                  color: colors.textPrimary,
                ),
              ),
              TextSpan(
                text: l10n.uploadOptionTitleEmphasis,
                style: AppTypography.semiBold(context).copyWith(
                  fontSize: 18.sp,
                  height: 26 / 18,
                  letterSpacing: (-0.054).sp,
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        Gap(12.dp),
        Row(
          children: [
            Expanded(
              child: _OptionTile(
                iconAsset: AppImages.icCamera,
                label: l10n.uploadOptionCamera,
                onTap: () =>
                    Navigator.of(context).pop(UploadSourceOption.camera),
              ),
            ),
            Gap(12.dp),
            Expanded(
              child: _OptionTile(
                iconAsset: AppImages.icFolder,
                label: l10n.uploadOptionFiles,
                onTap: () =>
                    Navigator.of(context).pop(UploadSourceOption.files),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.iconAsset,
    required this.label,
    required this.onTap,
  });

  final String iconAsset;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return AppCardContainer(
      borderRadius: 21.dp,
      elevation: CardElevation.medium,
      padding: EdgeInsets.all(14.dp),
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            iconAsset,
            width: 34.dp,
            height: 34.dp,
            colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
          ),
          Gap(4.dp),
          Text(
            label,
            style: AppTypography.medium(context).copyWith(
              fontSize: 14.sp,
              height: 20 / 14,
              letterSpacing: (-0.042).sp,
              color: colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
