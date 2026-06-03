import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';

class ImageCompressorHelper {
  static Future<File?> compressImage({
    required String imagePath,
    int quality = 80,
  }) async {
    final result = await FlutterImageCompress.compressAndGetFile(
      imagePath,
      '${imagePath}_compressed.jpg',
      quality: quality,
    );

    if (result == null) {
      return null;
    }

    return File(result.path);
  }
}
