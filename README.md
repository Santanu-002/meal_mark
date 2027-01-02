<p align="center">
  <img src="assets/branding/launcher_icon.png" alt="" width="96">
</p>

<h1 align="center">Meal Mark</h1>

<p align="center">
  Keep track of the meals you get from tiffin services, messes and cooks, and of what you owe for them.<br>
  An Android app that works offline and without an account.
</p>

<p align="center">
  <img src="docs/screenshots/home.png" alt="Home, with today's meals and the month" width="260">
  <img src="docs/screenshots/calendar_and_payments_dark.png" alt="The calendar and what is due, in dark mode" width="260">
  <img src="docs/screenshots/icon_and_color.png" alt="Choosing the icon and color of a meal" width="260">
</p>

## What it does

- **Marks meals** as eaten or skipped, by hand or by themselves after their time, with the number of plates.
- **Shows the month or the week** in a calendar, with a color for each meal or provider.
- **Works out the bill** per plate, from a weekly menu with its own prices, or as a fixed amount. You can pay in
  advance or afterwards.
- **Knows your days off**, such as every second Saturday, a different time on one day, or a trip.
- **Backs up if you want it.** Sign in with Google to keep a copy and to use it on another phone.

## Download

**[Download Meal Mark 1.0.0](https://drive.google.com/file/d/10izIiltg5lCvE4FjR1h_zn5d6ws3FMqA/view?usp=sharing)** (APK,
47 MB, from Google Drive). It needs Android 7.0 or newer.

Open the file on your phone to install it. Android may first ask you to allow installing apps from your browser or from
Drive, because Meal Mark is not on Google Play.

## Run it from the code

You need [Flutter](https://docs.flutter.dev/get-started/install) with Dart 3.14.2 or newer, and an Android phone or
emulator.

```sh
git clone https://github.com/Santanu-002/meal_mark.git
cd meal_mark
flutter pub get
flutter run
```

Skip the sign-in to use everything except the backup. Google sign-in does not work in a build of your own, because
Google only accepts apps signed with a registered key. For that, use your own server.

### Use your own server

The backup needs a [Supabase](https://supabase.com) project with Google sign-in turned on, and the Meal Mark API,
which is a separate FastAPI project. In Google Cloud, create a web client, and an Android client for the package
`com.mealmark.app` with the SHA-1 of your signing key. Then pass your own values:

```sh
flutter run \
  --dart-define=API_BASE_URL=http://10.0.2.2:8000 \
  --dart-define=SUPABASE_URL=https://your-project.supabase.co \
  --dart-define=SUPABASE_PUBLISHABLE_KEY=sb_publishable_... \
  --dart-define=GOOGLE_WEB_CLIENT_ID=....apps.googleusercontent.com
```

`10.0.2.2` is your computer, as seen from the Android emulator. The default values are in
[`lib/core/config/env.dart`](lib/core/config/env.dart). They are public, and the app never contains a secret.

## Your data

Everything is saved on the phone first. Without an account, it stays there. With one, the server knows your email
address and the name you gave. It gets your meals, payments and picture only if you turn on sync.

## Work on it

```sh
flutter analyze
flutter test
dart run build_runner build   # after changing a freezed or JSON class, or a database table
```

The app is built with Riverpod, go_router and drift, and each feature has its own folder in `lib/features/`.
[CLAUDE.md](CLAUDE.md) explains the structure and the rules. Tests check many of them, so run the tests before you open
a pull request. For a larger change, please open an issue first.

The launcher icon and the splash screen are made from `assets/branding/`. After changing an image or a color there, run:

```sh
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```

## License

Meal Mark is open source under the [MIT License](LICENSE). Two parts are not covered by it:

- The font is [Figtree](https://github.com/erikdkennedy/figtree), under the
  [SIL Open Font License](assets/google_fonts/OFL.txt).
- The Google logo on the sign-in button belongs to Google.
