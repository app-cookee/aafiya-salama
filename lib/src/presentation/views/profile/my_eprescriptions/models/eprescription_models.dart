import 'package:flutter/foundation.dart';

/// Top-level tabs on the My ePrescriptions screen.
enum EPrescriptionTab { prescriptions, referrals }

/// Review status of a medicine ePrescription request.
enum EPrescriptionStatus { inReview, approved }

/// Immutable representation of a prescribed medicine item.
@immutable
class PrescribedDrugItem {
  const PrescribedDrugItem({required this.name, required this.dosage});

  final String name;
  final String dosage;
}

/// Immutable representation of an ePrescription request.
@immutable
class EPrescriptionItem {
  const EPrescriptionItem({
    required this.id,
    required this.requestNumber,
    required this.memberName,
    required this.status,
    required this.drugs,
  });

  final String id;
  final String requestNumber;
  final String memberName;
  final EPrescriptionStatus status;
  final List<PrescribedDrugItem> drugs;
}

/// Default mock data for My ePrescriptions.
class EPrescriptionPresets {
  const EPrescriptionPresets._();

  static const List<PrescribedDrugItem> sampleDrugs = [
    PrescribedDrugItem(name: 'Paracetamol 500 mg', dosage: '1 tablet'),
    PrescribedDrugItem(name: 'Cetirizine 10 mg', dosage: '1 tablet'),
    PrescribedDrugItem(name: 'Amoxicillin 500 mg', dosage: '1 capsule'),
    PrescribedDrugItem(name: 'Vitamin C 500 mg', dosage: '1 tablet'),
    PrescribedDrugItem(name: 'Pantoprazole 40 mg', dosage: '1 tablet'),
  ];

  static const List<EPrescriptionItem> initialRequests = [
    EPrescriptionItem(
      id: 'rx_1',
      requestNumber: 'Request RX-00000',
      memberName: 'Fatima zahra',
      status: EPrescriptionStatus.inReview,
      drugs: sampleDrugs,
    ),
    EPrescriptionItem(
      id: 'rx_2',
      requestNumber: 'Request RX-00000',
      memberName: 'Fatima zahra',
      status: EPrescriptionStatus.approved,
      drugs: sampleDrugs,
    ),
    EPrescriptionItem(
      id: 'rx_3',
      requestNumber: 'Request RX-00000',
      memberName: 'Fatima zahra',
      status: EPrescriptionStatus.inReview,
      drugs: sampleDrugs,
    ),
  ];
}
