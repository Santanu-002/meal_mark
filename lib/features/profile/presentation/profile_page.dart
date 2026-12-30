import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:meal_mark/core/widgets/async_view.dart';
import 'package:meal_mark/core/widgets/error_snack_bar.dart';
import 'package:meal_mark/features/auth/presentation/auth_providers.dart';
import 'package:meal_mark/features/profile/presentation/profile_providers.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(authControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Mark'),
        actions: [
          TextButton(
            onPressed: ref.read(authControllerProvider.notifier).signOut,
            child: const Text('Sign out'),
          ),
        ],
      ),
      body: AsyncView(
        value: ref.watch(profileProvider),
        onRetry: () => ref.invalidate(profileProvider),
        builder: (profile) => Center(
          child: Text('Hello, ${profile.name ?? profile.email ?? 'there'}!'),
        ),
      ),
    );
  }
}
