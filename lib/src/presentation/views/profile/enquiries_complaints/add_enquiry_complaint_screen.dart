import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_text_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/document_upload_card.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/success_bottom_sheet.dart';
import 'package:aafiya_salama/src/presentation/views/profile/enquiries_complaints/models/enquiry_complaint_item.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/widgets/upload_option_bottom_sheet.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Form screen to submit a new enquiry or complaint with optional supporting docs.
@RoutePage()
class AddEnquiryComplaintScreen extends StatefulWidget {
  const AddEnquiryComplaintScreen({super.key});

  @override
  State<AddEnquiryComplaintScreen> createState() =>
      _AddEnquiryComplaintScreenState();
}

class _AddEnquiryComplaintScreenState extends State<AddEnquiryComplaintScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final ValueNotifier<String?> _supportingDoc = ValueNotifier<String?>(null);

  @override
  void dispose() {
    _subjectController.dispose();
    _messageController.dispose();
    _supportingDoc.dispose();
    super.dispose();
  }

  Future<void> _pickSupportingDoc() async {
    final option = await UploadOptionBottomSheet.show(context);
    if (option == null || !mounted) return;
    _supportingDoc.value = option == UploadSourceOption.camera
        ? 'Supporting_Photo.jpg'
        : 'Supporting_Document.pdf';
  }

  Future<void> _onSubmit() async {
    final form = _formKey.currentState;
    if (form == null || !form.validate()) return;

    FocusManager.instance.primaryFocus?.unfocus();
    if (MediaQuery.viewInsetsOf(context).bottom > 0) {
      await Future<void>.delayed(const Duration(milliseconds: 150));
      if (!mounted) return;
    }

    final l10n = context.l10n;
    final subject = _subjectController.text.trim();
    final message = _messageController.text.trim();
    final docsCount = _supportingDoc.value != null ? 1 : 0;

    await showSuccessBottomSheet(
      context: context,
      titlePrefix: l10n.enquirySubmittedTitlePrefix,
      titleEmphasis: l10n.enquirySubmittedTitleEmphasis,
      subtitle: l10n.enquirySubmittedSubtitle,
      buttonLabel: l10n.doneAction,
      buttonLeadingIconAsset: AppImages.icCheck,
      matchButtonIconDirection: false,
      onButtonTap: () => Navigator.of(context).pop(),
    );

    if (mounted) {
      context.router.maybePop(
        EnquiryComplaintItem(
          id: 'enq-${DateTime.now().millisecondsSinceEpoch}',
          title: subject,
          description: message,
          docsCount: docsCount,
          dateLabel: '12 Oct 2026',
          status: EnquiryComplaintStatus.inReview,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Gap(6.h),
            CustomPageHeader(
              titlePrefix: l10n.addEnquiryComplaintTitlePrefix,
              titleEmphasis: l10n.addEnquiryComplaintTitleEmphasis,
              padding: EdgeInsetsDirectional.fromSTEB(24.dp, 0, 24.dp, 12.dp),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsetsDirectional.fromSTEB(
                  24.dp,
                  4.dp,
                  24.dp,
                  24.dp,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomTextField(
                      controller: _subjectController,
                      label: l10n.enquirySubjectLabel,
                      hintText: l10n.enquirySubjectHint,
                      isRequired: true,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return l10n.validationRequiredField;
                        }
                        return null;
                      },
                    ),
                    Gap(18.dp),
                    CustomTextField(
                      controller: _messageController,
                      label: l10n.enquiryMessageLabel,
                      hintText: l10n.enquiryMessageHint,
                      isRequired: true,
                      maxLines: 5,
                      borderRadius: 17.dp,
                      contentPadding: EdgeInsetsDirectional.all(16.dp),
                      textInputAction: TextInputAction.done,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return l10n.validationRequiredField;
                        }
                        return null;
                      },
                    ),
                    Gap(18.dp),
                    ValueListenableBuilder<String?>(
                      valueListenable: _supportingDoc,
                      builder: (context, docName, _) => DocumentUploadCard(
                        label: l10n.supportingDocumentsLabel,
                        title: docName ?? l10n.attachSupportingDocsTitle,
                        subtitle: l10n.supportingDocsSubtitle,
                        iconAsset: AppImages.icDocOther,
                        hasFile: docName != null,
                        onTap: _pickSupportingDoc,
                        onRemove: () => _supportingDoc.value = null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                24.dp,
                12.dp,
                24.dp,
                12.dp + context.bottomSafeArea,
              ),
              child: PrimaryButtonWidget(
                label: l10n.submitEnquiryComplaintAction,
                leadingIconAsset: AppImages.icCheck,
                matchIconDirection: false,
                onTap: _onSubmit,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
