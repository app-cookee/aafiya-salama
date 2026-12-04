import 'package:flutter/foundation.dart';

/// Verification status of a saved bank account.
enum BankAccountStatus { active, expired }

/// Immutable representation of a user's saved bank account.
@immutable
class BankAccountItem {
  const BankAccountItem({
    required this.id,
    required this.country,
    required this.bankName,
    required this.accountHolder,
    required this.currency,
    required this.bankBranch,
    required this.iban,
    required this.maskedAccountNo,
    required this.accountNo,
    this.swiftCode = '',
    this.status = BankAccountStatus.active,
  });

  final String id;
  final String country;
  final String bankName;
  final String accountHolder;
  final String currency;
  final String bankBranch;
  final String iban;
  final String maskedAccountNo;
  final String accountNo;
  final String swiftCode;
  final BankAccountStatus status;

  /// Masks an account number or IBAN to `•••• •••• XXXX` using its last 4 chars.
  static String maskNumber(String raw) {
    final cleaned = raw.replaceAll(RegExp(r'\s+'), '');
    if (cleaned.length <= 4) return cleaned;
    final tail = cleaned.substring(cleaned.length - 4);
    return '•••• •••• $tail';
  }
}

/// Default mock bank accounts displayed on the Profile Bank Accounts screen.
class BankAccountPresets {
  const BankAccountPresets._();

  static const List<BankAccountItem> initialAccounts = [
    BankAccountItem(
      id: 'bank_1',
      country: 'United Arab Emirates',
      bankName: 'Saudi National Bank',
      accountHolder: 'Mohammed Farseen',
      currency: 'AED',
      bankBranch: 'Dubai Main',
      iban: 'AE07 0331 2345 6789 0123 4821',
      maskedAccountNo: '•••• •••• 4821',
      accountNo: '0000 0000 0000 4821',
      swiftCode: 'NCBKSAJE',
      status: BankAccountStatus.active,
    ),
    BankAccountItem(
      id: 'bank_2',
      country: 'United Arab Emirates',
      bankName: 'Saudi National Bank',
      accountHolder: 'Mohammed Farseen',
      currency: 'AED',
      bankBranch: 'Abu Dhabi Corniche',
      iban: 'AE26 0260 0010 1234 5678 4821',
      maskedAccountNo: '•••• •••• 4821',
      accountNo: '1012 3456 7890 4821',
      swiftCode: 'NCBKSAJE',
      status: BankAccountStatus.active,
    ),
    BankAccountItem(
      id: 'bank_3',
      country: 'United Arab Emirates',
      bankName: 'Saudi National Bank',
      accountHolder: 'Mohammed Farseen',
      currency: 'AED',
      bankBranch: 'Sharjah Branch',
      iban: 'AE35 0351 1122 3344 5566 4821',
      maskedAccountNo: '•••• •••• 4821',
      accountNo: '3511 1223 3445 4821',
      swiftCode: 'NCBKSAJE',
      status: BankAccountStatus.expired,
    ),
  ];
}
