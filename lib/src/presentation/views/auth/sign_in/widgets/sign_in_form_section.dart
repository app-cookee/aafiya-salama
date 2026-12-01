import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_segmented_tabs.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_text_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/auth/sign_in/sign_in_screen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Main SignIn form body: welcome title, 3-method segmented switch, identifier
/// & password inputs, forgot password link, Continue CTA, and bottom links.
class SignInFormSection extends StatelessWidget {
  const SignInFormSection({
    super.key,
    required this.selectedMethod,
    required this.identifierController,
    required this.passwordController,
    required this.onMethodChanged,
    required this.onContinue,
    required this.onForgotPassword,
    required this.onRegisterNow,
    required this.onGetHelp,
  });

  final ValueNotifier<SignInMethod> selectedMethod;
  final TextEditingController identifierController;
  final TextEditingController passwordController;
  final ValueChanged<SignInMethod> onMethodChanged;
  final VoidCallback onContinue;
  final VoidCallback onForgotPassword;
  final VoidCallback onRegisterNow;
  final VoidCallback onGetHelp;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(24.dp, 24.dp, 24.dp, 24.dp),
      child: ValueListenableBuilder<SignInMethod>(
        valueListenable: selectedMethod,
        builder: (context, method, _) {
          final (prompt, hint, iconAsset, keyboardType) = switch (method) {
            SignInMethod.memberId => (
              l10n.enterMemberIdPrompt,
              l10n.memberIdHint,
              AppImages.icCreditCard,
              TextInputType.text,
            ),
            SignInMethod.emiratesId => (
              l10n.enterEmiratesIdPrompt,
              l10n.emiratesIdHint,
              AppImages.icEmiratesId,
              TextInputType.text,
            ),
            SignInMethod.emailAddress => (
              l10n.enterEmailPrompt,
              l10n.emailHint,
              AppImages.icMail,
              TextInputType.emailAddress,
            ),
          };

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: l10n.helloPrefix,
                      style: AppTypography.light(context).copyWith(
                        fontSize: 24.sp,
                        height: 32 / 24,
                        letterSpacing: (-0.072).sp,
                        color: colors.textPrimary,
                      ),
                    ),
                    TextSpan(
                      text: l10n.welcomeEmphasis,
                      style: AppTypography.semiBold(context).copyWith(
                        fontSize: 24.sp,
                        height: 32 / 24,
                        letterSpacing: (-0.072).sp,
                        color: colors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(16.dp),
              CustomSegmentedTabs<SignInMethod>(
                selectedValue: method,
                onChanged: onMethodChanged,
                options: [
                  SegmentTabOption(
                    value: SignInMethod.memberId,
                    label: l10n.memberId,
                  ),
                  SegmentTabOption(
                    value: SignInMethod.emiratesId,
                    label: l10n.emiratesId,
                  ),
                  SegmentTabOption(
                    value: SignInMethod.emailAddress,
                    label: l10n.emailAddress,
                  ),
                ],
              ),
              Gap(16.dp),
              Text(
                prompt,
                style: AppTypography.medium(context).copyWith(
                  fontSize: 14.sp,
                  height: 20 / 14,
                  color: colors.textSecondary,
                ),
              ),
              Gap(16.dp),
              CustomTextField(
                controller: identifierController,
                hintText: hint,
                prefixIconAsset: iconAsset,
                keyboardType: keyboardType,
                textInputAction: TextInputAction.next,
              ),
              Gap(16.dp),
              CustomTextField(
                controller: passwordController,
                hintText: l10n.enterPasswordHint,
                isPassword: true,
                textInputAction: TextInputAction.done,
              ),
              Gap(6.dp),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TapScale(
                  onTap: onForgotPassword,
                  child: Text(
                    l10n.forgetPassword,
                    style: AppTypography.regular(context).copyWith(
                      fontSize: 12.sp,
                      height: 20 / 12,
                      color: colors.textSecondary,
                      decoration: TextDecoration.underline,
                      decorationColor: colors.textSecondary,
                    ),
                  ),
                ),
              ),
              Gap(16.dp),
              PrimaryButtonWidget(
                label: l10n.continueAction,
                leadingIconAsset: AppImages.icArrowRight,
                onTap: onContinue,
              ),
              Gap(18.dp),
              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      l10n.newMemberQuestion,
                      style: AppTypography.semiBold(context).copyWith(
                        fontSize: 14.sp,
                        height: 20 / 14,
                        color: colors.textSecondary,
                      ),
                    ),
                    TapScale(
                      onTap: onRegisterNow,
                      child: Text(
                        l10n.registerNow,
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
              Gap(16.dp),
              Center(
                child: TapScale(
                  onTap: onGetHelp,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 4.dp,
                      horizontal: 8.dp,
                    ),
                    child: Text(
                      l10n.getHelpWithoutSigningIn,
                      textAlign: TextAlign.center,
                      style: AppTypography.regular(context).copyWith(
                        fontSize: 12.sp,
                        height: 20 / 12,
                        color: colors.textSecondary,
                        decoration: TextDecoration.underline,
                        decorationColor: colors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
