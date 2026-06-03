import 'dart:io';

class PickedImage {
  final File file;
  final String path;
  final int size;

  const PickedImage({
    required this.file,
    required this.path,
    required this.size,
  });
}