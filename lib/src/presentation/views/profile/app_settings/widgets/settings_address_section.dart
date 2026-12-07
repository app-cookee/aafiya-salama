import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_text_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Editable "My address" section on the App Settings screen.
class SettingsAddressSection extends StatelessWidget {
  const SettingsAddressSection({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.isEditing,
    required this.onToggleEdit,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isEditing;
  final VoidCallback onToggleEdit;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                l10n.myAddressLabel,
                style: AppTypography.medium(context).copyWith(
                  fontSize: 14.sp,
                  height: 20 / 14,
                  letterSpacing: (-0.042).sp,
                  color: colors.textSecondary,
                ),
              ),
            ),
            Gap(12.dp),
            TapScale(
              key: const Key('settings_address_action_button'),
              onTap: onToggleEdit,
              child: Container(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 10.dp,
                  vertical: 4.dp,
                ),
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(999.dp),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      isEditing ? AppImages.icCheck : AppImages.icEdit,
                      width: 20.dp,
                      height: 20.dp,
                      colorFilter: ColorFilter.mode(
                        colors.onPrimary,
                        BlendMode.srcIn,
                      ),
                    ),
                    Gap(6.dp),
                    Text(
                      isEditing ? l10n.saveAction : l10n.editAction,
                      style: AppTypography.medium(context).copyWith(
                        fontSize: 14.sp,
                        height: 20 / 14,
                        letterSpacing: (-0.042).sp,
                        color: colors.onPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Gap(8.dp),
        CustomTextField(
          controller: controller,
          focusNode: focusNode,
          enabled: isEditing,
          readOnly: !isEditing,
          maxLines: 4,
          borderRadius: 24.dp,
          contentPadding: EdgeInsetsDirectional.all(16.dp),
          backgroundColor: colors.cardBg,
          borderColor: isEditing ? colors.primary : colors.border,
          textInputAction: TextInputAction.done,
        ),
      ],
    );
  }
}
