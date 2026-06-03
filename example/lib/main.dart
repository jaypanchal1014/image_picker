import 'package:flutter/material.dart';
import 'package:flutter_image_picker/flutter_image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Image Picker Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const DemoPage(),
    );
  }
}

class DemoPage extends StatelessWidget {
  const DemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Image Picker'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: ImagePickerWidget(
          showCamera: true,

          showGallery: true,

          enableMultiImage: true,

          maxImages: 10,

          onImageSelected: (path) {
            debugPrint('Selected Image: $path');

            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Image Selected')));
          },

          onImagesSelected: (paths) {
            debugPrint('Total Images: ${paths.length}');

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${paths.length} Images Selected')),
            );
          },

          onError: (message) {
            debugPrint(message);

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(backgroundColor: Colors.red, content: Text(message)),
            );
          },
        ),
      ),
    );
  }
}
