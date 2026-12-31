import 'package:meal_mark/app/bootstrap/app_container.dart';
import 'package:meal_mark/core/services/background/background_service.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// Where Android starts the job. There is no screen, and nothing is shared with
/// the app but what is saved on the device.
@pragma('vm:entry-point')
void backgroundEntry() => BackgroundService.run(() async {
  final container = await createAppContainer();
  try {
    return await container
        .listen(backgroundSyncProvider.future, (_, _) {})
        .read();
  } finally {
    container.dispose();
  }
});
