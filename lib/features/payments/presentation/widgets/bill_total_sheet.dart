import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/payments/constants/bills_strings.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/bill.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

/// Asks for the vendor's own total of a bill, and adds what is missing to
/// match it.
class BillTotalSheet extends StatefulWidget {
  const BillTotalSheet({
    required this.vendorId,
    required this.bill,
    required this.today,
    required this.onSaved,
    super.key,
  });

  final String vendorId;
  final Bill bill;
  final DateTime today;
  final ValueChanged<VendorEntry> onSaved;

  @override
  State<BillTotalSheet> createState() => _BillTotalSheetState();
}

class _BillTotalSheetState extends State<BillTotalSheet> {
  final _form = GlobalKey<FormState>();
  late bool _isAhead = widget.bill.closing < 0;
  int? _paise;

  /// What the user owes, as the vendor says.
  int? get _total => switch (_paise) {
    final paise? => _isAhead ? -paise : paise,
    null => null,
  };

  void _save() {
    if (!_form.validate()) return;
    final correction = widget.bill.correctionTo(
      _total!,
      vendorId: widget.vendorId,
      today: widget.today,
    );
    if (correction != null) widget.onSaved(correction);
    context.navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final bill = widget.bill;
    final date = bill.isRunning(widget.today) ? widget.today : bill.dates.to;

    return AppSheet(
      title: BillsStrings.totalOn(
        context.localizations.formatShortMonthDay(date),
      ),
      subtitle: BillsStrings.totalHelp,
      children: [
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              AppDropdown(
                label: BillsStrings.direction,
                value: _isAhead,
                options: const [false, true],
                labelOf: (isAhead) =>
                    BillsStrings.directionOf(isAhead: isAhead),
                onChanged: (isAhead) => setState(() => _isAhead = isAhead),
              ),
              AppMoneyField(
                label: PaymentsStrings.amount,
                initialPaise: null,
                canBeZero: true,
                onChanged: (paise) => setState(() => _paise = paise),
              ),
            ],
          ),
        ),
        if (_total case final total?)
          Semantics(
            liveRegion: true,
            child: Text(
              total == bill.closing
                  ? BillsStrings.matches
                  : BillsStrings.willAdd(total - bill.closing),
            ),
          ),
        AppButton(label: AppStrings.save, onPressed: _save),
      ],
    );
  }
}
