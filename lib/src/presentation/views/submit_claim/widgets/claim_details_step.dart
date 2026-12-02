import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_dropdown_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_text_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/models/submit_claim_form_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Step 1 of Submit a Claim: Claim Details form.
class ClaimDetailsStep extends StatelessWidget {
  const ClaimDetailsStep({
    super.key,
    required this.selectedCountry,
    required this.selectedMember,
    required this.selectedCareType,
    required this.hospitalController,
    required this.doctorController,
    required this.dateOfVisitController,
    required this.amountController,
    required this.onPickDate,
    required this.onNext,
  });

  final ValueNotifier<String?> selectedCountry;
  final ValueNotifier<ClaimMemberOption?> selectedMember;
  final ValueNotifier<String?> selectedCareType;
  final TextEditingController hospitalController;
  final TextEditingController doctorController;
  final TextEditingController dateOfVisitController;
  final TextEditingController amountController;
  final VoidCallback onPickDate;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ValueListenableBuilder<String?>(
          valueListenable: selectedCountry,
          builder: (context, value, _) {
            return CustomDropdownField<String>(
              label: l10n.claimCountryLabel,
              isRequired: true,
              hintText: l10n.claimCountryHint,
              sheetTitle: l10n.claimCountryLabel,
              options: SubmitClaimPresets.countries,
              selectedValue: value,
              labelBuilder: (item) => item,
              onChanged: (item) => selectedCountry.value = item,
            );
          },
        ),
        Gap(16.dp),
        ValueListenableBuilder<ClaimMemberOption?>(
          valueListenable: selectedMember,
          builder: (context, value, _) {
            return CustomDropdownField<ClaimMemberOption>(
              label: l10n.claimTreatmentReceiverLabel,
              isRequired: true,
              hintText: l10n.claimTreatmentReceiverHint,
              sheetTitle: l10n.claimTreatmentReceiverLabel,
              options: SubmitClaimPresets.members,
              selectedValue: value,
              labelBuilder: (item) => item.name,
              onChanged: (item) => selectedMember.value = item,
            );
          },
        ),
        Gap(16.dp),
        ValueListenableBuilder<String?>(
          valueListenable: selectedCareType,
          builder: (context, value, _) {
            return CustomDropdownField<String>(
              label: l10n.claimCareTypeLabel,
              isRequired: true,
              hintText: l10n.claimCareTypeHint,
              sheetTitle: l10n.claimCareTypeLabel,
              options: SubmitClaimPresets.careTypes,
              selectedValue: value,
              labelBuilder: (item) => item,
              onChanged: (item) => selectedCareType.value = item,
            );
          },
        ),
        Gap(16.dp),
        CustomTextField(
          controller: hospitalController,
          label: l10n.claimHospitalLabel,
          isRequired: true,
          hintText: l10n.claimHospitalHint,
          textInputAction: TextInputAction.next,
        ),
        Gap(16.dp),
        CustomTextField(
          controller: doctorController,
          label: l10n.claimDoctorLabel,
          isRequired: true,
          hintText: l10n.claimDoctorHint,
          textInputAction: TextInputAction.next,
        ),
        Gap(16.dp),
        CustomTextField(
          controller: dateOfVisitController,
          label: l10n.claimDateOfVisitLabel,
          isRequired: true,
          hintText: l10n.claimDateOfVisitHint,
          readOnly: true,
          onTap: onPickDate,
          suffixWidget: SvgPicture.asset(
            AppImages.icCalendar,
            width: 24.dp,
            height: 24.dp,
            colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
          ),
        ),
        Gap(16.dp),
        CustomTextField(
          controller: amountController,
          label: l10n.claimAmountPaidLabel,
          isRequired: true,
          hintText: '0.00',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.done,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
          ],
          prefixWidget: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'AED',
                style: AppTypography.medium(context).copyWith(
                  fontSize: 16.sp,
                  height: 24 / 16,
                  letterSpacing: (-0.048).sp,
                  color: colors.textPrimary,
                ),
              ),
              Gap(10.dp),
              Container(width: 1.dp, height: 24.dp, color: colors.border),
            ],
          ),
        ),
        Gap(16.dp),
        PrimaryButtonWidget(
          label: l10n.nextAction,
          leadingIconAsset: AppImages.icArrowRight,
          onTap: onNext,
        ),
      ],
    );
  }
}
