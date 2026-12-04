import 'package:flutter/foundation.dart';

/// Immutable representation of a linked family member on the My Family screen.
@immutable
class FamilyMemberItem {
  const FamilyMemberItem({
    required this.id,
    required this.name,
    required this.initials,
    required this.relation,
    required this.maskedId,
    required this.memberId,
  });

  final String id;
  final String name;
  final String initials;
  final String relation;
  final String maskedId;
  final String memberId;
}

/// Default mock family members shown on the My Family screen.
class FamilyMemberPresets {
  const FamilyMemberPresets._();

  static const List<FamilyMemberItem> members = [
    FamilyMemberItem(
      id: 'family_1',
      name: 'Aisha Khalid',
      initials: 'AK',
      relation: 'Spouse',
      maskedId: '•••• 8031',
      memberId: 'SAL-784 788031',
    ),
    FamilyMemberItem(
      id: 'family_2',
      name: 'Omar Khalid',
      initials: 'OK',
      relation: 'Child',
      maskedId: '•••• 8031',
      memberId: 'SAL-784 788032',
    ),
  ];
}
