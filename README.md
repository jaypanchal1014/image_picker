# Flutter Image Picker

A lightweight and reusable Flutter image picker package with support for camera, gallery, multi-image selection, image preview, image removal, and callbacks.

Perfect for:
- Profile image selection
- Social media apps
- Chat applications
- Gallery management
- Image upload forms

---

# ✨ Features

- 📷 Pick image from Camera
- 🖼 Pick image from Gallery
- 📚 Multiple Image Selection
- 👀 Image Preview Grid
- ❌ Remove Selected Images
- 🔄 Real-time UI Updates
- ⚡ Lightweight Architecture
- 🎯 Callback Support
- 📱 Responsive Design
- 🧠 Controller Based State Management

---

### Demo


https://github.com/user-attachments/assets/dea07ba8-1628-46a0-8d34-df82f2c30d6a



# 📦 Installation

Add dependency in your `pubspec.yaml`

```yaml
dependencies:
 flutter:
    sdk: flutter
    
  image_picker: ^1.1.2

  image_cropper: ^9.0.0
  
  flutter_image_compress: ^2.3.0
  
  flutter_image_picker:
    path: ../
```

Then run:

```bash
flutter pub get
```

---

# 🚀 Import

```dart
import 'package:flutter_image_picker/flutter_image_picker.dart';
```

---

# 🛠 Basic Usage

```dart
ImagePickerWidget()
```

---

# 📱 Full Example

```dart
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
        title: const Text(
          'Image Picker Demo',
        ),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(16),

        child: ImagePickerWidget(
          showCamera: true,

          showGallery: true,

          enableMultiImage: true,

          maxImages: 10,

          onImageSelected: (path) {
            debugPrint(
              'Selected Image: $path',
            );
          },

          onImagesSelected: (paths) {
            debugPrint(
              'Total Images: ${paths.length}',
            );
          },

          onError: (message) {
            debugPrint(message);
          },
        ),
      ),
    );
  }
}
```

---

# ⚙️ Available Parameters

| Parameter | Type | Description |
|------------|--------|-------------|
| showCamera | bool | Show camera button |
| showGallery | bool | Show gallery button |
| enableMultiImage | bool | Enable multiple image selection |
| maxImages | int | Maximum selectable images |
| onImageSelected | Function | Single image callback |
| onImagesSelected | Function | Multiple images callback |
| onError | Function | Error callback |

---

# 📷 Camera Picker

```dart
ImagePickerWidget(
  showCamera: true,
)
```

Allows users to capture images directly from the device camera.

---

# 🖼 Gallery Picker

```dart
ImagePickerWidget(
  showGallery: true,
)
```

Allows users to select images from the device gallery.

---

# 📚 Multiple Image Selection

```dart
ImagePickerWidget(
  enableMultiImage: true,
)
```

Users can select multiple images at once.

---

# 👀 Image Preview

Selected images are automatically displayed in a grid layout.

Features:
- Responsive Grid
- Auto Refresh
- Preview Support

---

# ❌ Remove Images

Tap the close button on any image to remove it instantly.

```dart
controller.removeImage(index);
```

---

# 🔄 Real-Time Updates

Uses:

```dart
ChangeNotifier
```

and

```dart
AnimatedBuilder
```

for automatic UI updates.

---

# 📂 Package Structure

```text
lib/
├── flutter_image_picker.dart
└── src/
    ├── image_controller.dart
    ├── image_picker_widget.dart
    ├── picked_image.dart
    ├── image_grid.dart
    ├── image_preview.dart
    ├── image_cropper.dart
    └── image_compressor.dart
```

---


# 🔐 Android Permissions

Add these permissions inside:

```text
android/app/src/main/AndroidManifest.xml
```

```xml
<uses-permission android:name="android.permission.CAMERA"/>

<uses-permission android:name="android.permission.READ_MEDIA_IMAGES"/>
```

For Android 12 and below:

```xml
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
```

---

# ⚡ Performance

- Lightweight
- Fast image loading
- Minimal rebuilds
- Efficient state management

---

# 📄 License

MIT License

Copyright (c) 2026 Excelsior Technoliges

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
