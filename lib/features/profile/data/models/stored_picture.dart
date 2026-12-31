import 'dart:typed_data';

import 'package:equatable/equatable.dart';

/// A picture as it is saved on this device.
class StoredPicture extends Equatable {
  const StoredPicture({
    required this.bytes,
    required this.isUnsent,
    required this.version,
  });

  /// Null once the user has removed it, until the account knows.
  final Uint8List? bytes;

  /// Whether the user changed it since the account last had it.
  final bool isUnsent;

  /// Which of the account's pictures it is. Null if it was never there.
  final String? version;

  @override
  List<Object?> get props => [bytes, isUnsent, version];
}
