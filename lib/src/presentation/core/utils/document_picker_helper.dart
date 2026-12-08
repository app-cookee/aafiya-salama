import 'dart:io';

import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/widgets/upload_option_bottom_sheet.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

/// Result returned when a user picks an image or document up to 5 MB.
class PickedDocument {
  const PickedDocument({
    required this.name,
    required this.extensionLabel,
    required this.sizeBytes,
    this.path,
  });

  final String name;
  final String extensionLabel;
  final int sizeBytes;
  final String? path;

  String get formattedSize {
    if (sizeBytes < 1024) return '$sizeBytes B';
    final kb = sizeBytes / 1024;
    if (kb < 1024) return '${kb.toStringAsFixed(0)} KB';
    return '${(kb / 1024).toStringAsFixed(1)} MB';
  }
}

/// Shared camera/file document picker with 5 MB validation and error toasts.
class DocumentPickerHelper {
  const DocumentPickerHelper._();

  static const int maxFileBytes = 5 * 1024 * 1024;

  @visibleForTesting
  static Future<PickedDocument?> Function(UploadSourceOption source)?
  debugOverride;

  /// Prompts the user to choose Camera or Files, picks a document, and
  /// validates the 5 MB limit. Returns `null` if cancelled or invalid.
  static Future<PickedDocument?> pickDocument(
    BuildContext context, {
    ImagePicker? imagePicker,
  }) async {
    final source = await UploadOptionBottomSheet.show(context);
    if (source == null || !context.mounted) return null;

    if (debugOverride != null) {
      return debugOverride!(source);
    }

    try {
      final String fileName;
      final String? filePath;
      final int fileSize;

      if (source == UploadSourceOption.camera) {
        final picker = imagePicker ?? ImagePicker();
        final photo = await picker.pickImage(
          source: ImageSource.camera,
          imageQuality: 85,
        );
        if (photo == null) return null;
        fileName = photo.name;
        filePath = photo.path;
        fileSize = await File(photo.path).length();
      } else {
        final files = await FilePicker.pickFiles(
          type: FileType.custom,
          allowedExtensions: const ['pdf', 'jpg', 'jpeg', 'png'],
        );
        if (files.isEmpty) return null;
        final picked = files.first;
        fileName = picked.name;
        filePath = picked.path;
        fileSize = filePath != null ? await File(filePath).length() : 0;
      }

      if (!context.mounted) return null;
      if (fileSize > maxFileBytes) {
        CustomToast.show(
          context,
          message: context.l10n.validationFileTooLarge,
          isError: true,
        );
        return null;
      }

      final ext = fileName.contains('.')
          ? fileName.split('.').last.toUpperCase()
          : 'FILE';

      return PickedDocument(
        name: fileName,
        extensionLabel: ext,
        sizeBytes: fileSize,
        path: filePath,
      );
    } catch (_) {
      if (!context.mounted) return null;
      CustomToast.show(
        context,
        title: context.l10n.toastFileTooLargeTitle,
        message: context.l10n.validationFileTooLarge,
        type: ToastType.error,
      );
      return null;
    }
  }
}
