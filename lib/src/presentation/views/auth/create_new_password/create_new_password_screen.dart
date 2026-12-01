import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_text_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/views/auth/create_new_password/widgets/reset_password_success_sheet.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

@RoutePage()
class CreateNewPasswordScreen extends StatefulWidget {
  const CreateNewPasswordScreen({super.key});

  @override
  State<CreateNewPasswordScreen> createState() =>
      _CreateNewPasswordScreenState();
}

class _CreateNewPasswordScreenState extends State<CreateNewPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onResetPassword() {
    final l10n = context.l10n;
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (password.isEmpty || confirmPassword.isEmpty) {
      CustomToast.show(
        context,
        message: l10n.validationRequiredField,
        isError: true,
      );
      return;
    }

    if (password != confirmPassword) {
      CustomToast.show(
        context,
        message: l10n.validationPasswordsDoNotMatch,
        isError: true,
      );
      return;
    }

    showResetPasswordSuccessBottomSheet(context);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: colors.canvasBg,
      body: Column(
        children: [
          Gap(6.65.h),
          CustomPageHeader(
            titlePrefix: l10n.forgotPasswordPrefix,
            titleEmphasis: l10n.forgotPasswordEmphasis,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsetsDirectional.fromSTEB(
                24.dp,
                16.dp,
                24.dp,
                24.dp + context.bottomSafeArea,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.createNewPasswordTitle,
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 16.sp,
                      height: 24 / 16,
                      letterSpacing: (-0.048).sp,
                      color: colors.textPrimary,
                    ),
                  ),
                  Gap(2.dp),
                  Text(
                    l10n.createNewPasswordSubtitle,
                    style: AppTypography.regular(context).copyWith(
                      fontSize: 14.sp,
                      height: 21 / 14,
                      color: colors.textSecondary,
                    ),
                  ),
                  Gap(16.dp),
                  CustomTextField(
                    controller: _passwordController,
                    label: l10n.newPasswordLabel,
                    hintText: l10n.enterPasswordHint,
                    isPassword: true,
                    textInputAction: TextInputAction.next,
                  ),
                  Gap(16.dp),
                  CustomTextField(
                    controller: _confirmPasswordController,
                    label: l10n.confirmPasswordLabel,
                    isRequired: true,
                    hintText: l10n.enterPasswordHint,
                    isPassword: true,
                    textInputAction: TextInputAction.done,
                  ),
                  Gap(16.dp),
                  PrimaryButtonWidget(
                    label: l10n.resetPasswordAction,
                    leadingIconAsset: AppImages.icCheck,
                    matchIconDirection: false,
                    onTap: _onResetPassword,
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
