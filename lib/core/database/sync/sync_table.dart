import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';

/// Whom the rows of a table belong to.
enum SyncOwner {
  /// The row says so itself.
  row('owner_id', null),
  meal('meal_id', 'meals'),
  vendor('vendor_id', 'vendors');

  const SyncOwner(this.column, this._table);

  final String column;
  final String? _table;

  /// The owner's ID, for the row called [row] in SQL.
  String sqlFor(String row) => _table == null
      ? '$row.$column'
      : '(SELECT owner_id FROM $_table WHERE id = $row.$column)';
}

/// How one table is synced. Everything else follows from its columns.
class SyncTable {
  const SyncTable(
    this.table, {
    this.owner = SyncOwner.row,
    this.automaticColumn,
    this.automaticInsert = '0',
    this.progressColumn,
  });

  final TableInfo<Table, Object?> table;
  final SyncOwner owner;

  /// Says for each row whether the app made it.
  final String? automaticColumn;

  /// Whether the app made a `NEW` row, in SQL.
  final String automaticInsert;

  /// Moved on by the app itself, unless it was or becomes empty.
  final String? progressColumn;

  String get kind => table.actualTableName;

  List<String> get keyColumns => [
    for (final column in table.$primaryKey) column.name,
  ];

  /// What is sent. The server knows the owner from their sign-in.
  Set<String> get dataColumns => {
    for (final column in table.$columns)
      if (column.name != SyncOwner.row.column) column.name,
  };

  /// The key in one text, for the row called [row] in SQL.
  String keySqlFor(String row) =>
      keyColumns.map((column) => '$row.$column').join(" || '$separator' || ");

  /// Finds a row by the parts of its key.
  String get keyCondition =>
      keyColumns.map((column) => '$column = ?').join(' AND ');

  static List<String> splitKey(String key) => key.split(separator);

  /// Between the parts of a key that has several.
  static const separator = '|';

  /// In SQL, as the milliseconds of `SyncRows.changedAt`.
  static const now = "CAST(unixepoch('subsec') * 1000 AS INTEGER)";
}

extension SyncTables on AppDatabase {
  /// Every table that is synced. Rows come after the ones they refer to.
  List<SyncTable> get syncTables => [
    SyncTable(vendors),
    SyncTable(meals, progressColumn: 'auto_from'),
    SyncTable(mealDays, owner: SyncOwner.meal),
    SyncTable(
      mealMarks,
      owner: SyncOwner.meal,
      automaticColumn: 'is_automatic',
    ),
    SyncTable(markHistory, owner: SyncOwner.meal),
    SyncTable(holidayRules),
    SyncTable(vendorPrices, owner: SyncOwner.vendor),
    SyncTable(
      paymentTermsTable,
      owner: SyncOwner.vendor,
      progressColumn: 'fixed_from',
    ),
    SyncTable(pastBillPlans, owner: SyncOwner.vendor),
    SyncTable(
      vendorEntries,
      owner: SyncOwner.vendor,
      automaticInsert: "NEW.kind = 'fixed'",
    ),
  ];
}
