import 'package:flutter/material.dart';
import 'package:flutter_image_picker/flutter_image_picker.dart';

class ImageGrid extends StatelessWidget {
  final ImagePickerController controller;

  const ImageGrid({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,

      builder: (context, child) {
        return GridView.builder(
          shrinkWrap: true,

          itemCount: controller.images.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),

          itemBuilder: (context, index) {
            return ImagePreview(
              image: controller.images[index],

              onRemove: () {
                controller.removeImage(index);
              },
            );
          },
        );
      },
    );
  }
}
