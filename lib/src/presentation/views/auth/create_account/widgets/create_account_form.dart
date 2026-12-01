import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_checkbox_tile.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_dropdown_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_segmented_tabs.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_text_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/auth/create_account/create_account_screen.dart';
import 'package:aafiya_salama/src/presentation/views/auth/create_account/widgets/captcha_verification_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Registration form fields, document selector, captcha, terms agreement,
/// and Register CTA.
class CreateAccountForm extends StatelessWidget {
  const CreateAccountForm({
    super.key,
    required this.selectedCountry,
    required this.selectedDocType,
    required this.acceptedTerms,
    required this.captchaChecked,
    required this.docNumberController,
    required this.emailController,
    required this.mobileController,
    required this.dobController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.countryLabelBuilder,
    required this.onPickDateOfBirth,
    required this.onRegister,
    required this.onSignIn,
  });

  final ValueNotifier<RegistrationCountry> selectedCountry;
  final ValueNotifier<DocumentType> selectedDocType;
  final ValueNotifier<bool> acceptedTerms;
  final ValueNotifier<bool> captchaChecked;
  final TextEditingController docNumberController;
  final TextEditingController emailController;
  final TextEditingController mobileController;
  final TextEditingController dobController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final String Function(BuildContext context, RegistrationCountry country)
  countryLabelBuilder;
  final VoidCallback onPickDateOfBirth;
  final VoidCallback onRegister;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ValueListenableBuilder<RegistrationCountry>(
          valueListenable: selectedCountry,
          builder: (context, country, _) {
            return CustomDropdownField<RegistrationCountry>(
              label: l10n.countryLabel,
              isRequired: true,
              sheetTitle: l10n.countryLabel,
              options: RegistrationCountry.values,
              selectedValue: country,
              labelBuilder: (c) => countryLabelBuilder(context, c),
              onChanged: (c) => selectedCountry.value = c,
            );
          },
        ),
        Gap(16.dp),
        ValueListenableBuilder<DocumentType>(
          valueListenable: selectedDocType,
          builder: (context, docType, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: l10n.selectDocumentTypeLabel,
                        style: AppTypography.medium(context).copyWith(
                          fontSize: 14.sp,
                          height: 20 / 14,
                          letterSpacing: (-0.042).sp,
                          color: colors.textSecondary,
                        ),
                      ),
                      TextSpan(
                        text: ' *',
                        style: AppTypography.medium(context).copyWith(
                          fontSize: 14.sp,
                          height: 20 / 14,
                          color: colors.error,
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(8.dp),
                CustomSegmentedTabs<DocumentType>(
                  selectedValue: docType,
                  onChanged: (next) {
                    if (selectedDocType.value != next) {
                      selectedDocType.value = next;
                      docNumberController.clear();
                    }
                  },
                  options: [
                    SegmentTabOption(
                      value: DocumentType.memberId,
                      label: l10n.memberId,
                    ),
                    SegmentTabOption(
                      value: DocumentType.emiratesId,
                      label: l10n.emiratesId,
                    ),
                  ],
                ),
                Gap(8.dp),
                CustomTextField(
                  controller: docNumberController,
                  hintText: docType == DocumentType.memberId
                      ? l10n.enterYourMemberIdHint
                      : l10n.emiratesIdHint,
                  textInputAction: TextInputAction.next,
                ),
              ],
            );
          },
        ),
        Gap(16.dp),
        CustomTextField(
          controller: emailController,
          label: l10n.emailAddressFieldLabel,
          isRequired: true,
          hintText: l10n.enterYourEmailHint,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
        ),
        Gap(16.dp),
        CustomTextField(
          controller: mobileController,
          label: l10n.mobileNumberLabel,
          isRequired: true,
          hintText: l10n.mobileNumberHint,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          prefixWidget: ClipOval(
            child: Image.asset(
              AppImages.flagUae,
              width: 24.dp,
              height: 24.dp,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Gap(16.dp),
        CustomTextField(
          controller: dobController,
          label: l10n.dateOfBirthLabel,
          isRequired: true,
          hintText: l10n.dateOfBirthHint,
          readOnly: true,
          onTap: onPickDateOfBirth,
          suffixWidget: SvgPicture.asset(
            AppImages.icCalendar,
            width: 24.dp,
            height: 24.dp,
            colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
          ),
        ),
        Gap(16.dp),
        CustomTextField(
          controller: passwordController,
          label: l10n.passwordLabel,
          isRequired: true,
          hintText: l10n.enterPasswordHint,
          isPassword: true,
          textInputAction: TextInputAction.next,
        ),
        Gap(16.dp),
        CustomTextField(
          controller: confirmPasswordController,
          label: l10n.confirmPasswordLabel,
          isRequired: true,
          hintText: l10n.enterPasswordHint,
          isPassword: true,
          textInputAction: TextInputAction.done,
        ),
        Gap(16.dp),
        CaptchaVerificationCard(captchaChecked: captchaChecked),
        Gap(16.dp),
        ValueListenableBuilder<bool>(
          valueListenable: acceptedTerms,
          builder: (context, accepted, _) {
            return CustomCheckboxTile(
              value: accepted,
              onChanged: (val) => acceptedTerms.value = val,
              labelWidget: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: l10n.iAgreeToThe,
                      style: AppTypography.regular(context).copyWith(
                        fontSize: 16.sp,
                        height: 24 / 16,
                        letterSpacing: (-0.048).sp,
                        color: colors.textSecondary,
                      ),
                    ),
                    TextSpan(
                      text: l10n.termsAndConditions,
                      style: AppTypography.semiBold(context).copyWith(
                        fontSize: 16.sp,
                        height: 24 / 16,
                        letterSpacing: (-0.048).sp,
                        color: colors.textPrimary,
                        decoration: TextDecoration.underline,
                        decorationColor: colors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        Gap(16.dp),
        PrimaryButtonWidget(
          label: l10n.registerAction,
          leadingIconAsset: AppImages.icArrowRight,
          onTap: onRegister,
        ),
        Gap(16.dp),
        Center(
          child: Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                l10n.alreadyHaveAccount,
                style: AppTypography.semiBold(context).copyWith(
                  fontSize: 14.sp,
                  height: 20 / 14,
                  color: colors.textSecondary,
                ),
              ),
              TapScale(
                onTap: onSignIn,
                child: Text(
                  l10n.signInAction,
                  style: AppTypography.semiBold(context).copyWith(
                    fontSize: 14.sp,
                    height: 20 / 14,
                    color: colors.textPrimary,
                    decoration: TextDecoration.underline,
                    decorationColor: colors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
