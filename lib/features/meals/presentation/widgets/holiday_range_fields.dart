import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/days_off_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/presentation/widgets/holiday_date_field.dart';

/// Picks the first and last day off, or no last day.
class HolidayRangeFields extends StatefulWidget {
  const HolidayRangeFields({
    required this.range,
    required this.onChanged,
    super.key,
  });

  /// Null for a new one, which starts without dates.
  final HolidayRange? range;

  /// Gets null while a date is missing.
  final ValueChanged<HolidayDates?> onChanged;

  @override
  State<HolidayRangeFields> createState() => _HolidayRangeFieldsState();
}

class _HolidayRangeFieldsState extends State<HolidayRangeFields> {
  late DateTime? _from = widget.range?.from;
  late DateTime? _to = widget.range?.to;
  late bool _hasNoEnd = widget.range != null && _to == null;

  void _change(VoidCallback change) {
    setState(change);
    widget.onChanged(switch ((_from, _to)) {
      (final from?, _) when _hasNoEnd => HolidayDates.range(from: from),
      (final from?, final to?) => HolidayDates.range(from: from, to: to),
      _ => null,
    });
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.md,
    children: [
      SidePadding(
        child: SideBySide(
          first: HolidayDateField(
            label: DaysOffStrings.from,
            value: _from,
            onChanged: (from) => _change(() {
              _from = from;
              if (_to?.isBefore(from) ?? false) _to = null;
            }),
          ),
          second: HolidayDateField(
            label: DaysOffStrings.to,
            value: _hasNoEnd ? null : _to,
            firstDate: _from,
            isEnabled: !_hasNoEnd,
            onChanged: (to) => _change(() => _to = to),
          ),
        ),
      ),
      AppSwitchField(
        label: DaysOffStrings.noEnd,
        value: _hasNoEnd,
        onChanged: (hasNoEnd) => _change(() => _hasNoEnd = hasNoEnd),
      ),
    ],
  );
}
