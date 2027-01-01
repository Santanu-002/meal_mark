import 'package:material_ui/material_ui.dart';

/// Every icon in the app, by what it means, so that each is changed in one
/// place. Two of them may look the same.
abstract final class AppIcons {
  // Actions
  static const add = Icons.add_rounded;
  static const edit = Icons.edit_rounded;
  static const copy = Icons.copy_rounded;
  static const delete = Icons.delete_rounded;
  static const close = Icons.close_rounded;
  static const drag = Icons.drag_handle_rounded;
  static const camera = Icons.photo_camera_rounded;
  static const gallery = Icons.photo_library_rounded;
  static const signIn = Icons.login_rounded;
  static const signOut = Icons.logout_rounded;
  static const star = Icons.star_rounded;
  static const report = Icons.flag_rounded;

  // Moving around
  static const back = Icons.arrow_back_ios_new_rounded;
  static const previous = Icons.chevron_left_rounded;
  static const next = Icons.chevron_right_rounded;
  static const expand = Icons.expand_more_rounded;
  static const collapse = Icons.expand_less_rounded;
  static const opensOutside = Icons.open_in_new_rounded;

  // Inputs
  static const selected = Icons.radio_button_checked_rounded;
  static const unselected = Icons.radio_button_off_rounded;
  static const check = Icons.check_rounded;
  static const time = Icons.schedule_rounded;
  static const rupee = Icons.currency_rupee_rounded;
  static const dot = Icons.circle;

  // Calendar
  static const calendar = Icons.calendar_month_rounded;
  static const today = Icons.today_rounded;
  static const weekView = Icons.calendar_view_week_rounded;
  static const monthView = Icons.calendar_view_month_rounded;

  // Marks
  static const eaten = Icons.check_rounded;
  static const skipped = Icons.remove_rounded;
  static const notMarked = Icons.question_mark_rounded;

  // Parts of the app
  static const settings = Icons.settings_rounded;
  static const person = Icons.person_rounded;
  static const meals = Icons.restaurant_rounded;
  static const vendors = Icons.storefront_rounded;
  static const daysOff = Icons.event_busy_rounded;
  static const marking = Icons.task_alt_rounded;
  static const menu = Icons.restaurant_menu_rounded;
  static const bill = Icons.receipt_long_rounded;
  static const payment = Icons.payments_rounded;

  // Sync
  static const sync = Icons.cloud_sync_rounded;
  static const synced = Icons.cloud_done_rounded;
  static const syncFailed = Icons.sync_problem_rounded;
  static const syncWaiting = Icons.cloud_upload_rounded;
  static const download = Icons.cloud_download_rounded;

  /// The app chooses.
  static const automatic = Icons.auto_awesome_rounded;

  // Kinds of meals
  static const breakfast = Icons.egg_alt_rounded;
  static const lunch = Icons.lunch_dining_rounded;
  static const snacks = Icons.cookie_rounded;
  static const dinner = Icons.dinner_dining_rounded;
  static const drink = Icons.local_cafe_rounded;
  static const fruit = Icons.eco_rounded;

  // Kinds of vendors
  static const tiffin = Icons.takeout_dining_rounded;
  static const restaurant = Icons.restaurant_rounded;
  static const home = Icons.home_rounded;
  static const canteen = Icons.storefront_rounded;
  static const cafe = Icons.coffee_rounded;
  static const delivery = Icons.delivery_dining_rounded;
}
