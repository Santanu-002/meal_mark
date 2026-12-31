import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/common/mixins/action_runner.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/profile/domain/entities/picture_source.dart';
import 'package:meal_mark/features/profile/domain/repositories/picture_repository.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_di_providers.dart';

final pictureEditorProvider =
    AsyncNotifierProvider.autoDispose<PictureEditorNotifier, void>(
      PictureEditorNotifier.new,
    );

/// Changes the picture on this device.
class PictureEditorNotifier extends AsyncNotifier<void> with ActionRunner {
  PictureRepository get _repository => ref.read(pictureRepositoryProvider);

  @override
  FutureOr<void> build() {}

  Future<void> choose(PictureSource source) =>
      run(() => _repository.choose(ref.read(ownerIdProvider)!, source));

  Future<void> remove() => _repository.remove(ref.read(ownerIdProvider)!);
}
