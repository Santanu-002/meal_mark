import 'dart:math';

import 'phone.dart';

/// Changes random rows of every synced table, as the app might.
class RandomChanges {
  RandomChanges(this._phone, this._random, {required this.name});

  final Phone _phone;
  final Random _random;

  /// Keeps new IDs different from another phone's.
  final String name;
  var _count = 0;

  int _upTo(int max) => _random.nextInt(max);

  String get _newId => '$name-${_count++}';

  String get _date => '2027-01-${10 + _upTo(8)}';

  /// The vendor and meal that the other changes are about.
  Future<void> addBasics() async {
    await _phone.run(
      'INSERT INTO vendors (id, owner_id, name, color, icon) '
      "VALUES ('v', 'asha', 'Sharma', 'teal', 'store')",
    );
    await _phone.run(
      'INSERT INTO meals (id, owner_id, name, icon, position, half_plates, '
      'starts_on, is_blank_not_taken, auto_from) '
      "VALUES ('m', 'asha', 'Lunch', 'lunch', 0, 2, '2027-01-01', 0, 1)",
    );
    await _phone.run(
      "INSERT INTO meal_days (meal_id, weekday, is_off) VALUES ('m', 1, 0)",
    );
    await _phone.run(
      'INSERT INTO payment_terms (vendor_id, charging, pays_in_advance, cycle, '
      'bill_from, cycle_days, count_from, fixed_from) VALUES '
      "('v', 'fixed', 0, 'monthly', '2027-01-01', 15, '2027-01-01', '2027-01-01')",
    );
  }

  /// Does nothing on a phone that has not got the basics yet.
  Future<void> makeOne() async {
    final meals = await _phone.database.select(_phone.database.meals).get();
    if (meals.isEmpty) return;

    final (sql, arguments) = _changes[_upTo(_changes.length)]();
    await _phone.run(sql, arguments);
  }

  late final List<(String, List<Object?>) Function()> _changes = [
    () => ('UPDATE vendors SET name = ?', ['Vendor ${_upTo(9)}']),
    () => ('UPDATE meals SET name = ?', ['Meal ${_upTo(9)}']),
    () => ('UPDATE meals SET auto_from = auto_from + 100', []),
    () => ('UPDATE meal_days SET minute = ?', [_upTo(1440)]),
    () => (
      'INSERT INTO meal_marks (meal_id, date, status, half_plates, is_automatic) '
          "VALUES ('m', ?, ?, ?, ?) ON CONFLICT DO UPDATE SET status = "
          'excluded.status, is_automatic = excluded.is_automatic',
      [
        _date,
        ['eaten', 'skipped', 'cleared'][_upTo(3)],
        1 + _upTo(4),
        _upTo(2),
      ],
    ),
    () => ('DELETE FROM meal_marks WHERE date = ?', [_date]),
    () => (
      'INSERT INTO mark_history (id, meal_id, date, changed_at, status, half_plates) '
          "VALUES (?, 'm', ?, ?, 'eaten', 2)",
      [_newId, _date, _upTo(1000)],
    ),
    () => ("UPDATE mark_history SET reason = 'away'", []),
    () => (
      "INSERT INTO holiday_rules (id, owner_id, meal_id, dates) VALUES (?, 'asha', 'm', ?)",
      [_newId, '{"runtimeType":"range","from":"2028-01-01"}'],
    ),
    () => (
      'DELETE FROM holiday_rules WHERE id IN (SELECT id FROM holiday_rules LIMIT 1)',
      [],
    ),
    () => (
      'INSERT INTO vendor_prices (id, vendor_id, starts_on, price_paise) '
          "VALUES (?, 'v', ?, ?)",
      [_newId, _date, _upTo(9000)],
    ),
    () => ('UPDATE payment_terms SET fixed_from = ?', [_date]),
    () => ('UPDATE payment_terms SET cycle_days = ?', [1 + _upTo(30)]),
    () => (
      'INSERT INTO past_bill_plans (vendor_id, until, cycle, bill_from, cycle_days) '
          "VALUES ('v', ?, 'weekly', '2027-01-01', 7) ON CONFLICT DO NOTHING",
      [_date],
    ),
    () => ('DELETE FROM past_bill_plans WHERE until = ?', [_date]),
    // The same ID on every phone, as for a fixed amount.
    () => (
      'INSERT INTO vendor_entries (id, vendor_id, kind, amount_paise, date) '
          "VALUES (?, 'v', 'fixed', 300, '2027-01-01') ON CONFLICT DO UPDATE SET amount_paise = 300",
      ['fixed-${_upTo(3)}'],
    ),
    () => ('UPDATE vendor_entries SET amount_paise = ?', [_upTo(500)]),
    () => ('DELETE FROM vendor_entries WHERE id = ?', ['fixed-${_upTo(3)}']),
  ];
}
