import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/app/router/routes/app_route.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/home/presentation/screens/home_screen.dart';
import 'package:meal_mark/features/home/presentation/screens/settings_screen.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/screens/calendar_settings_screen.dart';
import 'package:meal_mark/features/meals/presentation/screens/day_screen.dart';
import 'package:meal_mark/features/meals/presentation/screens/days_off_screen.dart';
import 'package:meal_mark/features/meals/presentation/screens/marking_settings_screen.dart';
import 'package:meal_mark/features/meals/presentation/screens/meal_screen.dart';
import 'package:meal_mark/features/meals/presentation/screens/meals_screen.dart';
import 'package:meal_mark/features/meals/presentation/screens/vendor_screen.dart';
import 'package:meal_mark/features/meals/presentation/screens/vendors_screen.dart';
import 'package:meal_mark/features/onboarding/presentation/screens/registration_screen.dart';
import 'package:meal_mark/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:meal_mark/features/payments/presentation/screens/bill_screen.dart';
import 'package:meal_mark/features/payments/presentation/screens/vendor_account_screen.dart';
import 'package:meal_mark/features/payments/presentation/screens/vendor_bills_screen.dart';
import 'package:meal_mark/features/payments/presentation/screens/vendor_menu_screen.dart';
import 'package:meal_mark/features/payments/presentation/screens/vendor_payment_screen.dart';
import 'package:meal_mark/features/survey/presentation/screens/survey_meal_screen.dart';
import 'package:meal_mark/features/survey/presentation/screens/survey_payment_screen.dart';
import 'package:meal_mark/features/survey/presentation/screens/survey_screen.dart';
import 'package:meal_mark/features/survey/presentation/screens/survey_vendor_screen.dart';
import 'package:meal_mark/features/sync/presentation/screens/sync_screen.dart';

final appRoutes = [
  _page(AppRoute.home, (_, _) => const HomeScreen()),
  _page(AppRoute.day, (_, state) => DayScreen(date: _dateOf(state))),
  _page(AppRoute.settings, (_, _) => const SettingsScreen()),
  _page(
    AppRoute.meals,
    (context, _) =>
        MealsScreen(onOpen: (meal) => _open(context, AppRoute.meal, meal?.id)),
  ),
  _page(AppRoute.meal, (_, state) => MealScreen(mealId: _idOf(state))),
  _page(
    AppRoute.vendors,
    (context, _) => VendorsScreen(
      onOpen: (vendor) => _openVendor(
        context,
        vendor == null ? AppRoute.vendor : AppRoute.vendorAccount,
        vendor,
      ),
    ),
  ),
  _page(AppRoute.vendor, (_, state) => VendorScreen(vendorId: _idOf(state))),
  _page(
    AppRoute.vendorAccount,
    (context, state) => VendorAccountScreen(
      vendorId: _idOf(state),
      onEdit: (vendor) => _openVendor(context, AppRoute.vendor, vendor),
      onEditTerms: (vendor) =>
          _openVendor(context, AppRoute.vendorPayment, vendor),
      onOpenBills: (vendor) =>
          _openVendor(context, AppRoute.vendorBills, vendor),
      onOpenMenu: (vendor, menuId) => context.pushNamed(
        AppRoute.vendorMenu.name,
        queryParameters: {
          AppRoute.idParameter: vendor.id,
          AppRoute.menuParameter: ?menuId,
        },
      ),
    ),
  ),
  _page(
    AppRoute.vendorBills,
    (context, state) => VendorBillsScreen(
      vendorId: _idOf(state),
      onOpen: (bill) => context.pushNamed(
        AppRoute.bill.name,
        pathParameters: {AppRoute.dateParameter: bill.dates.from.isoDate},
        queryParameters: state.uri.queryParameters,
      ),
    ),
  ),
  _page(
    AppRoute.bill,
    (_, state) => BillScreen(vendorId: _idOf(state), date: _dateOf(state)),
  ),
  _page(
    AppRoute.vendorPayment,
    (_, state) => VendorPaymentScreen(vendorId: _idOf(state)),
  ),
  _page(
    AppRoute.vendorMenu,
    (_, state) => VendorMenuScreen(
      vendorId: _idOf(state),
      menuId: state.uri.queryParameters[AppRoute.menuParameter],
    ),
  ),
  _page(AppRoute.daysOff, (_, _) => const DaysOffScreen()),
  _page(AppRoute.marking, (_, _) => const MarkingSettingsScreen()),
  _page(AppRoute.calendarSettings, (_, _) => const CalendarSettingsScreen()),
  _page(AppRoute.sync, (_, _) => const SyncScreen()),
  _page(AppRoute.welcome, (_, _) => const WelcomeScreen()),
  _page(AppRoute.registration, (_, _) => const RegistrationScreen()),
  _page(
    AppRoute.survey,
    (context, _) => SurveyScreen(
      onOpenMeal: (meal) => _open(context, AppRoute.surveyMeal, meal?.id),
      onOpenVendor: (vendor) =>
          _openVendor(context, AppRoute.surveyVendor, vendor),
      onOpenPayment: (vendor) =>
          _openVendor(context, AppRoute.surveyPayment, vendor),
    ),
  ),
  _page(
    AppRoute.surveyMeal,
    (_, state) => SurveyMealScreen(mealId: _idOf(state)),
  ),
  _page(
    AppRoute.surveyVendor,
    (_, state) => SurveyVendorScreen(vendorId: _idOf(state)),
  ),
  _page(
    AppRoute.surveyPayment,
    (_, state) => SurveyPaymentScreen(vendorId: _idOf(state)),
  ),
];

GoRoute _page(AppRoute route, GoRouterWidgetBuilder builder) =>
    GoRoute(path: route.path, name: route.name, builder: builder);

String? _idOf(GoRouterState state) =>
    state.uri.queryParameters[AppRoute.idParameter];

DateTime _dateOf(GoRouterState state) =>
    parseIsoDate(state.pathParameters[AppRoute.dateParameter]!);

void _openVendor(BuildContext context, AppRoute route, Vendor? vendor) =>
    _open(context, route, vendor?.id);

void _open(BuildContext context, AppRoute route, String? id) =>
    context.pushNamed(route.name, queryParameters: {AppRoute.idParameter: ?id});
