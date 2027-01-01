import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/di/core_providers.dart';
import 'package:meal_mark/core/services/database/holiday_db_service.dart';
import 'package:meal_mark/core/services/database/mark_db_service.dart';
import 'package:meal_mark/core/services/database/meal_db_service.dart';
import 'package:meal_mark/core/services/database/payment_db_service.dart';
import 'package:meal_mark/core/services/database/picture_db_service.dart';
import 'package:meal_mark/core/services/database/price_db_service.dart';
import 'package:meal_mark/core/services/database/profile_db_service.dart';
import 'package:meal_mark/core/services/database/sync_account_db_service.dart';
import 'package:meal_mark/core/services/database/sync_queue_db_service.dart';
import 'package:meal_mark/core/services/database/sync_run_db_service.dart';
import 'package:meal_mark/core/services/database/sync_table_db_service.dart';
import 'package:meal_mark/core/services/database/vendor_db_service.dart';

// What the database can do. Only local data sources may use these.

final mealDbServiceProvider = Provider<MealDbService>(
  (ref) => MealDbService(ref.watch(appDatabaseProvider)),
);

final vendorDbServiceProvider = Provider<VendorDbService>(
  (ref) => VendorDbService(ref.watch(appDatabaseProvider)),
);

final holidayDbServiceProvider = Provider<HolidayDbService>(
  (ref) => HolidayDbService(ref.watch(appDatabaseProvider)),
);

final markDbServiceProvider = Provider<MarkDbService>(
  (ref) => MarkDbService(ref.watch(appDatabaseProvider)),
);

final priceDbServiceProvider = Provider<PriceDbService>(
  (ref) => PriceDbService(ref.watch(appDatabaseProvider)),
);

final paymentDbServiceProvider = Provider<PaymentDbService>(
  (ref) => PaymentDbService(ref.watch(appDatabaseProvider)),
);

final profileDbServiceProvider = Provider<ProfileDbService>(
  (ref) => ProfileDbService(ref.watch(appDatabaseProvider)),
);

final pictureDbServiceProvider = Provider<PictureDbService>(
  (ref) => PictureDbService(ref.watch(appDatabaseProvider)),
);

final syncAccountDbServiceProvider = Provider<SyncAccountDbService>(
  (ref) => SyncAccountDbService(ref.watch(appDatabaseProvider)),
);

final syncRunDbServiceProvider = Provider<SyncRunDbService>(
  (ref) => SyncRunDbService(ref.watch(appDatabaseProvider)),
);

final syncTableDbServiceProvider = Provider<SyncTableDbService>(
  (ref) => SyncTableDbService(ref.watch(appDatabaseProvider)),
);

final syncQueueDbServiceProvider = Provider<SyncQueueDbService>(
  (ref) => SyncQueueDbService(ref.watch(appDatabaseProvider)),
);
