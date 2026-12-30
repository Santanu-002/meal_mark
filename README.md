# Meal Mark

Flutter app for Meal Mark. Users sign in with Google through Supabase Auth.

```sh
flutter run
flutter test
flutter analyze
```

To use a local backend from the Android emulator, pass
`--dart-define=API_BASE_URL=http://10.0.2.2:8000`. All settings are in `lib/core/config/env.dart`.

## Launcher icon and splash screen

Both are generated from `assets/branding/`. After changing an image or color, run:

```sh
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```

## Structure

```
lib/
  core/                shared by every feature
    network/           ApiClient: requests, response unwrapping, error mapping
    error/             AppException: failures that are safe to show
    theme/             colors, spacing and radius tokens, and both themes
    widgets/           AsyncView (loading, error, data) and error snack bars
  features/<name>/
    domain/            entities and repository interfaces; no Flutter or packages
    data/              repository implementations
    presentation/      providers and pages
```

## Conventions

- Pages read providers, providers call repositories, and only repositories touch APIs or SDKs.
- Repositories throw `AppException` for expected failures.
- Use `context.colors` or theme defaults; never hard-code a color in a widget.
- Use `AppSpacing`, `AppRadius` and `AppSizes` instead of raw numbers.
- Show loaded data with `AsyncView`; report failed actions with `ref.showErrorsOf`.
- Test repositories with mocked clients, and pages with mocked repositories.
