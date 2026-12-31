import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/home/domain/entities/home_notice.dart';
import 'package:meal_mark/features/home/presentation/providers/open_notices_notifier.dart';
import 'package:meal_mark/features/sync/presentation/widgets/sync_offer_sheet.dart';

/// Opens the sync offer over [child] now and then, as long as sync is not on. It
/// waits until no other page or sheet is in the way.
class SyncOfferOpener extends ConsumerStatefulWidget {
  const SyncOfferOpener({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<SyncOfferOpener> createState() => _SyncOfferOpenerState();
}

class _SyncOfferOpenerState extends ConsumerState<SyncOfferOpener> {
  var _isOnTop = false;

  @override
  void initState() {
    super.initState();
    ref.listenManual(opensSyncOfferProvider, (_, _) => _openSoon());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _isOnTop = ModalRoute.isCurrentOf(context) ?? false;
    _openSoon();
  }

  /// After this frame, as the page has to be there first.
  void _openSoon() =>
      WidgetsBinding.instance.addPostFrameCallback((_) => _open());

  void _open() {
    if (!mounted || !_isOnTop || !ref.read(opensSyncOfferProvider)) return;
    // Counts from when it opens, as there are many ways to close a sheet.
    unawaited(
      ref.read(openNoticesProvider.notifier).close(HomeNotice.syncOffer),
    );
    unawaited(showAppSheet<void>(context, const SyncOfferSheet()));
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
