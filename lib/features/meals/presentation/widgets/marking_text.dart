import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/async_extensions.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

/// How the user's meals are marked, in a few words.
class MarkingText extends ConsumerWidget {
  const MarkingText({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meals = ref.watch(activeMealsProvider);

    return LoadingText(
      ref.watch(mealsProvider).isFirstLoad
          ? null
          : Marking.differs(meals)
          ? MarkingStrings.differs
          : Marking.usualOf(meals).isAutomatic
          ? MarkingStrings.automatic
          : MarkingStrings.byHand,
    );
  }
}
