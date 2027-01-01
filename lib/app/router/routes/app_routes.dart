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
  GoRoute(
    path: AppRoute.home.path,
    name: AppRoute.home.name,
    builder: (_, _) => const HomeScreen(),
  ),
  GoRoute(
    path: AppRoute.day.path,
    name: AppRoute.day.name,
    builder: (_, state) => DayScreen(date: _dateOf(state)),
  ),
  GoRoute(
    path: AppRoute.settings.path,
    name: AppRoute.settings.name,
    builder: (_, _) => const SettingsScreen(),
  ),
  GoRoute(
    path: AppRoute.meals.path,
    name: AppRoute.meals.name,
    builder: (context, _) =>
        MealsScreen(onOpen: (meal) => _open(context, AppRoute.meal, meal?.id)),
  ),
  GoRoute(
    path: AppRoute.meal.path,
    name: AppRoute.meal.name,
    builder: (_, state) => MealScreen(mealId: _idOf(state)),
  ),
  GoRoute(
    path: AppRoute.vendors.path,
    name: AppRoute.vendors.name,
    builder: (context, _) => VendorsScreen(
      onOpen: (vendor) => _openVendor(
        context,
        vendor == null ? AppRoute.vendor : AppRoute.vendorAccount,
        vendor,
      ),
    ),
  ),
  GoRoute(
    path: AppRoute.vendor.path,
    name: AppRoute.vendor.name,
    builder: (_, state) => VendorScreen(vendorId: _idOf(state)),
  ),
  GoRoute(
    path: AppRoute.vendorAccount.path,
    name: AppRoute.vendorAccount.name,
    builder: (context, state) => VendorAccountScreen(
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
  GoRoute(
    path: AppRoute.vendorBills.path,
    name: AppRoute.vendorBills.name,
    builder: (context, state) => VendorBillsScreen(
      vendorId: _idOf(state),
      onOpen: (bill) => context.pushNamed(
        AppRoute.bill.name,
        pathParameters: {AppRoute.dateParameter: bill.dates.from.isoDate},
        queryParameters: state.uri.queryParameters,
      ),
    ),
  ),
  GoRoute(
    path: AppRoute.bill.path,
    name: AppRoute.bill.name,
    builder: (_, state) =>
        BillScreen(vendorId: _idOf(state), date: _dateOf(state)),
  ),
  GoRoute(
    path: AppRoute.vendorPayment.path,
    name: AppRoute.vendorPayment.name,
    builder: (_, state) => VendorPaymentScreen(vendorId: _idOf(state)),
  ),
  GoRoute(
    path: AppRoute.vendorMenu.path,
    name: AppRoute.vendorMenu.name,
    builder: (_, state) => VendorMenuScreen(
      vendorId: _idOf(state),
      menuId: state.uri.queryParameters[AppRoute.menuParameter],
    ),
  ),
  GoRoute(
    path: AppRoute.daysOff.path,
    name: AppRoute.daysOff.name,
    builder: (_, _) => const DaysOffScreen(),
  ),
  GoRoute(
    path: AppRoute.marking.path,
    name: AppRoute.marking.name,
    builder: (_, _) => const MarkingSettingsScreen(),
  ),
  GoRoute(
    path: AppRoute.calendarSettings.path,
    name: AppRoute.calendarSettings.name,
    builder: (_, _) => const CalendarSettingsScreen(),
  ),
  GoRoute(
    path: AppRoute.sync.path,
    name: AppRoute.sync.name,
    builder: (_, _) => const SyncScreen(),
  ),
  GoRoute(
    path: AppRoute.welcome.path,
    name: AppRoute.welcome.name,
    builder: (_, _) => const WelcomeScreen(),
  ),
  GoRoute(
    path: AppRoute.registration.path,
    name: AppRoute.registration.name,
    builder: (_, _) => const RegistrationScreen(),
  ),
  GoRoute(
    path: AppRoute.survey.path,
    name: AppRoute.survey.name,
    builder: (context, _) => SurveyScreen(
      onOpenMeal: (meal) => _open(context, AppRoute.surveyMeal, meal?.id),
      onOpenVendor: (vendor) =>
          _openVendor(context, AppRoute.surveyVendor, vendor),
      onOpenPayment: (vendor) =>
          _openVendor(context, AppRoute.surveyPayment, vendor),
    ),
  ),
  GoRoute(
    path: AppRoute.surveyMeal.path,
    name: AppRoute.surveyMeal.name,
    builder: (_, state) => SurveyMealScreen(mealId: _idOf(state)),
  ),
  GoRoute(
    path: AppRoute.surveyVendor.path,
    name: AppRoute.surveyVendor.name,
    builder: (_, state) => SurveyVendorScreen(vendorId: _idOf(state)),
  ),
  GoRoute(
    path: AppRoute.surveyPayment.path,
    name: AppRoute.surveyPayment.name,
    builder: (_, state) => SurveyPaymentScreen(vendorId: _idOf(state)),
  ),
];

String? _idOf(GoRouterState state) =>
    state.uri.queryParameters[AppRoute.idParameter];

DateTime _dateOf(GoRouterState state) =>
    parseIsoDate(state.pathParameters[AppRoute.dateParameter]!);

void _openVendor(BuildContext context, AppRoute route, Vendor? vendor) =>
    _open(context, route, vendor?.id);

void _open(BuildContext context, AppRoute route, String? id) =>
    context.pushNamed(route.name, queryParameters: {AppRoute.idParameter: ?id});
