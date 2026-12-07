enum EnquiryComplaintStatus { inReview, resolved }

class EnquiryComplaintItem {
  const EnquiryComplaintItem({
    required this.id,
    required this.title,
    required this.description,
    required this.docsCount,
    required this.dateLabel,
    required this.status,
  });

  final String id;
  final String title;
  final String description;
  final int docsCount;
  final String dateLabel;
  final EnquiryComplaintStatus status;
}
