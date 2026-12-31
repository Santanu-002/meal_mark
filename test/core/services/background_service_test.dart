import 'dart:isolate';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:workmanager/workmanager.dart';

import 'package:meal_mark/core/services/background/background_service.dart';

class MockWorkmanager extends Mock implements Workmanager {}

void _entry() {}

void main() {
  late MockWorkmanager workmanager;
  late BackgroundService service;

  setUp(() {
    workmanager = MockWorkmanager();
    service = BackgroundService(workmanager);
    when(() => workmanager.initialize(any())).thenAnswer((_) async {});
    IsolateNameServer.removePortNameMapping('com.mealmark.app.job');
  });

  setUpAll(() => registerFallbackValue(_entry));

  test('the job works itself if there is no app', () async {
    expect(await BackgroundService.askApp(), isNull);
  });

  test('the job works itself if the app has died', () async {
    final port = ReceivePort()..close();
    IsolateNameServer.registerPortWithName(
      port.sendPort,
      'com.mealmark.app.job',
    );

    expect(
      await BackgroundService.askApp(
        answerTime: const Duration(milliseconds: 50),
      ),
      isNull,
    );
  });

  for (final isDone in [true, false]) {
    test('the app does the job, and answers $isDone', () async {
      await service.init(_entry);
      service.requests.listen((answer) async {
        // Longer than it may take to answer at all.
        await Future<void>.delayed(const Duration(milliseconds: 100));
        answer(isDone);
      });

      expect(
        await BackgroundService.askApp(
          answerTime: const Duration(milliseconds: 50),
        ),
        isDone,
      );
    });
  }

  test('an app that starts again takes over from the one before', () async {
    await BackgroundService(workmanager).init(_entry);
    await service.init(_entry);
    service.requests.listen((answer) => answer(true));

    expect(await BackgroundService.askApp(), isTrue);
  });
}
