import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/domain/payment_start.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/survey/domain/entities/survey_draft.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_di_providers.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

final surveyProvider =
    NotifierProvider.autoDispose<SurveyNotifier, SurveyDraft>(
      SurveyNotifier.new,
    );

/// The survey's answers. Each change is saved as a draft, and [finish] turns
/// the draft into real meals.
class SurveyNotifier extends Notifier<SurveyDraft> {
  @override
  SurveyDraft build() {
    final ownerId = ref.watch(ownerIdProvider);
    if (ownerId == null) return const SurveyDraft();

    final repository = ref.watch(surveyRepositoryProvider);
    listenSelf((previous, next) {
      if (previous != null) repository.saveDraft(ownerId, next).ignore();
    });
    final saved = repository.getDraft(ownerId);
    // The app is used from the day the survey is finished.
    final today = ref.read(todayProvider);
    final draft = saved?.copyWith(
      asksSync: ownerId != Guest.id,
      payments: [
        for (final setup in saved.payments) setup.copyWith(countFrom: today),
      ],
    );
    // Only read, so that saving the name does not start again.
    final isRegistered = ref.read(profileProvider).value?.isRegistered ?? false;
    final isNewGuest = draft == null && ownerId == Guest.id;
    final started = draft ?? SurveyDraft(asksSync: ownerId != Guest.id);
    return isRegistered && !isNewGuest
        ? started
        : started.copyWith(step: SurveyStep.name, asksName: true);
  }

  void goTo(SurveyStep step) => state = state.copyWith(step: step);

  /// Goes to the next question that applies.
  void goOn() => _move(1);

  /// Goes to the question before, or from the first to the welcome page, for
  /// those who want to sign in after all, or with another account.
  void goBack() => state.isFirstStep
      ? ref.read(authProvider.notifier).startOver(from: AuthSource.survey)
      : _move(-1);

  void _move(int count) =>
      goTo(state.steps[state.steps.indexOf(state.step) + count]);

  /// Saves the name straight away, as it does not need the other answers.
  Future<void> saveName(String name) async {
    await ref.read(profileSyncProvider.notifier).saveName(name);
    if (ref.mounted) goOn();
  }

  void setMarking(Marking marking) {
    state = state.copyWith(
      isAutomatic: marking.isAutomatic,
      autoDelay: marking.autoDelay,
      notifiesWhenMarked: marking.notifies,
    );
    setMeals(state.meals);
  }

  void setMarksAlike({required bool marksAlike}) {
    state = state.copyWith(marksAlike: marksAlike);
    setMeals(state.meals);
  }

  void setMarkingOf(Meal meal, Marking marking) {
    state = state.copyWith(markings: {...state.markings, meal.id: marking});
    setMeals(state.meals);
  }

  /// Notifies the user of every meal that is marked automatically.
  void turnOnNotifications() => state = state.copyWith(
    notifiesWhenMarked: true,
    markings: {
      for (final MapEntry(key: mealId, value: marking)
          in state.markings.entries)
        mealId: marking.copyWith(notifies: true),
    },
  );

  void setSyncs({required bool syncs}) => state = state.copyWith(syncs: syncs);

  void setTracksPayments({required bool tracksPayments}) =>
      state = state.copyWith(tracksPayments: tracksPayments);

  void savePayment(PaymentSetup setup) => state = state.copyWith(
    payments: _upsert(state.payments, setup, (setup) => setup.vendorId),
  );

  void removePayment(String vendorId) => state = state.copyWith(
    payments: state.payments
        .whereNot((setup) => setup.vendorId == vendorId)
        .toList(),
  );

  void saveRule(HolidayRule rule) => state = state.copyWith(
    rules: _upsert(state.rules, rule, (rule) => rule.id),
  );

  void removeRule(String ruleId) => _removeRules((rule) => rule.id == ruleId);

  void _removeRules(bool Function(HolidayRule rule) test) =>
      state = state.copyWith(rules: state.rules.whereNot(test).toList());

