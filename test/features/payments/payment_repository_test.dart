import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/price_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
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
    await payments.save(
      terms: [perPlate.changing(fixed.newTerms, january)],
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
    final [entry] = await entries();
    await payments.save(entries: [entry.copyWith(useFrom: null)]);

    expect((await payments.watchTerms('me').first).single.fixedPaise, isNull);
    expect((await entries()).single.useFrom, isNull);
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
