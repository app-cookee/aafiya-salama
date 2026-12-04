import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_dropdown_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_text_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/success_bottom_sheet.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/profile/my_eprescriptions/models/eprescription_models.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/models/submit_claim_form_data.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/widgets/upload_option_bottom_sheet.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Form screen to submit a new ePrescription medicine request.
@RoutePage()
class NewEPrescriptionScreen extends StatefulWidget {
  const NewEPrescriptionScreen({super.key});

  @override
  State<NewEPrescriptionScreen> createState() => _NewEPrescriptionScreenState();
}

class _NewEPrescriptionScreenState extends State<NewEPrescriptionScreen> {
  final ValueNotifier<String?> _selectedMember = ValueNotifier<String?>(
    SubmitClaimPresets.members.first.name,
  );
  final ValueNotifier<String?> _prescriptionFile = ValueNotifier<String?>(null);
  final ValueNotifier<String?> _idOrInsuranceFile = ValueNotifier<String?>(
    null,
  );
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _selectedMember.dispose();
    _prescriptionFile.dispose();
    _idOrInsuranceFile.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickFile(
    ValueNotifier<String?> target,
    String defaultName,
  ) async {
    final option = await UploadOptionBottomSheet.show(context);
    if (option == null || !mounted) return;
    target.value = option == UploadSourceOption.camera
        ? '${defaultName}_scan.jpg'
        : '${defaultName}_document.pdf';
  }

