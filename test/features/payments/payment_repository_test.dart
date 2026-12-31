import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/data/datasources/guest_meals_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/price_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/meals/domain/price_list.dart';
import 'package:meal_mark/features/payments/data/datasources/payment_local_datasource.dart';
import 'package:meal_mark/features/payments/data/models/payment_setup_model.dart';
import 'package:meal_mark/features/payments/data/repositories/payment_repository_impl.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

void main() {
  final january = DateTime.utc(2026);
  final march5 = DateTime.utc(2026, 3, 5);
  final perPlate = PaymentSetup(
    vendorId: 'sharma',
    countFrom: january,
    billFrom: january,
    pricePaise: 8000,
    paid: PaidAnswer.paid,
    paidPaise: 300000,
    paidOn: january,
    useFrom: january,
  );
  final fixed = perPlate.copyWith(
    charging: Charging.fixed,
    pricePaise: 250000,
    paid: PaidAnswer.after,
  );
  late AppDatabase database;
  late PaymentRepositoryImpl payments;
  late MealLocalDataSource meals;

  setUp(() async {
    database = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        closeStreamsSynchronously: true,
      ),
    );
    addTearDown(database.close);
    payments = PaymentRepositoryImpl(PaymentLocalDataSource(database));
    meals = MealLocalDataSource(database);
    await meals.saveVendor(
      'me',
      const Vendor(id: 'sharma', name: 'Sharma', color: VendorColor.orange),
    );
  });

  Future<void> save(PaymentSetup setup) async {
    final result = await payments.save(
      terms: [setup.newTerms],
      prices: setup.pricesFrom(setup.countFrom),
      entries: setup.entries,
    );
    expect(result.isRight(), isTrue);
  }

  Future<List<VendorEntry>> entries([String owner = 'me']) =>
      payments.watchEntries(owner).first;

  test('keeps terms, prices and payments of the owner', () async {
    await save(perPlate);

    expect(await payments.watchTerms('me').first, [perPlate.newTerms]);
    expect((await entries()).single.amountPaise, 300000);
    final prices = await PriceLocalDataSource(database).watchPrices('me').first;
    expect(prices.single.pricePaise, 8000);
    expect(await payments.watchTerms('other').first, isEmpty);
    expect(await entries('other'), isEmpty);
  });

  test('forgets everything when payments are no longer tracked', () async {
    await save(perPlate);
    await payments.removeTerms('sharma');

    expect(await payments.watchTerms('me').first, isEmpty);
    expect(await entries(), isEmpty);
    expect(
      await PriceLocalDataSource(database).watchPrices('me').first,
      isEmpty,
    );
  });

  test('clears a value that no longer applies', () async {
    await save(fixed);
    await payments.change(perPlate.changing(fixed.newTerms, january));
    await payments.save(
      entries: [
        VendorEntry(
          id: 'a',
          vendorId: 'sharma',
          kind: EntryKind.payment,
          amountPaise: 100,
          date: january,
          useFrom: march5,
        ),
      ],
    );
    final entry = (await entries()).firstWhere((entry) => entry.id == 'a');
    await payments.save(entries: [entry.copyWith(useFrom: null)]);

    expect((await payments.watchTerms('me').first).single.fixedPaise, isNull);
    expect((await entries()).map((entry) => entry.useFrom), [null, null]);
  });

  test('a new way of charging replaces only later prices', () async {
    await save(perPlate);
    await payments.save(
      prices: [
        for (final startsOn in [march5, DateTime.utc(2026, 5)])
          VendorPrice(
            id: startsOn.isoDate,
            vendorId: 'sharma',
            startsOn: startsOn,
            pricePaise: 9000,
          ),
      ],
    );
    await payments.change(
      fixed.changing(perPlate.newTerms, DateTime.utc(2026, 3, 10)),
    );

    final prices = await PriceLocalDataSource(database).watchPrices('me').first;
    expect(
      [for (final price in prices) (price.startsOn, price.pricePaise)],
      [(DateTime.utc(2026, 4), 0), (march5, 9000), (january, 8000)],
    );
  });

  test('keeps the bill plans from before, until payments stop', () async {
    await save(perPlate);
    var terms = perPlate.newTerms;
    for (final (cycle, today) in [
      (BillCycle.weekly, march5),
      (BillCycle.twiceAMonth, DateTime.utc(2026, 6, 5)),
    ]) {
      final change = PaymentSetup.of(terms)
          .withCycle(cycle, today)
          .changing(terms, today);
      await payments.change(change);
      terms = change.terms;
    }

    expect(terms.pastPlans, hasLength(2));
    expect(await payments.watchTerms('me').first, [terms]);
    await payments.removeTerms('sharma');
    expect(await database.select(database.pastBillPlans).get(), isEmpty);
  });

  test('a new way of charging ends a menu and the price of a meal', () async {
    await save(perPlate);
    final base = VendorPrice(
      id: 'menu',
      vendorId: 'sharma',
      weekday: 1,
      startsOn: march5,
      pricePaise: 12000,
      dish: 'Rajma rice',
    );
    await PriceLocalDataSource(database).savePrices([base]);
    await payments.change(
      fixed.changing(perPlate.newTerms, DateTime.utc(2026, 3, 10)),
    );

    final prices = await PriceLocalDataSource(database).watchPrices('me').first;
    int? priceOn(DateTime date) =>
        PriceList(prices)
            .find(vendorId: 'sharma', mealId: 'lunch', date: date)
            ?.pricePaise;
    expect(priceOn(DateTime.utc(2026, 3, 30)), 12000);
    expect(priceOn(DateTime.utc(2026, 4, 6)), 0);
    expect(prices, contains(base.copyWith(endsOn: DateTime.utc(2026, 3, 31))));
  });

  test('a saved menu replaces the whole one it was, and no price', () async {
    final prices = PriceLocalDataSource(database);
    VendorPrice onDay(String id, int? weekday) => VendorPrice(
      id: id,
      vendorId: 'sharma',
      weekday: weekday,
      startsOn: march5,
      pricePaise: 9000,
    );
    await prices.savePrices([onDay('usual', null)]);
    await prices.savePrices([onDay('mon', 1), onDay('tue', 2)]);
    await prices.savePrices([onDay('wed', 3)]);
    expect((await prices.watchPrices('me').first).map((price) => price.id), {
      'usual',
      'wed',
    });

    // The same menu from another date.
    await prices.savePrices(
      [onDay('wed2', 3).copyWith(startsOn: january)],
      removed: ['wed'],
    );
    expect((await prices.watchPrices('me').first).map((price) => price.id), {
      'usual',
      'wed2',
    });
  });

  group('fixed amounts', () {
    test(
      'are charged once, also when a removed one is checked again',
      () async {
        await save(fixed);
        await payments.chargeFixed('me', march5);
        final charged = await entries();
        expect(charged.map((entry) => entry.date), [
          DateTime.utc(2026, 2, 28),
          DateTime.utc(2026, 1, 31),
        ]);

        await payments.removeEntry(charged.first.id);
        await payments.chargeFixed('me', march5);
        expect(await entries(), [charged.last]);
      },
    );

    test('are not charged again by a form that was open for long', () async {
      await save(fixed);
      final [old] = await payments.watchTerms('me').first;
      await payments.chargeFixed('me', march5);
      await payments.save(terms: [old.copyWith(fixedPaise: 300000)]);
      await payments.chargeFixed('me', march5);

      expect((await entries()).map((entry) => entry.amountPaise), [
        250000,
        250000,
      ]);
    });

    test('skip the time another account was used', () async {
      await save(fixed);
      await GuestMealsLocalDataSource(database).replace(from: 'me', to: '1');
      await payments.chargeFixed('1', DateTime.now().dateOnly);

      expect(await payments.watchTerms('1').first, hasLength(1));
      expect(await entries('1'), isEmpty);
    });

    test('are the only ones that start again with another account', () async {
      await save(perPlate);
      await GuestMealsLocalDataSource(database).replace(from: 'me', to: '1');

      final [terms] = await payments.watchTerms('1').first;
      expect(terms.fixedFrom, perPlate.newTerms.fixedFrom);
    });

    test('stop when the vendor is removed', () async {
      await save(fixed);
      await meals.archiveVendor('sharma');
      await payments.chargeFixed('me', march5);

      expect(await entries(), isEmpty);
    });
  });

  test('a setup survives being saved in a draft', () {
    final model = PaymentSetupModel.fromEntity(perPlate);
    expect(PaymentSetupModel.fromJson(model.toJson()).toEntity(), perPlate);
  });
}
