import 'dart:io';

import 'package:image_cropper/image_cropper.dart';


class ImageCropperHelper {
  static Future<File?> cropImage(
    String imagePath,
  ) async {
    final cropped =
        await ImageCropper().cropImage(
      sourcePath: imagePath,
    );

    if (cropped == null) {
      return null;
    }

    return File(cropped.path);
  }
}