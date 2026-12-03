import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_bottomsheet_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/language_switch_pill.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Opens the profile settings bottom sheet containing language preferences.
Future<void> showProfileSettingsSheet(BuildContext context) {
  final colors = context.brandColors;
  final l10n = context.l10n;
  final localeService = getIt<LocaleService>();

  return showCustomBottomSheet<void>(
    context: context,
    padding: EdgeInsetsDirectional.fromSTEB(24.dp, 0, 24.dp, 24.dp),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.profileSettingsTitle,
          style: AppTypography.semiBold(context).copyWith(
            fontSize: 18.sp,
            height: 24 / 18,
            letterSpacing: (-0.003 * 18).sp,
            color: colors.textPrimary,
          ),
        ),
        Gap(16.dp),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                l10n.languageLabel,
                style: AppTypography.medium(context).copyWith(
                  fontSize: 14.sp,
                  height: 21 / 14,
                  color: colors.textPrimary,
                ),
              ),
            ),
            Gap(12.dp),
            ValueListenableBuilder<Locale>(
              valueListenable: localeService.localeNotifier,
              builder: (context, locale, _) {
                return LanguageSwitchPill(
                  currentLocale: locale,
                  onLocaleSelected: localeService.setLocale,
                );
              },
            ),
          ],
        ),
      ],
    ),
  );
}
