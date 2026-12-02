import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/models/submit_claim_form_data.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/widgets/claim_step_actions_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Step 2 of Submit a Claim: Supporting Docs upload slots & file status cards.
class SupportingDocsStep extends StatelessWidget {
  const SupportingDocsStep({
    super.key,
    required this.uploadedFiles,
    required this.onPickCategory,
    required this.onRemoveFile,
    required this.onBack,
    required this.onNext,
  });

  final ValueNotifier<List<UploadedClaimFile>> uploadedFiles;
  final ValueChanged<ClaimDocumentCategory> onPickCategory;
  final ValueChanged<String> onRemoveFile;
  final VoidCallback onBack;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final slots = [
      (
        category: ClaimDocumentCategory.medicalReport,
        label: l10n.uploadMedicalReportLabel,
        action: l10n.uploadMedicalReportAction,
        icon: AppImages.icDocMedicalReport,
        required: true,
      ),
      (
        category: ClaimDocumentCategory.receipt,
        label: l10n.uploadReceiptLabel,
        action: l10n.uploadReceiptAction,
        icon: AppImages.icDocReceipt,
        required: true,
      ),
      (
        category: ClaimDocumentCategory.prescription,
        label: l10n.uploadPrescriptionLabel,
        action: l10n.uploadPrescriptionAction,
        icon: AppImages.icDocPrescription,
        required: false,
      ),
      (
        category: ClaimDocumentCategory.labResults,
        label: l10n.uploadLabResultsLabel,
        action: l10n.uploadLabResultsAction,
        icon: AppImages.icDocLabResults,
        required: false,
      ),
      (
        category: ClaimDocumentCategory.other,
        label: l10n.uploadOtherDocsLabel,
        action: l10n.uploadOtherDocsAction,
        icon: AppImages.icDocOther,
        required: false,
      ),
    ];

    return ValueListenableBuilder<List<UploadedClaimFile>>(
      valueListenable: uploadedFiles,
      builder: (context, files, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < slots.length; i++) ...[
              _DocumentUploadSection(
                label: slots[i].label,
                actionLabel: slots[i].action,
                formatHint: l10n.uploadFormatHint,
                iconAsset: slots[i].icon,
                isRequired: slots[i].required,
                files: files
                    .where((f) => f.category == slots[i].category)
                    .toList(),
                onTapUpload: () => onPickCategory(slots[i].category),
                onRemoveFile: onRemoveFile,
              ),
              if (i < slots.length - 1) Gap(16.dp),
            ],
            Gap(16.dp),
            ClaimStepActionsRow(
              onBack: onBack,
              primaryLabel: l10n.nextAction,
              primaryTrailingIconAsset: AppImages.icArrowRight,
              onPrimaryTap: onNext,
            ),
          ],
        );
      },
    );
  }
}

class _DocumentUploadSection extends StatelessWidget {
  const _DocumentUploadSection({
    required this.label,
    required this.actionLabel,
    required this.formatHint,
    required this.iconAsset,
    required this.isRequired,
    required this.files,
    required this.onTapUpload,
    required this.onRemoveFile,
  });

