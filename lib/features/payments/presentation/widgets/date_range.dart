import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';

extension DateRangeText on MaterialLocalizations {
  /// Such as `Jan 1 – Jan 31, 2027`.
  String formatRange(DateRange dates) =>
      '${formatShortMonthDay(dates.from)} – ${formatShortDate(dates.to)}';
}
