import 'package:flutter/foundation.dart';
import 'package:image/image.dart';
import 'package:image_picker/image_picker.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/features/profile/constants/profile_strings.dart';
import 'package:meal_mark/features/profile/domain/entities/picture_source.dart';

/// Gets pictures from the gallery and the camera of this device.
class PicturePickerLocalDataSource {
  const PicturePickerLocalDataSource(this._picker);

  /// Enough for the small picture that is made of it.
  static const _longestSide = 800.0;
  static const _quality = 90;

  final ImagePicker _picker;

  /// Null if the user picks none.
  Future<Uint8List?> pick(PictureSource source) async => _toPicture(
    await _picker.pickImage(
      source: switch (source) {
        PictureSource.gallery => ImageSource.gallery,
        PictureSource.camera => ImageSource.camera,
      },
      maxWidth: _longestSide,
      maxHeight: _longestSide,
      imageQuality: _quality,
    ),
  );

  /// What the user picked just before Android closed the app to free memory.
  Future<Uint8List?> takeLost() async {
    if (defaultTargetPlatform != TargetPlatform.android) return null;
    final lost = await _picker.retrieveLostData();
    return _toPicture(lost.file);
  }

  Future<Uint8List?> _toPicture(XFile? file) async {
    if (file == null) return null;
    final picture = await compute(toProfilePicture, await file.readAsBytes());
    return picture ??
        (throw const ValidationException(ProfileStrings.unusablePicture));
  }
}

/// The middle of [photo] as a small JPEG, or null if it is not a picture. Photos
/// say where they were taken, and this leaves out everything of that kind.
@visibleForTesting
Uint8List? toProfilePicture(Uint8List photo) {
  // As large as the app ever shows it.
  const size = 320;
  const quality = 80;
  final Image? decoded;
  try {
    decoded = decodeImage(photo);
  } catch (_) {
    // A damaged file.
    return null;
  }
  if (decoded == null) return null;

  final square = copyResizeCropSquare(
    bakeOrientation(decoded),
    size: size,
    interpolation: Interpolation.average,
  );
  // A JPEG has no transparent parts.
  final picture = Image(width: size, height: size)
    ..clear(ColorRgb8(255, 255, 255));
  return encodeJpg(compositeImage(picture, square), quality: quality);
}
