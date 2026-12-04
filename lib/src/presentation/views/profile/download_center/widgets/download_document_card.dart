import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/views/profile/download_center/models/download_document_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Card displaying a downloadable document with file metadata and download icon.
class DownloadDocumentCard extends StatelessWidget {
  const DownloadDocumentCard({
    super.key,
    required this.document,
    required this.onDownload,
  });

  final DownloadDocumentItem document;
  final VoidCallback onDownload;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return AppCardContainer(
      width: double.infinity,
      padding: EdgeInsets.all(16.dp),
      borderRadius: 24.dp,
      elevation: CardElevation.medium,
      onTap: onDownload,
      child: Row(
        children: [
          Container(
            width: 44.dp,
            height: 44.dp,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.paleTeal,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              AppImages.icFile,
              width: 20.dp,
              height: 20.dp,
              colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
            ),
          ),
          Gap(8.dp),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  document.title,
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
                  '${document.fileType}  · ${document.fileSize}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.regular(context).copyWith(
                    fontSize: 13.sp,
                    height: 20 / 13,
                    letterSpacing: (-0.039).sp,
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Gap(8.dp),
          Container(
            width: 36.dp,
            height: 36.dp,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.subtleSurface,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              AppImages.icDownload,
              width: 16.dp,
              height: 16.dp,
              colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
            ),
          ),
        ],
      ),
    );
  }
}
