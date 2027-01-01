import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';

/// Lets the user choose a `dateOnly` date between [firstDate] and [lastDate].
/// Opens on [value], or on today if that can be picked.
Future<DateTime?> pickDate(
  BuildContext context, {
  required DateTime? value,
  required DateTime firstDate,
  required DateTime lastDate,
}) async {
  final wanted = value ?? DateTime.now().dateOnly;
  final date = await showDatePicker(
    context: context,
    initialDate: wanted.isBefore(firstDate)
        ? firstDate
        : wanted.isAfter(lastDate)
        ? lastDate
        : wanted,
    firstDate: firstDate,
    lastDate: lastDate,
  );
  return date?.dateOnly;
}
