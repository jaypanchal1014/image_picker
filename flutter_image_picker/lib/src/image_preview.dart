import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_image_picker/src/picked_image.dart';

class ImagePreview extends StatelessWidget {
  final PickedImage image;

  final VoidCallback? onRemove;

  const ImagePreview({super.key, required this.image, this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: Image.file(File(image.path), fit: BoxFit.cover)),

        Positioned(
          top: 8,
          right: 8,

          child: IconButton(onPressed: onRemove, icon: const Icon(Icons.close)),
        ),
      ],
    );
  }
}
