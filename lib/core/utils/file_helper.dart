/*
Untuk memilih file PDF, DOCX, Excel.

Install:

dependencies:
  file_picker:
*/
import 'dart:io';

import 'package:file_picker/file_picker.dart';

abstract final class FileHelper {
  FileHelper._();

  /// Pick any file
  static Future<File?> pickFile() async {
    final result = await FilePicker.platform.pickFiles();

    if (result == null) {
      return null;
    }

    return File(result.files.single.path!);
  }

  /// PDF only
  static Future<File?> pickPdf() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result == null) {
      return null;
    }

    return File(result.files.single.path!);
  }

  /// Image only
  static Future<File?> pickImage() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.image);

    if (result == null) {
      return null;
    }

    return File(result.files.single.path!);
  }
}
