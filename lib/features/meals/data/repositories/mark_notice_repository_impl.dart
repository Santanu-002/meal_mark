import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_notice_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/mark_notices.dart';
import 'package:meal_mark/features/meals/domain/repositories/mark_notice_repository.dart';

class MarkNoticeRepositoryImpl implements MarkNoticeRepository {
  const MarkNoticeRepositoryImpl(this._local);

  final MarkNoticeLocalDataSource _local;

  @override
  Future<Result<Unit>> replaceNotices(List<MarkNotice> notices) =>
      runCatchingUnit(() => _local.replaceNotices(notices));

  @override
  Stream<DateTime> watchOpenedDates() => _local.watchOpenedDates();

  @override
  Future<Result<bool>> isAllowed() => runCatching(_local.isAllowed);

  @override
  Future<Result<bool>> requestPermission() =>
      runCatching(_local.requestPermission);

  @override
  Future<Result<bool>> openSettings() => runCatching(_local.openSettings);
}
