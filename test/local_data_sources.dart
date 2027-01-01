import 'package:meal_mark/core/database/app_database.dart';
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
import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/meals/data/datasources/guest_meals_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/holiday_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/price_local_datasource.dart';
import 'package:meal_mark/features/payments/data/datasources/payment_local_datasource.dart';
import 'package:meal_mark/features/profile/data/datasources/picture_local_datasource.dart';
import 'package:meal_mark/features/profile/data/datasources/profile_local_datasource.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_account_local_datasource.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_rows_local_datasource.dart';

/// The data sources on a test's own database, as the providers build them.
extension LocalDataSources on AppDatabase {
  MealLocalDataSource get mealSource => MealLocalDataSource(
    MealDbService(this),
    VendorDbService(this),
    HolidayDbService(this),
    MarkDbService(this),
  );

  MarkLocalDataSource get markSource =>
      MarkLocalDataSource(MarkDbService(this));

  HolidayLocalDataSource get holidaySource =>
      HolidayLocalDataSource(HolidayDbService(this));

  PriceLocalDataSource get priceSource =>
      PriceLocalDataSource(PriceDbService(this));

  GuestMealsLocalDataSource get guestMealsSource => GuestMealsLocalDataSource(
    MealDbService(this),
    SyncTableDbService(this),
    SyncQueueDbService(this),
  );

  PaymentLocalDataSource get paymentSource =>
      PaymentLocalDataSource(PaymentDbService(this), priceSource, markSource);

  ProfileLocalDataSource get profileSource =>
      ProfileLocalDataSource(ProfileDbService(this));

  PictureLocalDataSource get pictureSource =>
      PictureLocalDataSource(PictureDbService(this));

  SyncAccountLocalDataSource syncAccountSource(AppPreferences preferences) =>
      SyncAccountLocalDataSource(
        SyncAccountDbService(this),
        SyncRunDbService(this),
        SyncQueueDbService(this),
        preferences,
      );

  SyncRowsLocalDataSource get syncRowsSource => SyncRowsLocalDataSource(
    SyncTableDbService(this),
    SyncQueueDbService(this),
    SyncAccountDbService(this),
  );
}
