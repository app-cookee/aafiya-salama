import 'package:flutter/foundation.dart';

/// Document categories for Step 2 (Supporting Docs) and Step 4 (Review).
enum ClaimDocumentCategory {
  medicalReport,
  receipt,
  prescription,
  labResults,
  other,
}

/// Upload lifecycle state for an attached claim file.
enum ClaimUploadStatus { uploading, complete, failed }

/// Immutable representation of a file attached to a claim upload slot.
@immutable
class UploadedClaimFile {
  const UploadedClaimFile({
    required this.id,
    required this.category,
    required this.name,
    required this.extensionLabel,
    required this.sizeBytes,
    required this.status,
    this.progress = 1.0,
    this.path,
  });

  final String id;
  final ClaimDocumentCategory category;
  final String name;
  final String extensionLabel;
  final int sizeBytes;
  final ClaimUploadStatus status;
  final double progress;
  final String? path;

  String get formattedSize {
    if (sizeBytes < 1024) return '$sizeBytes B';
    final kb = sizeBytes / 1024;
    if (kb < 1024) return '${kb.round()} KB';
    final mb = kb / 1024;
    return '${mb.toStringAsFixed(1)} MB';
  }

  UploadedClaimFile copyWith({ClaimUploadStatus? status, double? progress}) {
    return UploadedClaimFile(
      id: id,
      category: category,
      name: name,
      extensionLabel: extensionLabel,
      sizeBytes: sizeBytes,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      path: path,
    );
  }
}

/// Member option for "Who received the treatment?" dropdown & Review card.
@immutable
class ClaimMemberOption {
  const ClaimMemberOption({
    required this.name,
    required this.initials,
    required this.relation,
    required this.maskedId,
  });

  final String name;
  final String initials;
  final String relation;
  final String maskedId;
}

/// Saved bank account preset shown in Step 3 carousel.
@immutable
class SavedBankAccount {
  const SavedBankAccount({
    required this.country,
    required this.bankName,
    required this.accountHolder,
    required this.currency,
    required this.bankBranch,
    required this.iban,
    required this.maskedIban,
    required this.accountNo,
    required this.maskedAccountNo,
    required this.swiftCode,
  });

  final String country;
  final String bankName;
  final String accountHolder;
  final String currency;
  final String bankBranch;
  final String iban;
  final String maskedIban;
  final String accountNo;
  final String maskedAccountNo;
  final String swiftCode;
}

/// Default mock options for the Submit a Claim flow.
class SubmitClaimPresets {
  const SubmitClaimPresets._();

  static const List<String> countries = [
    'United Arab Emirates',
    'Saudi Arabia',
    'Qatar',
    'Kuwait',
    'Bahrain',
    'Oman',
  ];

  static const List<ClaimMemberOption> members = [
    ClaimMemberOption(
      name: 'Fatima Ahmed',
      initials: 'FA',
      relation: 'Self',
      maskedId: '•••• 4821',
    ),
    ClaimMemberOption(
      name: 'Aisha Khalid',
      initials: 'AK',
      relation: 'Spouse',
      maskedId: '•••• 8031',
    ),
    ClaimMemberOption(
      name: 'Omar Ahmed',
      initials: 'OA',
      relation: 'Dependent',
      maskedId: '•••• 2194',
    ),
  ];

  static const List<String> careTypes = [
    'Dental Treatment',
    'Medical Consultation',
    'Outpatient Procedure',
    'Diagnostic & Lab',
    'Pharmacy / Medication',
    'Emergency Care',
  ];

  static const List<String> banks = [
    'Saudi National Bank',
    'Emirates NBD',
    'First Abu Dhabi Bank (FAB)',
    'Abu Dhabi Commercial Bank (ADCB)',
    'Dubai Islamic Bank',
    'Mashreq Bank',
  ];

  static const List<String> currencies = ['AED', 'SAR', 'USD', 'EUR', 'GBP'];

  static const List<SavedBankAccount> savedBanks = [
    SavedBankAccount(
      country: 'United Arab Emirates',
      bankName: 'Saudi National Bank',
      accountHolder: 'Fatima Ahmed',
      currency: 'AED',
      bankBranch: 'Jeddah',
      iban: 'AE07 0331 2345 6789 0123 4821',
      maskedIban: '•••• •••• 4821',
      accountNo: '0000 0000 0000 450',
      maskedAccountNo: '•••• •••• 450',
      swiftCode: 'NCBKSAJE',
    ),
    SavedBankAccount(
      country: 'United Arab Emirates',
      bankName: 'Emirates NBD',
      accountHolder: 'Fatima Ahmed',
      currency: 'AED',
      bankBranch: 'Dubai Main',
      iban: 'AE26 0260 0010 1234 5678 901',
      maskedIban: '•••• •••• 8901',
      accountNo: '1012 3456 7890 112',
      maskedAccountNo: '•••• •••• 112',
      swiftCode: 'EBILAEAD',
    ),
    SavedBankAccount(
      country: 'United Arab Emirates',
      bankName: 'First Abu Dhabi Bank (FAB)',
      accountHolder: 'Fatima Ahmed',
      currency: 'AED',
      bankBranch: 'Abu Dhabi Corniche',
      iban: 'AE35 0351 1122 3344 5566 778',
      maskedIban: '•••• •••• 6778',
      accountNo: '3511 1223 3445 890',
      maskedAccountNo: '•••• •••• 890',
      swiftCode: 'NBADAEAA',
    ),
  ];
}
