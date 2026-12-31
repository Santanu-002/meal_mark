import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/domain/mark_notices.dart';

/// Tells the user about marked meals, and asks for the permission to do so.
abstract interface class MarkNoticeRepository {
  /// Schedules [notices], and cancels all others that are still to come.
  Future<Result<Unit>> replaceNotices(List<MarkNotice> notices);

  /// The date of each notice that the user opens.
  Stream<DateTime> watchOpenedDates();

  Future<Result<bool>> isAllowed();

  /// Asks the user, unless the phone no longer lets the app ask. Returns
  /// whether notices are allowed.
  Future<Result<bool>> requestPermission();

  /// Opens the phone's settings, where the user can allow them. Returns whether
  /// that worked.
  Future<Result<bool>> openSettings();
}