  Future<void> _onSubmit() async {
    final l10n = context.l10n;
    final member = _selectedMember.value?.trim() ?? '';
    final address = _addressController.text.trim();

    if (member.isEmpty || address.isEmpty) {
      CustomToast.show(
        context,
        message: l10n.validationRequiredField,
        isError: true,
      );
      return;
    }

    if (_prescriptionFile.value == null || _idOrInsuranceFile.value == null) {
      CustomToast.show(
        context,
        message: l10n.validationUploadPrescriptionDocs,
        isError: true,
      );
      return;
    }

    FocusManager.instance.primaryFocus?.unfocus();
    if (MediaQuery.viewInsetsOf(context).bottom > 0) {
      await Future<void>.delayed(const Duration(milliseconds: 150));
      if (!mounted) return;
    }

    final newRequest = EPrescriptionItem(
      id: 'rx_${DateTime.now().millisecondsSinceEpoch}',
      requestNumber: 'Request RX-00001',
      memberName: member,
      status: EPrescriptionStatus.inReview,
      drugs: EPrescriptionPresets.sampleDrugs,
    );

    await showSuccessBottomSheet(
      context: context,
      titlePrefix: l10n.requestSubmittedTitlePrefix,
      titleEmphasis: l10n.requestSubmittedTitleEmphasis,
      subtitle: l10n.requestSubmittedSubtitle,
      buttonLabel: l10n.doneAction,
      buttonLeadingIconAsset: AppImages.icCheck,
      matchButtonIconDirection: false,
      onButtonTap: () => Navigator.of(context).pop(),
    );

    if (mounted) {
      context.router.pop(newRequest);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final memberOptions = SubmitClaimPresets.members
        .map((m) => m.name)
        .toList();

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Gap(6.h),
          CustomPageHeader(
            titlePrefix: l10n.newEPrescriptionTitlePrefix,
            titleEmphasis: l10n.newEPrescriptionTitleEmphasis,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsetsDirectional.fromSTEB(
                24.dp,
                12.dp,
                24.dp,
                12.dp + context.bottomSafeArea,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ValueListenableBuilder<String?>(
                    valueListenable: _selectedMember,
                    builder: (context, value, _) {
                      return CustomDropdownField<String>(
                        label: l10n.prescriptionMemberLabel,
                        isRequired: true,
                        hintText: l10n.prescriptionMemberHint,
                        sheetTitle: l10n.prescriptionMemberLabel,
                        options: memberOptions,
                        selectedValue: value,
                        labelBuilder: (item) => item,
                        onChanged: (item) => _selectedMember.value = item,
                      );
                    },
                  ),
                  Gap(18.dp),
                  ValueListenableBuilder<String?>(
                    valueListenable: _prescriptionFile,
                    builder: (context, fileName, _) {
                      return _PrescriptionUploadCard(
                        label: l10n.uploadPrescriptionLabel,
                        title: fileName ?? l10n.attachPrescriptionTitle,
                        subtitle: l10n.uploadFormatHint,
                        iconAsset: AppImages.icDocPrescription,
                        hasFile: fileName != null,
                        onTap: () =>
                            _pickFile(_prescriptionFile, 'prescription'),
                        onRemove: () => _prescriptionFile.value = null,
                      );
                    },
                  ),
                  Gap(18.dp),
                  ValueListenableBuilder<String?>(
                    valueListenable: _idOrInsuranceFile,
                    builder: (context, fileName, _) {
                      return _PrescriptionUploadCard(
                        label: l10n.uploadIdOrInsuranceLabel,
                        title: fileName ?? l10n.idOrInsuranceTitle,
                        subtitle: l10n.idOrInsuranceSubtitle,
                        iconAsset: AppImages.icDocOther,
                        hasFile: fileName != null,
                        onTap: () =>
                            _pickFile(_idOrInsuranceFile, 'emirates_id'),
                        onRemove: () => _idOrInsuranceFile.value = null,
                      );
                    },
                  ),
                  Gap(18.dp),
                  CustomTextField(
                    controller: _addressController,
                    label: l10n.deliveryAddressLabel,
                    isRequired: true,
                    hintText: l10n.deliveryAddressHint,
                    maxLines: 4,
                    borderRadius: 17.dp,
                    contentPadding: EdgeInsetsDirectional.all(16.dp),
                    textInputAction: TextInputAction.next,
                  ),
                  Gap(18.dp),
                  CustomTextField(
                    controller: _notesController,
                    label: l10n.notesLabel,
                    hintText: l10n.notesHint,
                    maxLines: 4,
                    borderRadius: 17.dp,
                    contentPadding: EdgeInsetsDirectional.all(16.dp),
                    textInputAction: TextInputAction.done,
                  ),
                  Gap(24.dp),
                  PrimaryButtonWidget(
                    label: l10n.submitRequestAction,
                    leadingIconAsset: AppImages.icCheck,
                    matchIconDirection: false,
                    onTap: _onSubmit,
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

class _PrescriptionUploadCard extends StatelessWidget {
  const _PrescriptionUploadCard({
    required this.label,
    required this.title,
    required this.subtitle,
    required this.iconAsset,
    required this.hasFile,
    required this.onTap,
    required this.onRemove,
  });

  final String label;
  final String title;
  final String subtitle;
  final String iconAsset;
  final bool hasFile;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: label,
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
        TapScale(
          onTap: onTap,
          child: CustomPaint(
            foregroundPainter: _DashedBorderPainter(
              color: colors.border,
              radius: 16.dp,
              strokeWidth: 1.dp,
            ),
            child: Container(
              width: double.infinity,
              padding: EdgeInsetsDirectional.fromSTEB(9.dp, 9.dp, 21.dp, 9.dp),
              decoration: BoxDecoration(
                color: colors.subtleSurface,
                borderRadius: BorderRadius.circular(16.dp),
                boxShadow: [
                  BoxShadow(
                    color: colors.shadowColor.withValues(alpha: 0.08),
                    offset: Offset(0, 2.dp),
                    blurRadius: 8.dp,
                  ),
                ],
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 56.dp,
                    height: 56.dp,
                    child: Image.asset(
                      iconAsset,
                      width: 56.dp,
                      height: 56.dp,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Gap(8.dp),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.medium(context).copyWith(
                            fontSize: 14.sp,
                            height: 20 / 14,
                            letterSpacing: (-0.042).sp,
                            color: colors.textPrimary,
                          ),
                        ),
                        Gap(2.dp),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.medium(context).copyWith(
                            fontSize: 12.sp,
                            height: 18 / 12,
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(8.dp),
                  if (hasFile)
                    TapScale(
                      onTap: onRemove,
                      child: SvgPicture.asset(
                        AppImages.icTrash,
                        width: 20.dp,
                        height: 20.dp,
                        colorFilter: ColorFilter.mode(
                          colors.error,
                          BlendMode.srcIn,
                        ),
                      ),
                    )
                  else
                    SvgPicture.asset(
                      AppImages.icUpload,
                      width: 20.dp,
                      height: 20.dp,
                      colorFilter: ColorFilter.mode(
                        colors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter({
    required this.color,
    required this.radius,
    required this.strokeWidth,
  });

  final Color color;
  final double radius;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      (Offset.zero & size).deflate(strokeWidth / 2),
      Radius.circular(radius - strokeWidth / 2),
    );
    final path = Path()..addRRect(rrect);
    const dashWidth = 5.0;
    const dashSpace = 4.0;

    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final next = (distance + dashWidth).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance = next + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return color != oldDelegate.color ||
        radius != oldDelegate.radius ||
        strokeWidth != oldDelegate.strokeWidth;
  }
}
