# Meal Mark

Flutter app for Meal Mark. Users sign in with Google through Supabase Auth, or skip sign-in.
It works offline and syncs with the API when it can.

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

## Structure and conventions

See [CLAUDE.md](CLAUDE.md).
