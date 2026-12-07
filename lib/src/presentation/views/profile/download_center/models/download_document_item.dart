import 'package:flutter/foundation.dart';

/// Immutable representation of a downloadable document in Download Center.
@immutable
class DownloadDocumentItem {
  const DownloadDocumentItem({
    required this.id,
    required this.title,
    required this.fileType,
    required this.fileSize,
  });

  final String id;
  final String title;
  final String fileType;
  final String fileSize;
}

/// Default mock documents shown in Download Center.
class DownloadCenterPresets {
  const DownloadCenterPresets._();

  static const List<DownloadDocumentItem> documents = [
    DownloadDocumentItem(
      id: 'doc_1',
      title: 'Table of benefits',
      fileType: 'PDF',
      fileSize: '4.8 MB',
    ),
    DownloadDocumentItem(
      id: 'doc_2',
      title: 'Medical Form',
      fileType: 'PDF',
      fileSize: '4.8 MB',
    ),
    DownloadDocumentItem(
      id: 'doc_3',
      title: 'Policy Schedule',
      fileType: 'PDF',
      fileSize: '3.2 MB',
    ),
    DownloadDocumentItem(
      id: 'doc_4',
      title: 'Reimbursement Claim Form',
      fileType: 'PDF',
      fileSize: '2.4 MB',
    ),
    DownloadDocumentItem(
      id: 'doc_5',
      title: 'Network Providers Directory',
      fileType: 'PDF',
      fileSize: '5.1 MB',
    ),
    DownloadDocumentItem(
      id: 'doc_6',
      title: 'Member Handbook',
      fileType: 'PDF',
      fileSize: '6.0 MB',
    ),
  ];
}
