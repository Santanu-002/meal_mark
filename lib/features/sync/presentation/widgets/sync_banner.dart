import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/presentation/widgets/turn_on_sync_button.dart';

/// Offers sync to someone who is signed in without it. It can be closed.
class SyncBanner extends StatelessWidget {
  const SyncBanner({required this.onClose, super.key});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) => AppMessageCard(
    title: SyncStrings.offerTitle,
    message: SyncStrings.offerMessage,
    onClose: onClose,
    actions: const [TurnOnSyncButton()],
  );
}
