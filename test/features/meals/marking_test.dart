import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';

void main() {
  final yesterday = DateTime(2026, 12, 30, 9);
  final now = DateTime(2026, 12, 31, 9);
  final byHand = Meal(
    id: 'lunch',
    name: 'Lunch',
    icon: MealIcon.lunch,
    startsOn: DateTime.utc(2026),
  );
  final automatic = byHand
      .markedFrom(yesterday)
      .copyWith(autoDelay: 60, notifiesWhenMarked: true);

  group('the usual marking', () {
    test('is what most meals do', () {
      expect(
        Marking.usualOf([automatic, automatic, byHand]),
        const Marking(isAutomatic: true, autoDelay: 60, notifies: true),
      );
      expect(Marking.usualOf([automatic, byHand, byHand]).isAutomatic, isFalse);
    });

    test('takes the delay only from meals that are marked that way', () {
      final others = [
        for (final delay in [60, 0, 0]) byHand.copyWith(autoDelay: delay),
      ];
      expect(
        Marking.usualOf([automatic, automatic, automatic, ...others]).autoDelay,
        60,
      );
    });

    test('is by hand without any meals', () {
      expect(Marking.usualOf([]).isAutomatic, isFalse);
    });
  });

  group('meals differ', () {
    test('if only some are automatic, or at other times after the meal', () {
      expect(Marking.differs([automatic, byHand]), isTrue);
      expect(
        Marking.differs([automatic, automatic.copyWith(autoDelay: 0)]),
        isTrue,
      );
    });

    test('not by a delay that is not used', () {
      expect(Marking.differs([automatic, automatic]), isFalse);
      expect(Marking.differs([byHand, byHand.copyWith(autoDelay: 0)]), isFalse);
      expect(Marking.differs([]), isFalse);
    });
  });

  group('applying it', () {
    const marking = Marking(isAutomatic: true, autoDelay: 15, notifies: true);

    test('starts a meal by hand now, with a time', () {
      final meal = marking.applyTo(byHand, now);
      expect(meal.autoFrom, now);
      expect(meal.times.values.toSet(), {MealIcon.lunch.usualMinute});
      expect(meal.autoDelay, 15);
      expect(meal.notifiesWhenMarked, isTrue);
    });

    test('goes on with a meal that is automatic already', () {
      expect(marking.applyTo(automatic, now).autoFrom, yesterday);
    });

    test('stops one, and remembers the rest for later', () {
      final meal = marking.copyWith(isAutomatic: false).applyTo(automatic, now);
      expect(meal, automatic.copyWith(autoFrom: null));
    });
  });

  group('another icon', () {
    test('suggests its own time to an automatic meal', () {
      final dinner = automatic.withIcon(MealIcon.dinner);
      expect(dinner.icon, MealIcon.dinner);
      expect(dinner.times.values.toSet(), {MealIcon.dinner.usualMinute});
    });

    test('keeps the times the user chose', () {
      final early = automatic.withTimes({1: 12 * 60});
      expect(early.withIcon(MealIcon.dinner).times, {1: 12 * 60});
    });

    test('suggests no time to a meal that needs none', () {
      final dinner = byHand.withIcon(MealIcon.dinner);
      expect(dinner.times.values.toSet(), {null});
    });
  });
}
