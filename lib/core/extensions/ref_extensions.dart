import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

extension RefX on Ref {
  /// Completes when the provider builds again or goes away, so that what it
  /// started can stop.
  Future<void> whenDisposed() {
    final disposed = Completer<void>();
    onDispose(disposed.complete);
    return disposed.future;
  }
}
