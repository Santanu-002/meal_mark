import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mocktail/mocktail.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/features/profile/data/datasources/picture_picker_local_datasource.dart';
import 'package:meal_mark/features/profile/domain/entities/picture_source.dart';

class MockImagePicker extends Mock implements ImagePicker {}

void main() {
  late MockImagePicker picker;
  late PicturePickerLocalDataSource source;

  setUpAll(() => registerFallbackValue(ImageSource.gallery));

  setUp(() {
    picker = MockImagePicker();
    source = PicturePickerLocalDataSource(picker);
  });

  Future<Uint8List?> pick(Uint8List? file) {
    when(
      () => picker.pickImage(
        source: any(named: 'source'),
        maxWidth: any(named: 'maxWidth'),
        maxHeight: any(named: 'maxHeight'),
        imageQuality: any(named: 'imageQuality'),
      ),
    ).thenAnswer((_) async => file == null ? null : XFile.fromData(file));
    return source.pick(PictureSource.camera);
  }

  /// Red on the left, and blue on the right.
  Image twoColors(int width, int height) => fillRect(
    Image(width: width, height: height)..clear(ColorRgb8(255, 0, 0)),
    x1: width ~/ 2,
    y1: 0,
    x2: width - 1,
    y2: height - 1,
    color: ColorRgb8(0, 0, 255),
  );

  test('makes a small square of the middle', () async {
    final picture = decodeJpg((await pick(encodePng(twoColors(800, 400))))!)!;

    expect((picture.width, picture.height), (400, 400));
    expect(picture.getPixel(20, 200).r, greaterThan(200));
    expect(picture.getPixel(380, 200).b, greaterThan(200));
  });

  test('stays small, even for a photo full of details', () async {
    final random = Random(1);
    final noise = Image(width: 800, height: 600);
    for (final pixel in noise) {
      pixel.setRgb(
        random.nextInt(256),
        random.nextInt(256),
        random.nextInt(256),
      );
    }

    expect((await pick(encodePng(noise)))!.length, lessThan(200 * 1024));
  });

  test('leaves out where a photo was taken, and turns it upright', () async {
    final photo = twoColors(400, 400);
    photo.exif.imageIfd.orientation = 6;
    photo.exif.imageIfd.make = 'SomePhone';
    photo.exif.gpsIfd
      ..gpsLatitudeRef = 'N'
      ..gpsLatitude = 22.57;
    final file = encodeJpg(photo);
    expect(decodeJpgExif(file)?.gpsIfd.isEmpty, isFalse);

    final result = (await pick(file))!;

    final exif = decodeJpgExif(result);
    expect(exif?.gpsIfd.isEmpty ?? true, isTrue);
    expect(latin1.decode(result), isNot(contains('SomePhone')));
    // Turned a quarter, what was on the left is at the top.
    final picture = decodeJpg(result)!;
    expect(picture.getPixel(200, 20).r, greaterThan(200));
    expect(picture.getPixel(200, 380).b, greaterThan(200));
  });

  test('puts a picture with transparent parts on white', () async {
    final clear = Image(width: 400, height: 400, numChannels: 4);

    final picture = decodeJpg((await pick(encodePng(clear)))!)!;

    expect(picture.getPixel(200, 200).r, greaterThan(250));
  });

  test('refuses a file that is not a picture', () {
    expect(
      pick(Uint8List.fromList(List.filled(100, 7))),
      throwsA(isA<ValidationException>()),
    );
  });

  test('returns nothing if the user picks nothing', () async {
    expect(await pick(null), isNull);
  });

  test('takes what was picked before Android closed the app', () async {
    when(() => picker.retrieveLostData())
        .thenAnswer((_) async => LostDataResponse.empty());
    expect(await source.takeLost(), isNull);

    final file = XFile.fromData(encodePng(twoColors(400, 400)));
    when(() => picker.retrieveLostData()).thenAnswer(
      (_) async => LostDataResponse(file: file, type: RetrieveType.image),
    );
    expect(decodeJpg((await source.takeLost())!)!.width, 400);
  });
}
