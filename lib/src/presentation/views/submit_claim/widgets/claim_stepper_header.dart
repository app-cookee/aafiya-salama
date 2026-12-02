import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// 4-step horizontal stepper using [EasyStepper] matched to Figma
/// (`Claim Details`, `Supporting Docs`, `Bank Details`, `Review & Submit`).
class ClaimStepperHeader extends StatelessWidget {
  const ClaimStepperHeader({super.key, required this.currentStep});

  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final steps = [
      l10n.claimStepDetails,
      l10n.claimStepSupportingDocs,
      l10n.claimStepBankDetails,
      l10n.claimStepReviewSubmit,
    ];

    return EasyStepper(
      activeStep: currentStep,
      direction: Axis.horizontal,
      enableStepTapping: false,
      steppingEnabled: false,
      showLoadingAnimation: false,
      showScrollbar: false,
      fitWidth: false,
      titlesAreLargerThanSteps: true,
      maxTitleLines: 1,
      alignment: AlignmentDirectional.centerStart,
      padding: EdgeInsetsDirectional.symmetric(horizontal: 8.dp),
      internalPadding: 32.dp,
      stepRadius: 12.dp,
      stepShape: StepShape.circle,
      defaultStepBorderType: BorderType.normal,
      borderThickness: 1.dp,
      showStepBorder: true,
      stepAnimationDuration: const Duration(milliseconds: 220),
      stepAnimationCurve: Curves.easeOutCubic,
      unreachedStepBackgroundColor: colors.cardBg,
      unreachedStepBorderColor: colors.border,
      activeStepBackgroundColor: colors.accent,
      activeStepBorderColor: colors.accent,
      finishedStepBackgroundColor: colors.tealAccent,
      finishedStepBorderColor: colors.tealAccent,
      lineStyle: LineStyle(
        lineType: LineType.normal,
        lineLength: 66.dp,
        lineThickness: 1.dp,
        defaultLineColor: colors.disabledSurface,
        unreachedLineColor: colors.disabledSurface,
        activeLineColor: colors.disabledSurface,
        finishedLineColor: colors.tealAccent,
      ),
      steps: List.generate(steps.length, (index) {
        final isCompleted = index < currentStep;
        final isActive = index == currentStep;
        final labelColor = isCompleted
            ? colors.tealAccent
            : (isActive ? colors.textPrimary : colors.textMuted);

        return EasyStep(
          customStep: Center(
            child: isCompleted
                ? SvgPicture.asset(
                    AppImages.icCheck,
                    width: 12.dp,
                    height: 12.dp,
                    colorFilter: ColorFilter.mode(
                      colors.primary,
                      BlendMode.srcIn,
                    ),
                  )
                : Text(
                    '${index + 1}',
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 12.sp,
                      height: 18 / 12,
                      color: isActive ? colors.textPrimary : colors.textMuted,
                    ),
                  ),
          ),
          customTitle: Text(
            steps[index],
            textAlign: TextAlign.center,
            maxLines: 1,
            style: AppTypography.semiBold(context)
                .copyWith(fontSize: 12.sp, height: 17 / 12, color: labelColor),
          ),
        );
      }),
    );
  }
}
