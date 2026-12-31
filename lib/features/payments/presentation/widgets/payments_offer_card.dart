import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';

/// Offers to track payments to those who set up their meals before it existed.
class PaymentsOfferCard extends StatelessWidget {
  const PaymentsOfferCard({
    required this.onSetUp,
    required this.onClose,
    super.key,
  });

  final VoidCallback onSetUp;

  /// They only track meals.
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) => AppMessageCard(
    title: PaymentsStrings.offerTitle,
    message: PaymentsStrings.offerMessage,
    onClose: onClose,
    actions: [AppButton(label: PaymentsStrings.setUp, onPressed: onSetUp)],
  );
}
