import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/features/meals/presentation/widgets/vendor_form.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';

/// Adds a vendor to the survey's answers, or edits the one with [vendorId].
class SurveyVendorScreen extends ConsumerWidget {
  const SurveyVendorScreen({this.vendorId, super.key});

  final String? vendorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(surveyProvider);
    final survey = ref.read(surveyProvider.notifier);

    return VendorForm(
      vendor: draft.vendors.firstOrNullWhere((vendor) => vendor.id == vendorId),
      meals: draft.meals,
      others: draft.vendors.where((vendor) => vendor.id != vendorId),
      onSaved: survey.saveVendor,
      onRemoved: (vendor) => survey.removeVendor(vendor.id),
    );
  }
}
