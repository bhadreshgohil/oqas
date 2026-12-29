import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import 'picked_image.dart';

/// Lets the user choose a picture from their files or camera.
abstract interface class ImageSourcePicker {
  bool get hasCamera;

  /// Null when the user cancels. Throws when access is denied.
  Future<PickedImage?> pick({bool camera = false});
}

final imageSourcePickerProvider = Provider<ImageSourcePicker>(
  (ref) => DeviceImagePicker(),
);

class DeviceImagePicker implements ImageSourcePicker {
  /// Large enough to show a defect clearly without slowing uploads.
  static const double _maxSide = 2000;
  static const int _quality = 85;

  final _picker = ImagePicker();

  /// Desktop browsers claim camera support but only open a file dialog.
  @override
  bool get hasCamera =>
      _picker.supportsImageSource(ImageSource.camera) &&
      switch (defaultTargetPlatform) {
        TargetPlatform.android || TargetPlatform.iOS => true,
        _ => false,
      };

  @override
  Future<PickedImage?> pick({bool camera = false}) async {
    final file = await _picker.pickImage(
      source: camera ? ImageSource.camera : ImageSource.gallery,
      maxWidth: _maxSide,
      maxHeight: _maxSide,
      imageQuality: _quality,
    );
    if (file == null) return null;
    return PickedImage(name: file.name, bytes: await file.readAsBytes());
  }
}
