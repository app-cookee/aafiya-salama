import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/models/submit_claim_form_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Reusable documents card with horizontal category pills and file tiles.
class ClaimDocumentsCard extends StatelessWidget {
  const ClaimDocumentsCard({
    super.key,
    required this.uploadedFiles,
    required this.selectedDocTab,
    this.onDownloadTap,
  });

  final List<UploadedClaimFile> uploadedFiles;
  final ValueNotifier<ClaimDocumentCategory> selectedDocTab;
  final ValueChanged<UploadedClaimFile>? onDownloadTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    final docCategories = [
      (
        category: ClaimDocumentCategory.medicalReport,
        label: l10n.docTabMedicalReport,
      ),
      (
        category: ClaimDocumentCategory.prescription,
        label: l10n.docTabPrescription,
      ),
      (category: ClaimDocumentCategory.receipt, label: l10n.docTabReceipt),
      (
        category: ClaimDocumentCategory.labResults,
        label: l10n.docTabLabResults,
      ),
      (category: ClaimDocumentCategory.other, label: l10n.docTabOther),
    ];

    return AppCardContainer(
      width: double.infinity,
      borderRadius: 24.dp,
      elevation: CardElevation.medium,
      child: ValueListenableBuilder<ClaimDocumentCategory>(
        valueListenable: selectedDocTab,
        builder: (context, activeCategory, _) {
          final filteredFiles = uploadedFiles
              .where((f) => f.category == activeCategory)
              .toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  16.dp,
                  16.dp,
                  16.dp,
                  12.dp,
                ),
                child: Text(
                  l10n.reviewDocumentsTitle,
                  style: AppTypography.medium(context).copyWith(
                    fontSize: 16.sp,
                    height: 24 / 16,
                    letterSpacing: (-0.048).sp,
                    color: colors.textPrimary,
                  ),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsetsDirectional.symmetric(horizontal: 16.dp),
                child: Row(
                  children: List.generate(docCategories.length, (index) {
                    final item = docCategories[index];
                    final isSelected = item.category == activeCategory;
                    return Padding(
                      padding: EdgeInsetsDirectional.only(
                        end: index < docCategories.length - 1 ? 7.dp : 0,
                      ),
                      child: TapScale(
                        onTap: () => selectedDocTab.value = item.category,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          constraints: BoxConstraints(minHeight: 36.dp),
                          alignment: Alignment.center,
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: 20.dp,
                            vertical: 10.dp,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected ? colors.primary : colors.cardBg,
                            borderRadius: BorderRadius.circular(999.dp),
                            border: isSelected
                                ? null
                                : Border.all(color: colors.border, width: 1.dp),
                          ),
                          child: Text(
                            item.label,
                            style: AppTypography.semiBold(context).copyWith(
                              fontSize: 12.sp,
                              height: 16 / 12,
                              letterSpacing: (-0.036).sp,
                              color: isSelected
                                  ? colors.onPrimary
                                  : colors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(16.dp),
                child: filteredFiles.isEmpty
                    ? Text(
                        '-',
                        style: AppTypography.regular(context).copyWith(
                          fontSize: 14.sp,
                          height: 22 / 14,
                          color: colors.textMuted,
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (var i = 0; i < filteredFiles.length; i++) ...[
                            _ClaimDocumentTile(
                              file: filteredFiles[i],
                              onDownloadTap: onDownloadTap == null
                                  ? null
                                  : () => onDownloadTap!(filteredFiles[i]),
                            ),
                            if (i < filteredFiles.length - 1) Gap(12.dp),
                          ],
                        ],
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ClaimDocumentTile extends StatelessWidget {
  const _ClaimDocumentTile({required this.file, this.onDownloadTap});

  final UploadedClaimFile file;
  final VoidCallback? onDownloadTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final fileIconAsset = switch (file.extensionLabel.toUpperCase()) {
      'PDF' => AppImages.icPdfFile,
      'JPG' || 'JPEG' => AppImages.icJpgFile,
      _ => AppImages.icPngFile,
    };

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.dp),
      decoration: BoxDecoration(
        color: colors.cardBg,
        borderRadius: BorderRadius.circular(12.dp),
        border: Border.all(color: colors.border, width: 1.dp),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            fileIconAsset,
            width: 40.dp,
            height: 40.dp,
            fit: BoxFit.contain,
          ),
          Gap(12.dp),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                Text(
                  file.formattedSize,
                  style: AppTypography.medium(context).copyWith(
                    fontSize: 14.sp,
                    height: 20 / 14,
                    letterSpacing: (-0.042).sp,
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          if (onDownloadTap != null) ...[
            Gap(8.dp),
            TapScale(
              onTap: onDownloadTap!,
              child: Padding(
                padding: EdgeInsets.all(6.dp),
                child: SvgPicture.asset(
                  AppImages.icDownload,
                  width: 16.dp,
                  height: 16.dp,
                  colorFilter: ColorFilter.mode(
                    colors.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
