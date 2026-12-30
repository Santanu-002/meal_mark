import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/week_times.dart';

void main() {
  const eight = 8 * 60;
  const nine = 9 * 60;
  final lunch = Meal(
    id: 'lunch',
    name: 'Lunch',
    icon: MealIcon.lunch,
    startsOn: DateTime.utc(2026),
  );

  test('a new meal suggests every day at its usual time', () {
    expect(lunch.openTimes, {
      for (var day = 1; day <= 7; day++) day: MealIcon.lunch.usualMinute,
    });
  });

  test('a vendor can provide some days, one at another time', () {
    final meal = lunch.withTimesFrom('a', {1: eight, 3: eight, 5: nine});

    expect(meal.timesFrom('a'), {1: eight, 3: eight, 5: nine});
    expect(meal.times, meal.timesFrom('a'));
    expect(meal.times.usualMinute, eight);
  });

  test('a second vendor is offered the days left, and can take others', () {
    final first = lunch.withTimesFrom('a', {1: eight, 3: eight, 5: eight});
    expect(first.openTimes.keys, [2, 4, 6, 7]);

    final both = first.withTimesFrom('b', {2: nine, 3: nine});
    expect(both.timesFrom('a'), {1: eight, 5: eight});
    expect(both.timesFrom('b'), {2: nine, 3: nine});
    expect(both.usualVendorId, isNotNull);
  });

  test('saving a vendor again keeps days cooked at home', () {
    final meal = lunch.withTimesFrom('a', {1: eight}).withTimes({
      1: eight,
      2: nine,
    });

    expect(meal.timesFrom('a'), {1: eight});
    expect(meal.withTimesFrom('a', {1: eight}), meal);
  });

  test('without its last vendor, a meal is taken every day', () {
    final meal = lunch.withTimesFrom('a', {1: eight});

    expect(meal.withTimesFrom('a', {}).times.keys, [1, 2, 3, 4, 5, 6, 7]);
    expect(lunch.withoutVendor('a'), lunch);
  });

  test('another usual vendor leaves the days of others alone', () {
    final meal = lunch
        .withTimesFrom('a', {1: eight, 2: eight, 3: eight})
        .withTimesFrom('b', {4: nine})
        .withVendor('c');

    expect(meal.timesFrom('c').keys, [1, 2, 3]);
    expect(meal.timesFrom('b'), {4: nine});
  });
}
