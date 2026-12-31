import 'dart:async';
import 'dart:typed_data';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' show Unit;
import 'package:mocktail/mocktail.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/profile/data/datasources/picture_local_datasource.dart';
import 'package:meal_mark/features/profile/data/datasources/picture_picker_local_datasource.dart';
import 'package:meal_mark/features/profile/data/repositories/picture_repository_impl.dart';
import 'package:meal_mark/features/profile/domain/entities/picture_source.dart';

import 'fake_picture_server.dart';

class MockPicker extends Mock implements PicturePickerLocalDataSource {}

void main() {
  final beach = Uint8List.fromList([1, 2, 3]);
  final forest = Uint8List.fromList([4, 5, 6]);
  late FakePictureServer server;
  late MockPicker picker;
  late PictureRepositoryImpl phone;

  PictureRepositoryImpl newPhone() {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    return PictureRepositoryImpl(
      server,
      PictureLocalDataSource(database),
      picker,
    );
  }

  Future<Result<Unit>> choose(
    Uint8List? picture, {
    PictureRepositoryImpl? on,
    String as = '1',
  }) {
    when(() => picker.pick(PictureSource.gallery))
        .thenAnswer((_) async => picture);
    return (on ?? phone).choose(as, PictureSource.gallery);
  }

  Future<Result<Unit>> sync([PictureRepositoryImpl? on]) =>
      (on ?? phone).sync('1', cancelled: Completer<void>().future);

  Future<Uint8List?> shown({PictureRepositoryImpl? on, String to = '1'}) =>
      (on ?? phone).watch(to).first;

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    server = FakePictureServer();
    picker = MockPicker();
    phone = newPhone();
  });

  group('on the phone', () {
    test('shows a picture at once, and sends nothing by itself', () async {
      expect(await shown(), isNull);

      await choose(beach);

      expect(await shown(), beach);
      expect(await shown(to: 'someone else'), isNull);
      expect(server.requests, isEmpty);
    });

    test('changes nothing if the user picks none', () async {
      await choose(beach);
      final result = await choose(null);

      expect(result.isRight(), isTrue);
      expect(await shown(), beach);
    });

    test('says why a picture cannot be used', () async {
      when(() => picker.pick(PictureSource.camera))
          .thenThrow(const ValidationException('No picture'));

      final result = await phone.choose('1', PictureSource.camera);

      expect(
        result.getLeft().toNullable(),
        const ValidationFailure('No picture'),
      );
    });

    test(
      'keeps one that was picked just before Android closed the app',
      () async {
        when(picker.takeLost).thenAnswer((_) async => beach);

        await phone.saveLost('1');

        expect(await shown(), beach);
      },
    );

    test('tells listeners only about another picture', () async {
      final changes = expectLater(
        phone.watch('1'),
        emitsInOrder([isNull, beach, forest, isNull]),
      );
      await pumpEventQueue();
      await choose(beach);
      await pumpEventQueue();
      await sync();
      await pumpEventQueue();
      await choose(forest);
      await pumpEventQueue();
      await phone.remove('1');
      await changes;
    });
  });

  group('in the account', () {
    test('is sent once, in place of the one before', () async {
      await choose(beach);
      expect(await phone.watchIsUnsent('1').first, isTrue);
      await sync();
      expect(await phone.watchIsUnsent('1').first, isFalse);
      await sync();
      expect(server.requests.where((request) => request == 'upload').length, 1);

      await choose(forest);
      await sync();

      expect(server.pictures.keys, ['1']);
      expect(server.pictures['1']!.bytes, forest);
      expect(server.requests, isNot(contains('download')));
    });

    test('waits for internet', () async {
      await choose(beach);
      server.before = (_) async => throw const NetworkException();

      final offline = await sync();
      expect(offline.getLeft().toNullable(), const NetworkFailure());
      expect(await shown(), beach);

      server.before = null;
      await sync();
      expect(server.pictures['1']!.bytes, beach);
    });

    test('comes to another phone, and is replaced there', () async {
      final other = newPhone();
      await choose(beach);
      await sync();
      await sync(other);
      expect(await shown(on: other), beach);

      await sync(other);
      expect(
        server.requests.where((request) => request == 'download').length,
        1,
      );

      await choose(forest);
      await sync();
      await sync(other);
      expect(await shown(on: other), forest);
    });

    test('is removed from the account and from another phone', () async {
      final other = newPhone();
      await choose(beach);
      await sync();
      await sync(other);

      await phone.remove('1');
      expect(await shown(), isNull);
      await sync();
      expect(server.pictures, isEmpty);

      await sync(other);
      expect(await shown(on: other), isNull);
      expect(server.requests.where((request) => request == 'upload').length, 1);
    });

    test('is what the user chose here, not what was there', () async {
      server.put('1', forest);
      await choose(beach);

      await sync();

      expect(server.pictures['1']!.bytes, beach);
      expect(await shown(), beach);
    });

    test('is the last one if it changes while it is sent', () async {
      await choose(beach);
      var isFirst = true;
      server.before = (request) async {
        if (request != 'upload' || !isFirst) return;
        isFirst = false;
        await choose(forest);
      };

      await sync();

      expect(await shown(), forest);
      expect(server.pictures['1']!.bytes, forest);
      expect(await phone.watchIsUnsent('1').first, isFalse);
    });

    test('stays on the phone if the user signs out meanwhile', () async {
      await choose(beach);
      await sync();
      final signedOut = Completer<void>();
      // Without an account, the server shows no pictures.
      server
        ..pictures.clear()
        ..before = (_) async => signedOut.complete();

      await phone.sync('1', cancelled: signedOut.future);

      expect(await shown(), beach);
    });
  });

  group('of a guest', () {
    setUp(() => choose(beach, as: Guest.id));

    test('goes with them to an account without one', () async {
      await phone.moveGuestPicture('1', replaces: false);
      expect(await shown(to: Guest.id), isNull);
      expect(await shown(), beach);

      await sync();
      expect(server.pictures['1']!.bytes, beach);
    });

    test('replaces the one of the account', () async {
      server.put('1', forest);
      await choose(forest);
      await phone.moveGuestPicture('1', replaces: true);
      expect(await shown(to: Guest.id), isNull);

      await sync();

      expect(await shown(), beach);
      expect(server.pictures['1']!.bytes, beach);
    });

    test('also if they removed theirs after signing out', () async {
      await choose(forest);
      await sync();
      await phone.copyToGuest('1');
      await phone.remove(Guest.id);

      await phone.moveGuestPicture('1', replaces: true);
      await sync();

      expect(await shown(), isNull);
      expect(server.pictures, isEmpty);
    });

    test('changes nothing if they never had one here', () async {
      server.put('1', forest);
      await phone.remove(Guest.id);
      await phone.moveGuestPicture('1', replaces: true);

      await sync();

      expect(await shown(), forest);
    });

    test('makes way for the one of the account with its backup', () async {
      server.put('1', forest);
      await phone.moveGuestPicture('1', replaces: false);

      await sync();

      expect(await shown(), forest);
      expect(server.pictures['1']!.bytes, forest);
    });

    test('is dropped if that is on this phone already', () async {
      await choose(forest);

      await phone.moveGuestPicture('1', replaces: false);

      expect(await shown(), forest);
      expect(await shown(to: Guest.id), isNull);
    });

    test('takes the place of one that was removed here', () async {
      await choose(forest);
      await sync();
      await phone.remove('1');

      await phone.moveGuestPicture('1', replaces: false);
      await sync();

      expect(await shown(), beach);
      expect(server.pictures['1']!.bytes, beach);
    });

    test('copies the account picture back to guest on sign-out', () async {
      await choose(forest);

      await phone.copyToGuest('1');

      expect(await shown(to: Guest.id), forest);
      expect(await shown(), forest);
    });
  });

  group('when sync is turned on with a picture on both sides,', () {
    // Not chosen in this account, and so only sent if that has none.
    Future<void> haveOneHere() async {
      await choose(beach, as: Guest.id);
      await phone.moveGuestPicture('1', replaces: false);
    }

    test('that of the phone replaces the one of the account', () async {
      server.put('1', forest);
      await haveOneHere();

      await phone.resolve('1', replaces: true);
      await sync();

      expect(await shown(), beach);
      expect(server.pictures['1']!.bytes, beach);
    });

    test('that of the account replaces one that waits here', () async {
      server.put('1', forest);
      await choose(beach);

      await phone.resolve('1', replaces: false);
      await sync();

      expect(await shown(), forest);
      expect(server.pictures['1']!.bytes, forest);
    });

    test('one that was removed here goes, or comes back', () async {
      server.put('1', forest);
      await sync();
      await phone.remove('1');

      await phone.resolve('1', replaces: false);
      await sync();
      expect(await shown(), forest);

      await phone.remove('1');
      await phone.resolve('1', replaces: true);
      await sync();
      expect(await shown(), isNull);
      expect(server.pictures, isEmpty);
    });

    test('the only one stays, whatever the user keeps', () async {
      await choose(beach);
      await phone.resolve('1', replaces: false);
      await sync();
      expect(await shown(), beach);
      expect(server.pictures['1']!.bytes, beach);

      final other = newPhone();
      await other.resolve('1', replaces: true);
      await sync(other);
      expect(await shown(on: other), beach);
      expect(server.pictures['1']!.bytes, beach);
    });
  });
}
