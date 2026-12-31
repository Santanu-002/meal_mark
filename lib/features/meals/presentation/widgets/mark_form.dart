import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_detail_fields.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_status_buttons.dart';
import 'package:meal_mark/features/meals/presentation/widgets/reason_picker.dart';

/// Changes the mark of [dayMeal], or the reason of its last change. It saves
/// only with its button, which closes the sheet.
class MarkForm extends ConsumerStatefulWidget {
  const MarkForm(this.dayMeal, {required this.history, super.key});

  final DayMeal dayMeal;

  /// Newest first.
  final List<MarkChange> history;

  @override
  ConsumerState<MarkForm> createState() => _MarkFormState();
}

class _MarkFormState extends ConsumerState<MarkForm> {
  static const Reason _noReason = (reason: null, note: null);

  /// What the user changed. Null while it is as saved.
  MealMark? _changedMark;
  Reason? _changedReason;

  DayMeal get _dayMeal => widget.dayMeal;
  MealMark get _savedMark => _dayMeal.toMark(_dayMeal.status);
  MealMark get _mark => _changedMark ?? _savedMark;
  bool get _isMarkChanged => _mark != _savedMark;

  MarkChange? get _latest => widget.history.firstOrNull;

  /// A new change starts without a reason.
  Reason get _savedReason => switch (_latest) {
    final latest? when !_isMarkChanged => (
      reason: latest.reason,
      note: latest.note,
    ),
    _ => _noReason,
  };
  Reason get _reason => _changedReason ?? _savedReason;

  bool get _canSave => _isMarkChanged || _reason != _savedReason;

  /// Whether the meal is expected, so that its details matter.
  bool get _hasDetails => switch (_mark.status) {
    MarkStatus.eaten || MarkStatus.planned => true,
    MarkStatus.cleared =>
      _dayMeal.state == DayMealState.upcoming && !_dayMeal.isPlanned,
    _ => false,
  };

  /// The first time a meal is eaten needs no reason, and neither does a plan.
  bool get _asksReason {
    if (!_isMarkChanged && _latest == null) return false;
    final before = _isMarkChanged ? widget.history : widget.history.skip(1);
    return switch (_mark.status) {
      MarkStatus.planned => false,
      MarkStatus.eaten => before.any(
        (change) => change.mark.status != MarkStatus.planned,
      ),
      _ => true,
    };
  }

  void _changeMark(MealMark mark) => setState(() => _changedMark = mark);

  void _changeStatus(MarkStatus status) => setState(() {
    _changedMark = status == MarkStatus.cleared
        ? _dayMeal.toMark(status)
        : _mark.copyWith(
            status: status,
            isCharged: status == MarkStatus.skipped && _savedMark.isCharged,
          );
    // Each status has its own reasons.
    _changedReason = null;
  });

  void _save() {
    final notifier = ref.read(markProvider.notifier);
    final (:reason, :note) = _asksReason ? _reason : _noReason;
    _isMarkChanged
        ? notifier.save(_mark, reason: reason, note: note).ignore()
        : notifier.saveReason(_latest!.id, reason, note: note).ignore();
    context.navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final mark = _mark;
    final usualPrice = switch (mark.vendorId) {
      final vendorId? =>
        ref
            .watch(priceListProvider)
            .find(vendorId: vendorId, mealId: mark.mealId, date: mark.date)
            ?.pricePaise,
      null => null,
    };

    return Form(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          SidePadding(
            child: MarkStatusButtons(
              _dayMeal,
              selected: mark.status,
              onChanged: _changeStatus,
            ),
          ),
          if (_hasDetails)
            SidePadding(
              child: MarkDetailFields(
                mark,
                usualPrice: usualPrice,
                onChanged: _changeMark,
              ),
            ),
          // Without a price, or with a fixed amount, it would change nothing.
          if (mark.status == MarkStatus.skipped && (usualPrice ?? 0) > 0)
            AppSwitchField(
              label: MealsStrings.stillCharged,
              help: MealsStrings.stillChargedHelp,
              value: mark.isCharged,
              onChanged: (isCharged) =>
                  _changeMark(mark.copyWith(isCharged: isCharged)),
            ),
          if (_asksReason)
            SidePadding(
              child: ReasonPicker(
                options: ChangeReason.optionsFor(mark.status),
                value: _reason,
                onChanged: (reason) => setState(() => _changedReason = reason),
              ),
            ),
          SidePadding(
            child: AppButton(
              label: MealsStrings.update,
              onPressed: _canSave ? _save : null,
            ),
          ),
        ],
      ),
    );
  }
}
