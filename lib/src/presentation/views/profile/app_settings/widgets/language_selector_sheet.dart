import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_bottomsheet_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

Future<void> showLanguageSelectorSheet(BuildContext context) {
  final localeService = getIt<LocaleService>();
  return showCustomBottomSheet<void>(
    context: context,
    padding: EdgeInsetsDirectional.fromSTEB(24.dp, 0, 24.dp, 24.dp),
    child: _LanguageSelectorBody(
      initialLocale: localeService.localeNotifier.value,
    ),
  );
}

class _LanguageSelectorBody extends StatefulWidget {
  const _LanguageSelectorBody({required this.initialLocale});

  final Locale initialLocale;

  @override
  State<_LanguageSelectorBody> createState() => _LanguageSelectorBodyState();
}

class _LanguageSelectorBodyState extends State<_LanguageSelectorBody> {
  late final ValueNotifier<String> _selectedCode;
  final ValueNotifier<bool> _isApplying = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _selectedCode = ValueNotifier<String>(widget.initialLocale.languageCode);
  }

  @override
  void dispose() {
    _selectedCode.dispose();
    _isApplying.dispose();
    super.dispose();
  }

  Future<void> _applyLanguage() async {
    if (_isApplying.value) return;
    _isApplying.value = true;
    await getIt<LocaleService>().setLocale(Locale(_selectedCode.value));
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: l10n.selectPreferredLanguagePrefix,
                style: AppTypography.light(context).copyWith(
                  fontSize: 18.sp,
                  height: 26 / 18,
                  letterSpacing: (-0.054).sp,
                  color: colors.textPrimary,
                ),
              ),
              TextSpan(
                text: l10n.selectPreferredLanguageEmphasis,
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
        ListenableBuilder(
          listenable: Listenable.merge([_selectedCode, _isApplying]),
          builder: (context, _) {
            final selectedCode = _selectedCode.value;
            final isApplying = _isApplying.value;
            return Column(
              children: [
                _LanguageRadioOption(
                  label: l10n.englishLanguageName,
                  isSelected: selectedCode == 'en',
                  onTap: isApplying ? null : () => _selectedCode.value = 'en',
                ),
                Gap(10.dp),
                _LanguageRadioOption(
                  label: l10n.arabicLanguageName,
                  isSelected: selectedCode == 'ar',
                  onTap: isApplying ? null : () => _selectedCode.value = 'ar',
                ),
              ],
            );
          },
        ),
        Gap(16.dp),
        ValueListenableBuilder<bool>(
          valueListenable: _isApplying,
          builder: (context, isApplying, _) {
            return PrimaryButtonWidget(
              label: l10n.changeLanguageAction,
              leadingIconAsset: AppImages.icCheck,
              matchIconDirection: false,
              isLoading: isApplying,
              onTap: _applyLanguage,
            );
          },
        ),
      ],
    );
  }
}

class _LanguageRadioOption extends StatelessWidget {
  const _LanguageRadioOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return TapScale(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        width: double.infinity,
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: 16.dp,
          vertical: 16.dp,
        ),
        decoration: BoxDecoration(
          color: colors.cardBg,
          borderRadius: BorderRadius.circular(18.dp),
          border: Border.all(
            color: isSelected ? colors.primary : colors.cardBorder,
            width: 1.dp,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20.dp,
              height: 20.dp,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? colors.primary : colors.cardBg,
                border: Border.all(
                  color: isSelected ? colors.primary : colors.border,
                  width: 1.5.dp,
                ),
              ),
              child: isSelected
                  ? Container(
                      width: 6.dp,
                      height: 6.dp,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colors.onPrimary,
                      ),
                    )
                  : null,
            ),
            Gap(10.dp),
            Expanded(
              child: Text(
                label,
                style: AppTypography.medium(context).copyWith(
                  fontSize: 15.sp,
                  height: 22 / 15,
                  color: colors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
