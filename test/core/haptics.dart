import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// The haptics that the phone plays from now on, such as `lightImpact`.
List<String> recordHaptics(WidgetTester tester) {
  final played = <String>[];
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
    if (call.method == 'HapticFeedback.vibrate') {
      played.add('${call.arguments}'.split('.').last);
    }
    return null;
  });
  addTearDown(
    () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
  );
  return played;
}
