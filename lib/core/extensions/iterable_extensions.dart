import 'package:dartx/dartx.dart';

extension MostCommon<T> on Iterable<T> {
  /// The value that is in it most often. Null if it is empty.
  T? get mostCommon =>
      groupBy((value) => value).values.maxBy((same) => same.length)?.first;
}
