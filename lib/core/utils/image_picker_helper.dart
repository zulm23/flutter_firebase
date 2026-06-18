/*Untuk ambil gambar dari kamera/gallery.

Install:

dependencies:
  image_picker:

Contoh penggunaan
final image =
    await ImagePickerHelper
        .pickGallery();


  */

import 'dart:io';

import 'package:image_picker/image_picker.dart';

abstract final class ImagePickerHelper {
  ImagePickerHelper._();

  static final _picker = ImagePicker();

  /// Camera
  static Future<File?> pickCamera() async {
    final image = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (image == null) {
      return null;
    }

    return File(image.path);
  }

  /// Gallery
  static Future<File?> pickGallery() async {
    final image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) {
      return null;
    }

    return File(image.path);
  }

  /// Multiple
  static Future<List<File>> pickMultiple() async {
    final images = await _picker.pickMultiImage();

    return images.map((e) => File(e.path)).toList();
  }
}
