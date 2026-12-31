import 'package:flutter/foundation.dart';

extension ListStreamExtensions<T> on Stream<List<T>> {
  /// Leaves out a list that is the same as the one before. The database reads
  /// a query again after any change to its tables, and screens would rebuild
  /// for nothing.
  Stream<List<T>> get distinctLists => distinct(listEquals);
}
