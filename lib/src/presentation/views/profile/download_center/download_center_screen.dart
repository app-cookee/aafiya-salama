import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/views/profile/download_center/models/download_document_item.dart';
import 'package:aafiya_salama/src/presentation/views/profile/download_center/widgets/download_document_card.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Download Center screen accessible from Profile -> Download Center.
@RoutePage()
class DownloadCenterScreen extends StatelessWidget {
  const DownloadCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    const documents = DownloadCenterPresets.documents;

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Gap(6.h),
          CustomPageHeader(
            titlePrefix: l10n.downloadCenterTitlePrefix,
            titleEmphasis: l10n.downloadCenterTitleEmphasis,
          ),
          Gap(12.dp),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsetsDirectional.fromSTEB(
                24.dp,
                4.dp,
                24.dp,
                12.dp + context.bottomSafeArea,
              ),
              itemCount: documents.length,
              separatorBuilder: (_, _) => Gap(12.dp),
              itemBuilder: (context, index) {
                final doc = documents[index];
                return DownloadDocumentCard(
                  document: doc,
                  onDownload: () => CustomToast.show(
                    context,
                    title: l10n.toastDownloadingTitle,
                    message: l10n.downloadingFileMessage(doc.title),
                    type: ToastType.info,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