  void saveMeal(Meal meal) =>
      setMeals(_upsert(state.meals, meal, (meal) => meal.id));

  /// Automatic marking needs times.
  void setMeals(List<Meal> meals) {
    final draft = state.copyWith(meals: meals);
    state = draft.copyWith(
      meals: [
        for (final meal in meals)
          draft.markingOf(meal).isAutomatic ? meal.withUsualTimes() : meal,
      ],
    );
  }

  void removeMeal(String mealId) {
    _removeRules((rule) => rule.mealId == mealId);
    setMeals([
      for (final meal in state.meals)
        if (meal.id != mealId) meal,
    ]);
  }

  /// Saves [vendor] together with the [meals] it changes.
  void saveVendor(Vendor vendor, List<Meal> meals) => state = state.copyWith(
    vendors: _upsert(state.vendors, vendor, (vendor) => vendor.id),
    meals: meals.fold(
      state.meals,
      (all, meal) => _upsert(all, meal, (meal) => meal.id),
    ),
  );

  void removeVendor(String vendorId) {
    _removeRules((rule) => rule.vendorId == vendorId);
    removePayment(vendorId);
    state = state.copyWith(
      vendors: [
        for (final vendor in state.vendors)
          if (vendor.id != vendorId) vendor,
      ],
      meals: [for (final meal in state.meals) meal.withoutVendor(vendorId)],
    );
  }

  Future<void>? _finishing;

  /// Saves everything once, however often the user taps. The router then opens
  /// home, as there are meals.
  Future<void> finish() =>
      _finishing ??= _save().whenComplete(() => _finishing = null);

  Future<void> _save() async {
    final ownerId = ref.read(ownerIdProvider)!;
    final repository = ref.read(surveyRepositoryProvider);
    final today = ref.read(todayProvider);
    final now = DateTime.now();
    final startOfToday = DateTime(now.year, now.month, now.day);
    final settings = ref.read(mealSettingsProvider);
    final settingsNotifier = ref.read(mealSettingsProvider.notifier);
    final paymentNotifier = ref.read(paymentProvider.notifier);
    final SurveyDraft(:tracksPayments, :payments, :vendors, :asksSync, :syncs) =
        state;
    // Meals that are paid for also count if they were earlier today.
    final paidVendorIds = {
      if (tracksPayments)
        for (final setup in payments)
          if (setup.paysFor(today)) setup.vendorId,
    };
    final meals = [
      for (final meal in state.meals)
        state
            .markingOf(meal)
            .applyTo(
              meal,
              paidVendorIds.contains(meal.dayOn(today).vendorId)
                  ? startOfToday
                  : now,
            )
            .copyWith(startsOn: today),
    ];
    final rules = state.steps.contains(SurveyStep.daysOff)
        ? state.rules
        : const <HolidayRule>[];
    // First, so that everything saved below is noted for the first sync.
    if (asksSync) {
      await ref.read(syncSettingsProvider.notifier).saveAnswer(syncs: syncs);
    }
    final isSaved = await ref
        .read(mealEditorProvider.notifier)
        .saveSetup(meals: meals, vendors: vendors, rules: rules);
    if (!isSaved) return;
    final hasPayments = tracksPayments && payments.isNotEmpty;
    // If they cannot be saved, home offers to set them up again.
    final arePaymentsSaved =
        hasPayments &&
        await paymentNotifier.start([
          for (final setup in payments)
            PaymentStart(setup, meals: meals, rules: rules, today: today),
        ]);
    await repository.removeDraft(ownerId);
    await settingsNotifier.save(
      settings.copyWith(
        hasChosenMarking: true,
        hasChosenPayments:
            arePaymentsSaved || vendors.isNotEmpty && !tracksPayments,
      ),
    );
  }

  static List<T> _upsert<T>(
    List<T> items,
    T item,
    String Function(T item) idOf,
  ) {
    final index = items.indexWhere((other) => idOf(other) == idOf(item));
    return index < 0 ? [...items, item] : ([...items]..[index] = item);
  }
}
