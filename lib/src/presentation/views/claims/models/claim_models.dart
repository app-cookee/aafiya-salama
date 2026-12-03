import 'package:aafiya_salama/src/presentation/views/submit_claim/models/submit_claim_form_data.dart';
import 'package:flutter/foundation.dart';

/// Top-level tab in the Claims screen.
enum ClaimCategoryTab { reimbursement, preApprovals }

/// Processing status of a claim or pre-approval.
enum ClaimStatus { inReview, approved, declined }

/// Filter chip selection on the Claims screen.
enum ClaimFilter { all, inReview, approved, declined }

/// Category icon variant shown in the Claims list card avatar.
enum ClaimIconType { medical, dental, optical }

/// Presentation model for a reimbursement claim or pre-approval record.
@immutable
class ClaimRecord {
  const ClaimRecord({
    required this.id,
    required this.title,
    required this.clinicName,
    required this.summaryAmount,
    required this.listAmount,
    required this.receivedDate,
    required this.dateOfVisit,
    required this.where,
    required this.doctor,
    required this.amountPaid,
    required this.amountApproved,
    required this.category,
    required this.status,
    required this.iconType,
    required this.memberName,
    required this.memberInitials,
    required this.memberRelation,
    required this.memberMaskedId,
    this.documents = const [],
  });

  final String id;
  final String title;
  final String clinicName;
  final String summaryAmount;
  final String listAmount;
  final String receivedDate;
  final String dateOfVisit;
  final String where;
  final String doctor;
  final String amountPaid;
  final String amountApproved;
  final ClaimCategoryTab category;
  final ClaimStatus status;
  final ClaimIconType iconType;
  final String memberName;
  final String memberInitials;
  final String memberRelation;
  final String memberMaskedId;
  final List<UploadedClaimFile> documents;
}
