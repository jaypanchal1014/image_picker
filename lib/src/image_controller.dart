import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

import 'picked_image.dart';

class ImagePickerController extends ChangeNotifier {
  final ImagePicker picker = ImagePicker();

  final List<PickedImage> _images = [];

  List<PickedImage> get images => List.unmodifiable(_images);

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  /// CAMERA
  Future<void> pickFromCamera() async {
    final image = await picker.pickImage(source: ImageSource.camera);

    if (image == null) {
      return;
    }

    final file = File(image.path);

    final size = await file.length();

    _images.add(PickedImage(file: file, path: image.path, size: size));

    notifyListeners();
  }

  /// GALLERY
  Future<void> pickFromGallery() async {
    final image = await picker.pickImage(source: ImageSource.gallery);

    if (image == null) {
      return;
    }

    final file = File(image.path);

    final size = await file.length();

    _images.add(PickedImage(file: file, path: image.path, size: size));

    notifyListeners();
  }

  /// MULTIPLE IMAGES
  Future<void> pickMultipleImages() async {
    final images = await picker.pickMultiImage();

    debugPrint('Selected Images: ${images.length}');

    for (final image in images) {
      final file = File(image.path);

      final size = await file.length();

      _images.add(PickedImage(file: file, path: image.path, size: size));
    }

    notifyListeners();
  }

  void removeImage(int index) {
    print('Removing image at index: $index');
    if (index < 0 || index >= _images.length) {
      return;
    }

    _images.removeAt(index);

    notifyListeners();
  }

  void clearImages() {
    _images.clear();

    notifyListeners();
  }
}