  final String label;
  final String actionLabel;
  final String formatHint;
  final String iconAsset;
  final bool isRequired;
  final List<UploadedClaimFile> files;
  final VoidCallback onTapUpload;
  final ValueChanged<String> onRemoveFile;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: label,
            style: AppTypography.medium(context).copyWith(
              fontSize: 14.sp,
              height: 20 / 14,
              letterSpacing: (-0.042).sp,
              color: colors.textSecondary,
            ),
            children: [
              if (isRequired)
                TextSpan(
                  text: ' *',
                  style: TextStyle(color: colors.error),
                ),
            ],
          ),
        ),
        Gap(8.dp),
        TapScale(
          onTap: onTapUpload,
          child: CustomPaint(
            painter: _DashedRRectPainter(
              color: colors.border,
              radius: 16.dp,
              strokeWidth: 1.dp,
            ),
            child: Container(
              width: double.infinity,
              padding: EdgeInsetsDirectional.fromSTEB(8.dp, 8.dp, 20.dp, 8.dp),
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
                  Container(
                    width: 56.dp,
                    height: 56.dp,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.subtleSurface,
                      shape: BoxShape.circle,
                    ),
                    child: SvgPicture.asset(
                      iconAsset,
                      width: 28.dp,
                      height: 28.dp,
                      colorFilter: ColorFilter.mode(
                        colors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  Gap(8.dp),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          actionLabel,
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
                          formatHint,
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
        if (files.isNotEmpty) ...[
          Gap(8.dp),
          for (var i = 0; i < files.length; i++) ...[
            _UploadedFileCard(
              file: files[i],
              onRemove: () => onRemoveFile(files[i].id),
            ),
            if (i < files.length - 1) Gap(8.dp),
          ],
        ],
      ],
    );
  }
}

class _UploadedFileCard extends StatelessWidget {
  const _UploadedFileCard({required this.file, required this.onRemove});

  final UploadedClaimFile file;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final isFailed = file.status == ClaimUploadStatus.failed;
    final isUploading = file.status == ClaimUploadStatus.uploading;
    final badgeColor = file.extensionLabel == 'PDF'
        ? colors.error
        : colors.primary;

    return Container(
      width: double.infinity,
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 16.dp,
        vertical: 14.dp,
      ),
      decoration: BoxDecoration(
        color: colors.cardBg,
        borderRadius: BorderRadius.circular(16.dp),
        border: Border.all(
          color: isFailed ? colors.error : colors.border,
          width: isFailed ? 2.dp : 1.dp,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.shadowColor.withValues(alpha: 0.08),
            offset: Offset(0, 2.dp),
            blurRadius: 8.dp,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _FileBadge(label: file.extensionLabel, badgeColor: badgeColor),
          Gap(12.dp),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  file.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.regular(context).copyWith(
                    fontSize: 14.sp,
                    height: 22 / 14,
                    color: colors.textPrimary,
                  ),
                ),
                Gap(2.dp),
                Row(
                  children: [
                    Text(
                      isFailed
                          ? '0 KB / ${file.formattedSize}'
                          : file.formattedSize,
                      style: AppTypography.medium(context).copyWith(
                        fontSize: 13.sp,
                        height: 20 / 13,
                        letterSpacing: (-0.039).sp,
                        color: colors.textSecondary,
                      ),
                    ),
                    Gap(8.dp),
                    Container(width: 1.dp, height: 12.dp, color: colors.border),
                    Gap(8.dp),
                    SvgPicture.asset(
                      isFailed
                          ? AppImages.icXCircle
                          : (isUploading
                                ? AppImages.icUploadCloud
                                : AppImages.icCheckCircle),
                      width: 16.dp,
                      height: 16.dp,
                      colorFilter: ColorFilter.mode(
                        isFailed
                            ? colors.error
                            : (isUploading ? colors.border : colors.primary),
                        BlendMode.srcIn,
                      ),
                    ),
                    Gap(4.dp),
                    Flexible(
                      child: Text(
                        isFailed
                            ? l10n.uploadStatusFailed
                            : (isUploading
                                  ? '${l10n.uploadStatusUploading} ${(file.progress * 100).round()}%'
                                  : l10n.uploadStatusComplete),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.medium(context).copyWith(
                          fontSize: 13.sp,
                          height: 20 / 13,
                          letterSpacing: (-0.039).sp,
                          color: isFailed
                              ? colors.error
                              : (isUploading
                                    ? colors.textSecondary
                                    : colors.textPrimary),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Gap(8.dp),
          TapScale(
            onTap: onRemove,
            child: Padding(
              padding: EdgeInsets.all(4.dp),
              child: SvgPicture.asset(
                AppImages.icTrash,
                width: 16.dp,
                height: 16.dp,
                colorFilter: ColorFilter.mode(colors.border, BlendMode.srcIn),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FileBadge extends StatelessWidget {
  const _FileBadge({required this.label, required this.badgeColor});

  final String label;
  final Color badgeColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return SizedBox(
      width: 28.dp,
      height: 28.dp,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 22.dp,
            height: 26.dp,
            decoration: BoxDecoration(
              color: colors.cardBg,
              borderRadius: BorderRadius.circular(3.dp),
              border: Border.all(color: colors.cardBorder, width: 1.dp),
            ),
          ),
          Positioned(
            bottom: 4.dp,
            left: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 3.dp, vertical: 1.dp),
              decoration: BoxDecoration(
                color: badgeColor,
                borderRadius: BorderRadius.circular(2.dp),
              ),
              child: Text(
                label,
                style: AppTypography.bold(context).copyWith(
                  fontSize: 7.sp,
                  height: 8 / 7,
                  color: colors.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedRRectPainter extends CustomPainter {
  const _DashedRRectPainter({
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
      Offset.zero & size,
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);
    const dashWidth = 6.0;
    const dashSpace = 4.0;

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = distance + dashWidth;
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance = next + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRRectPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.radius != radius ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
