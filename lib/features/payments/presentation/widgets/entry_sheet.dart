import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/presentation/widgets/edit_actions.dart';
import 'package:meal_mark/features/payments/constants/payment_strings.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

/// Adds a payment or something else that changes what a vendor is owed, or
/// edits [entry].
class EntrySheet extends StatefulWidget {
  const EntrySheet({
    required this.vendorId,
    required this.kinds,
    required this.today,
    required this.unpaidBefore,
    required this.onSaved,
    required this.onRemoved,
    this.entry,
    super.key,
  });

  final String vendorId;

  /// What it can be. The first is chosen.
  final List<EntryKind> kinds;
  final DateTime today;

  /// What is still due for the days before a date.
  final int Function(DateTime date) unpaidBefore;

  /// Gets two entries if part of a payment is for an earlier due.
  final ValueChanged<List<VendorEntry>> onSaved;
  final ValueChanged<VendorEntry> onRemoved;
  final VendorEntry? entry;

  @override
  State<EntrySheet> createState() => _EntrySheetState();
}

class _EntrySheetState extends State<EntrySheet> {
  final _form = GlobalKey<FormState>();
  late final _note = TextEditingController(text: widget.entry?.note);
  late VendorEntry _entry =
      widget.entry ??
      VendorEntry(
        id: const Uuid().v4(),
        vendorId: widget.vendorId,
        kind: widget.kinds.first,
        amountPaise: 0,
        date: widget.today,
      );
  late bool _isForLater = _entry.useFrom != null;
  bool _clearsDue = true;

  /// An earlier due that this new payment would leave open.
  int get _due => switch (_entry.useFrom) {
    final date? when widget.entry == null && _isForLater => widget.unpaidBefore(
      date,
    ),
    _ => 0,
  };

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _change(VendorEntry entry) => setState(() => _entry = entry);

  bool _save() {
    if (!_form.validate()) return false;
    final note = _note.text.trim();
    final entry = _entry.copyWith(
      note: note.isEmpty ? null : note,
      useFrom: _isForLater ? _entry.useFrom : null,
    );
    widget.onSaved(_due > 0 && _clearsDue ? entry.clearing(_due) : [entry]);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final entry = widget.entry;
    final kind = _entry.kind;
    final earliest = widget.today.monthAfter(-12);

    return AppSheet(
      title: entry == null && kind == EntryKind.payment
          ? PaymentStrings.addPayment
          : entry == null
          ? PaymentStrings.addOther
          : PaymentStrings.kindOf(kind),
      hasSidePadding: false,
      children: [
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              if (widget.kinds.length > 1)
                SidePadding(
                  child: AppDropdown(
                    label: PaymentStrings.kind,
                    value: kind,
                    options: widget.kinds,
                    labelOf: PaymentStrings.kindOf,
                    onChanged: (kind) => _change(_entry.copyWith(kind: kind)),
                  ),
                ),
              SidePadding(
                child: SideBySide(
                  first: AppMoneyField(
                    label: PaymentStrings.amount,
                    initialPaise: entry?.amountPaise,
                    onChanged: (paise) =>
                        _change(_entry.copyWith(amountPaise: paise ?? 0)),
                  ),
                  second: AppDateField(
                    label: kind == EntryKind.payment
                        ? PaymentStrings.paidOn
                        : PaymentStrings.date,
                    value: _entry.date,
                    firstDate: _entry.date.isBefore(earliest)
                        ? _entry.date
                        : earliest,
                    lastDate: widget.today,
                    onChanged: (date) => _change(_entry.copyWith(date: date)),
                  ),
                ),
              ),
              SidePadding(
                child: AppTextField(
                  label: PaymentStrings.note,
                  hint: PaymentStrings.noteHintOf(kind),
                  controller: _note,
                  maxLength: VendorEntry.maxNoteLength,
                ),
              ),
              if (kind == EntryKind.payment)
                AppSwitchField(
                  label: PaymentStrings.forLater,
                  help: PaymentStrings.forLaterHelp,
                  value: _isForLater,
                  onChanged: (value) => setState(() => _isForLater = value),
                ),
              if (_isForLater)
                SidePadding(
                  child: AppDateField(
                    label: PaymentStrings.useFrom,
                    value: _entry.useFrom,
                    firstDate: earliest,
                    lastDate: widget.today.monthAfter(12),
                    validator: AppDateField.required,
                    onChanged: (date) =>
                        _change(_entry.copyWith(useFrom: date)),
                  ),
                ),
              if (_due > 0)
                AppSwitchField(
                  label: PaymentStrings.clearFirst(_due),
                  value: _clearsDue,
                  onChanged: (value) => setState(() => _clearsDue = value),
                ),
            ],
          ),
        ),
        SidePadding(
          child: EditActions(
            onSave: _save,
            onRemove: entry == null ? null : () => widget.onRemoved(entry),
            removeTitle: PaymentStrings.removeEntryTitle,
            removeMessage: PaymentStrings.removeEntryMessage,
          ),
        ),
      ],
    );
  }
}
