import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';

/// A vendor in a list.
class VendorTile extends StatelessWidget {
  const VendorTile(
    this.vendor, {
    required this.onTap,
    this.subtitle,
    this.trailing,
    super.key,
  });

  final Vendor vendor;
  final String? subtitle;

  /// An arrow, unless there is something else to show.
  final Widget? trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => AppCardTile(
    leading: RoundIcon(vendor.icon.data, color: vendor.color.of(context)),
    title: vendor.name,
    subtitle: subtitle == null ? null : Text(subtitle!),
    trailing: trailing,
    onTap: onTap,
  );
}
