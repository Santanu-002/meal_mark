import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/money_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

/// What was paid, charged or given back, newest first.
class EntryList extends StatelessWidget {
  const EntryList({required this.entries, required this.onOpen, super.key});

  final List<VendorEntry> entries;
  final ValueChanged<VendorEntry> onOpen;

  @override
  Widget build(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text(PaymentsStrings.entries, style: context.textTheme.titleLarge),
        if (entries.isEmpty) const Text(PaymentsStrings.noEntries),
        for (final entry in entries)
          AppCardTile(
            key: ValueKey(entry.id),
            title: PaymentsStrings.kindOf(entry.kind),
            subtitle: Text(
              [
                localizations.formatShortDate(entry.date),
                if (entry.useFrom case final date?)
                  PaymentsStrings.forMealsFrom(
                    localizations.formatShortDate(date),
                  ),
                ?entry.note,
              ].join(' · '),
            ),
            trailing: Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: Text(
                entry.amountPaise.asRupees,
                style: context.textTheme.titleMedium,
              ),
            ),
            onTap: () => onOpen(entry),
          ),
      ],
    );
  }
}
