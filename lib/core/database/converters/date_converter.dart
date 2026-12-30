import 'package:drift/drift.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';

/// Stores a calendar date as `2026-01-31`, with no time or time zone.
class DateConverter extends TypeConverter<DateTime, String> {
  const DateConverter();

  @override
  DateTime fromSql(String fromDb) => parseIsoDate(fromDb);

  @override
  String toSql(DateTime value) => value.isoDate;
}
