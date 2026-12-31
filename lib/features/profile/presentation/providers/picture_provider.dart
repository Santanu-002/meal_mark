import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_di_providers.dart';

/// The picture on this device of whoever uses the app, if they chose one.
final pictureProvider = StreamProvider<Uint8List?>(
  (ref) => switch (ref.watch(ownerIdProvider)) {
    null => Stream.value(null),
    final ownerId => ref.watch(pictureRepositoryProvider).watch(ownerId),
  },
);

/// Whether the user changed it since their account last had it.
final hasUnsentPictureProvider = StreamProvider<bool>(
  (ref) => switch (ref.watch(ownerIdProvider)) {
    null => Stream.value(false),
    final ownerId =>
      ref.watch(pictureRepositoryProvider).watchIsUnsent(ownerId),
  },
);
