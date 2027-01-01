import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/features/home/domain/entities/day_part.dart';
import 'package:meal_mark/features/home/presentation/providers/greeting_provider.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';

void main() {
  DateTime at(int hour, [int minute = 0]) =>
      DateTime(2026, 12, 31, hour, minute);

  test('the part of the day changes at its start', () {
    expect(DayPart.at(at(3, 59)), DayPart.evening);
    expect(DayPart.at(at(4)), DayPart.morning);
    expect(DayPart.at(at(11, 59)), DayPart.morning);
    expect(DayPart.at(at(12)), DayPart.afternoon);
    expect(DayPart.at(at(17)), DayPart.evening);
    expect(DayPart.at(at(23)), DayPart.evening);
  });

  test('knows when the next part starts, also after midnight', () {
    expect(DayPart.nextStartAfter(at(0, 30)), at(4));
    expect(DayPart.nextStartAfter(at(4)), at(12));
    expect(DayPart.nextStartAfter(at(16, 59)), at(17));
    expect(DayPart.nextStartAfter(at(17)), DateTime(2027, 1, 1, 4));
  });

  group('greets', () {
    Future<String> greeting(Profile? profile) async {
      final container = ProviderContainer.test(
        overrides: [
          dayPartProvider.overrideWithValue(DayPart.morning),
          profileProvider.overrideWith((ref) => Stream.value(profile)),
        ],
      );
      container.listen(greetingProvider, (_, _) {});
      await container.read(profileProvider.future);
      return container.read(greetingProvider);
    }

    test('by the first name', () async {
      const profile = Profile(id: 'a', displayName: 'Asha Rao');
      expect(await greeting(profile), 'Morning, Asha');
    });

    test('without a name, if there is none yet', () async {
      expect(await greeting(null), 'Good morning');
      expect(await greeting(const Profile(id: 'a')), 'Good morning');
    });
  });
}
