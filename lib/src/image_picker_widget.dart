import 'package:flutter/material.dart';
import 'package:flutter_image_picker/src/image_controller.dart';
import 'package:flutter_image_picker/src/image_grid.dart';

class ImagePickerWidget extends StatefulWidget {
  final bool showCamera;
  final bool showGallery;
  final bool enableMultiImage;

  final int maxImages;

  final ValueChanged<String>? onImageSelected;

  final ValueChanged<List<String>>? onImagesSelected;

  final ValueChanged<String>? onError;

  const ImagePickerWidget({
    super.key,
    this.showCamera = true,
    this.showGallery = true,
    this.enableMultiImage = false,
    this.maxImages = 5,
    this.onImageSelected,
    this.onImagesSelected,
    this.onError,
  });

  @override
  State<ImagePickerWidget> createState() => _ImagePickerWidgetState();
}

class _ImagePickerWidgetState extends State<ImagePickerWidget> {
  late ImagePickerController controller;

  @override
  void initState() {
    super.initState();
    controller = ImagePickerController();
  }

  Future<void> pickCamera() async {
    await controller.pickFromCamera();

    if (controller.images.isNotEmpty) {
      widget.onImageSelected?.call(controller.images.last.path);
    }

    setState(() {});
  }

  Future<void> pickGallery() async {
    print('Multi Image: ${widget.enableMultiImage}');
    if (widget.enableMultiImage) {
      await controller.pickMultipleImages();

      widget.onImagesSelected?.call(
        controller.images.map((e) => e.path).toList(),
      );
    } else {
      await controller.pickFromGallery();

      if (controller.images.isNotEmpty) {
        widget.onImageSelected?.call(controller.images.last.path);
      }
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Wrap(
          spacing: 10,
          children: [
            if (widget.showCamera)
              ElevatedButton.icon(
                onPressed: pickCamera,
                icon: const Icon(Icons.camera_alt),
                label: const Text('Camera'),
              ),

            if (widget.showGallery)
              ElevatedButton.icon(
                onPressed: pickGallery,
                icon: const Icon(Icons.photo),
                label: const Text('Gallery'),
              ),
          ],
        ),

        const SizedBox(height: 20),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ImageGrid(controller: controller),
          ),
        ),
      ],
    );
  }
}
