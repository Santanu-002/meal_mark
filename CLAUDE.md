# Meal Mark app

Flutter app (Android first) with a FastAPI backend in a separate repo. Users sign in with Google
through Supabase Auth, or skip sign-in and use the app as a guest.

```sh
flutter analyze
flutter test
dart run build_runner build   # after changing a freezed or JSON class, or a drift table
```

## Principles

- KISS, YAGNI, DRY and SOLID. Keep files short, with one job each.
- Follow the patterns below for every feature. Do not invent a second way to do the same thing.
- Offline first: show and save on the device first, then sync with the API.

## Structure

```
lib/
  main.dart            only AppBootstrap.init() and runApp
  app/                 root widget, startup steps (bootstrap/), screens and redirects (router/)
  core/                shared by every feature
    common/            AppHaptic, mixins/, and reusable widgets in widgets/<category>/
    config/            Env: build-time settings
    constants/         AppStrings, AppAssets, AppIcons
    database/          drift AppDatabase: only its connection, tables/, converters/, migrations, and the triggers in sync/
    di/                providers for services
    error/             AppException, AppFailure, Result
    extensions/        shortcuts for BuildContext, Ref, dates, times, money, lists, forms and async values
    network/           Dio client, interceptors, endpoints, response envelope
    services/          wrappers around device storage and other packages, and every query in database/
    theme/             colors, tokens, light and dark themes
  features/<name>/
    constants/         <name>_strings.dart, or one per topic in a large feature
    domain/            entities/, repositories/ (interfaces), and pure rules such as MealPlan
    data/              datasources/, models/, repositories/ (implementations)
    presentation/      providers/, screens/, widgets/
```

## Layers

Service → data source → repository → provider → screen. Each layer uses only the one before it.
`test/architecture_test.dart` enforces this.

- **Services** (Dio, the database services, Supabase, Google, `AppPreferences`) come from `core/di/`. Only data sources
  use them, never the UI.
- **Database:** `AppDatabase` only opens the connection, creates the tables and migrates them. Every query is in an
  `XDbService` in `core/services/database/`, one per topic, which takes and returns rows. Local data sources turn rows
  into entities and hold the rules, with the row classes from `core/database/rows.dart`. They never import drift. To
  save with several services at once, use `transaction` of any of them.
- **Data sources** are `XRemoteDataSource` and `XLocalDataSource`, in `x_remote_datasource.dart` and
  `x_local_datasource.dart`. They throw `AppException`. API calls go through `performApiCall` in
  `BaseRemoteDataSource`, with paths from `ApiEndpoints`.
- **Repositories** wrap calls that can fail in `runCatching`, which returns
  `Result<T>` (fpdart's `Either<AppFailure, T>`). Use `runCatchingUnit` if they return nothing. Inside a
  `runCatching`, or in a provider that loads, `orThrow` gives the value of another result.
- **Providers:** `x_di_providers.dart` builds the feature's data sources and repository.
  Notifiers hold state. Widgets import the `x_providers.dart` barrel. Notifiers that only run actions
  use the `ActionRunner` mixin.
- **Queries:** end a watched list with `distinctLists`, so that screens rebuild only for a real change. Save many
  rows with one `batch`, not a statement each. Filter by owner with a subquery or a join that uses an index.
- **Storage:** app data goes in drift, and simple flags and unfinished drafts in `AppPreferences`. Repositories return
  drift streams, so screens update when a sync writes to the database.
- **Navigation:** add screens to `AppRoute` and `appRoutes`. `meals`, `payments` and
  `survey` cannot import `app/`, so their screens get callbacks such as `onOpen` from there. Only the redirect in `app_router.dart` decides what
  signed-out, unregistered and signed-in users may see.
- **Names:** show `displayName` from `profileProvider`, never the Google name, which only fills in the form
  (`suggestedNameProvider`). Guests have a profile too, only on the device.
- **Signing in** only gives what is on the phone a backup, so that comes first. `guestProfileTriggerProvider` gives the
  account the guest's name and picture once the user has settled on it, never as soon as they sign in.
- **Signing out** first moves the meals to the guest, and stops if that fails, so that nothing is ever lost with the
  account. The app then goes on as a guest. If the server ends the session instead, `SyncRepository.openGuest` moves
  those of the account that was used last. The welcome page is only for someone without meals.
- **Signing in** needs the internet: `checkConnection` asks `ConnectionService` before Google's own screen opens.
- **Pictures:** show the user with `ProfileAvatar`, which reads the picture from the database, and anyone else with
  `AppProfileAvatar`. It is a small JPEG without the details of the photo, such as where it was taken.
- **Features** depend one way: any may use `auth`, `payments` and `sync` use `meals`, `onboarding` uses `meals` and
  `sync`, `home` and `survey` use all of these, and all three use `profile`. Never the reverse.
- **Domain** imports no Flutter, service or data code.
- **Models** (`data/models/`) handle JSON and convert with `toEntity` and `fromEntity`. Entities have
  no JSON code.

## Meals

- Meals belong to the user, and each weekday of a meal has a vendor or none, a time if known,
  and may be off. In code a food provider is a **vendor**, because "provider" means Riverpod. The UI
  says "Provider".
- `MealPlan.on(date)` alone decides what applies on a date. Do not work it out in widgets.
- An existing mark or a change planned for that date comes first, then the weekday, then `HolidayRule`s. A
  day off beats another time.
- `AutoMarker` alone decides which automatic marks are due. It goes through every date since
  `Meal.autoFrom`, never replaces a mark, and asks about gaps of over a week. `autoMarkProvider` runs it.
  Nothing marks meals while the app is closed: they are saved on the next open, with the time they were due.
- `findMarkNotices` says what to tell the user in the coming week, by the same `MealPlan`. `markNoticeProvider`
  gives it to the phone, which notifies on time even if the app is closed. `NotificationService` alone knows the package.
- `Marking` is how meals are marked. The survey and the settings both ask once for all meals, or for each of them in
  `MealMarkingList`. A new meal starts with what most others do (`Marking.usualOf`).
- Before turning notifications on, call `requestNotifications`. It asks for permission, and offers the phone's
  settings after a refusal.
  Notifiers that change the plan use `changePlan` from `PlanChanger`, so that the old plan counts until then.
- `Meal` alone changes its days, such as with `withTimesFrom`. Do not edit `days` in widgets. Times are
  minutes after midnight, and `WeekTimes` maps weekdays to them.
- To save a drift row that may lose a value, a database service uses `toCompanion(false)`. A plain row skips nulls on
  update.
- A mark keeps its own vendor and plates. Every change to it adds a `mark_history` row in the same
  transaction.
- Meals and vendors are archived, never deleted, because past marks need them. Only `GuestMealsRepository` deletes
  them, with everything that belongs to them, when the user chooses between the phone and a backup.
- Rows belong to `UserSession.ownerId`: a user ID, or the guest's.
- Plates are counted in halves. Calendar dates are midnight UTC, from `DateTime.dateOnly`.

## Payments

- Money is whole paise. Show it with `asRupees`, and ask for it with `AppMoneyField`.
- `Ledger` alone works out what is due, paid ahead and on the current bill. None of that is saved. Due and
  advance stay apart, because an advance may be for later meals only (`VendorEntry.useFrom`).
- `PaymentTerms` say how a vendor is paid. A vendor without them is not paid through the app.
  `PaymentSetup` holds the answers of the form, for the survey and the provider page.
- A payment that applies from a past date also marks the usual meals since then (`findPastMarks`), so that
  what is left is worked out, not asked. `PaymentStart` holds everything that is saved for a new vendor.
- A plate's price comes from the mark, then `PriceList`: what is set for the meal, then for all meals, each
  from its start date, and a day on the weekly menu before the usual price. A menu is the prices with a
  weekday that start together, and replaces the whole one before it. A price that is not known is never zero:
  those meals are counted apart.
- A new price also counts for past meals from its start date. `Ledger.effectOf` tells the user what it changes
  before they save it.
- `Ledger.bills` works out every `Bill`, and each closing is the next opening. To match the vendor's total,
  `Bill.correctionTo` adds an entry that the user can see and remove.
- A new `BillPlan` starts when the running bill ends. The one before it stays in `PaymentTerms.pastPlans`, so
  that old bills keep their dates. Ask `billOf` or `periodOf`, never the current plan alone.
- With a fixed amount, plates cost zero and each bill adds one `fixed` entry, whose ID comes from the vendor
  and the bill's start, so it is never added twice.
- `PaymentSetup.changing` alone changes how a vendor is paid. A new way of charging starts where the running
  bill ends, so that no date is charged twice. All earlier prices and menus end then.

## Sync

- Save on the device and nothing else. Triggers note every changed row of `syncTables` in `sync_rows`, in the same
  transaction, and that wakes `SyncWorker`. Never call the sync after a change, or wait for it.
- `sync_rows` holds which rows changed, not each change. `SyncRepository.sync` gets what is new, then sends the
  queue. Both may be repeated or stopped at any time.
- The server gives every accepted change the account's next `revision`, and decides conflicts by row
  (`sync_conflicts.py` in the backend). The phone saves whatever it answers.
- Mark a row as `isAutomatic` if the app made it: what the user did always wins over that.
- `shouldSync` alone decides whether to sync now, from what is saved at that moment. `nextJobAt` says when Android has
  to do it without the app (`BackgroundService`, `backgroundEntry`). If the app is still in memory, the job lets
  the app do it.
- From the welcome page, someone new goes straight to the survey: the page stays, with its button spinning, until the
  server has answered. Only an account with a backup sees the page that gets it back. If that fails, it offers to try
  again, and never the survey.
- `accountOpenerProvider` brings the meals back after signing in, before the survey can start. If both the phone
  and the account have meals, the user chooses, and everything on the other side is deleted, on the server too.
  `SyncRepository.turnOn` asks and does the same for someone who turns sync on later.
- Meals and vendors that were deleted are sent last. A row whose meal or vendor another phone deleted is deleted too
  (`SyncRowsLocalDataSource`), as neither the phone nor the server can keep it.
- Changes by a guest are not noted. `queueAgain` queues everything once it belongs to an account.
- The user's picture is not a row. `pictureSyncTriggerProvider` syncs it after the meals, straight with the Supabase
  bucket, where each account has one file. Without sync, it never leaves the phone.
- Rows made on two phones for the same thing need the same ID, such as a fixed amount. Make it from what it is
  about (uuid v5).

## Changing saved data

- Change the backend first: its tables have the same columns, and it refuses those it does not know. Give a new
  column a default there, and deploy that before the app.
- Add a new table to `syncTables`, after the ones it refers to, or to the phone-only list in `sync_queue_test.dart`.

- After changing a drift table, raise `schemaVersion`, run `dart run drift_dev make-migrations`, and add a
  step to `AppDatabase`. Never edit an earlier step or a file in `drift_schemas/`.
- `make-migrations` does not replace `migration_test.dart`. Add a test there that rows of the old version
  keep their values.
- Data saved as JSON, such as the survey draft, has to open in the next version too: give a new field a
  default, and check that a draft saved before a question existed still gets it.

## Dart

- Use package imports only: `dart:` first, then packages, then `package:meal_mark/`, with a blank
  line between groups.
- Import `package:material_ui/material_ui.dart`, not `package:flutter/material.dart`.
- Use `freezed` for data classes, `Equatable` for small sealed types, and `dartx` before writing a
  new extension. Prefer sealed classes, patterns and exhaustive `switch` expressions.
- In `pubspec.yaml`, list Flutter's own packages first, then a blank line, then the rest a–z.
- Comment only what the code cannot say.

## UI

- Build screens from `AppScaffold` and `AppButton`, bottom sheets from `AppSheet`, dialogs from `AppDialog`, and inputs from
  `AppTextField`, `AppDropdown`, `AppDateField`, `AppTimeField`, `AppSwitchField`, `AppMoneyField`,
  `AppOptionGroup` and `OptionPicker`. Parts of a sheet that take turns go in `AppTabs`.
  Style them, and any other Material widget, in `AppTheme` rather than where they are used.
- Pages and sheets add their own padding, inside what scrolls, so that content never stops short of the
  app bar. What stays above the page goes in the scaffold's `header`. A list in an `AppScaffold` with `hasPadding: false` uses `AppScaffold.padding` itself. In an
  `AppScaffold` or `AppSheet`, a part that reaches the edges, such as `AppSwitchField`, needs
  `hasSidePadding: false` and `SidePadding` around the rest. Buttons that stay in view go in the scaffold's `footer`.
- Two short inputs share a row with `SideBySide`. A required field starts empty with the hint "Select" and
  has a `validator`, rather than a value the user did not choose.
- End a page or sheet that has two buttons with `AppButtonRow`: the main one, and a
  `tonal` Back or an `errorTonal` Remove.
- Use `AppIconButton` for an action shown as an icon, and `AppChoiceButton` (or `OptionPicker`, for a
  labeled set) to pick one of several. For short text use `AppActionChip` and `AppChoiceChip`, and
  `AppCardTile` for an item of a list. Put rows that belong together in an `AppTileGroup` of `AppTile`s, such as
  in the settings, other grouped content in an `AppCard`, and a question or notice with buttons in an
  `AppMessageCard`. With `onClose`, the user can close it.
- Shared widgets and snack bars already play an `AppHaptic`. Pass `haptic:` to a button that means more
  than a tap, and wrap the callback of any other tappable widget in `AppHaptic.tap.on(...)`.
- A tile that opens something outside the app ends in `TileChevron(outside: true)`. Web pages are a `ProjectLink`.
- Show a state with `AppStatusBadge`, and any other small detail with `AppTag`.
- Open them with `showAppSheet` and `showAppDialog`. A dialog is one short question. Anything longer is a sheet.
  A form longer than the screen, such as a weekly menu, is a page of its own, with its buttons in the `footer`.
- Ask with `showConfirmDialog` before removing something. If the title says it all, leave out the message.
- Field labels stay above the field. Do not use Material's floating `labelText`.
- Put every input in a `Form`, and check its key with `validate()` from `form_extensions.dart` before
  submitting.
- Give `AppTextField` its `autofillHints` whenever the device may know the value.
- Show a running action with `isLoading` on its `AppButton`. A null `onPressed` disables the button.
- Look things up through `context`: `theme`, `colorScheme`, `textTheme`, `isDarkMode`, `width`, `height`,
  `textScaler`, `hasNoAnimations`, `localizations` and `navigator`. Do not call `Theme.of`, `MediaQuery.sizeOf`,
  `MaterialLocalizations.of` or `Navigator.of` in widgets. `test/design_rules_test.dart` checks this, and that
  no widget has colors, radii, sizes or gaps of its own.
- Never hard-code colors. Use theme defaults, then `context.colorScheme`, then `context.colors` for
  palette colors that Material has no role for. Error text is `context.colors.errorMessage.text`:
  `colorScheme.error` is too dark for text in dark mode. Add new colors to `AppColors` for
  both light and dark.
- Use `context.textTheme`, `AppSpacing`, `AppRadius` and `AppSizes`, not raw font sizes, gaps or radii.
- All text is Figtree, from `AppTextTheme`. It is bundled for offline use, so a new weight needs its
  file in `assets/google_fonts/`.
- Keep text in the feature's strings file, or in `AppStrings` if shared. Keep image paths in
  `AppAssets`, and icons in `AppIcons`, named by what they mean. Never use `Icons` or an asset path elsewhere.
- Every widget is a public class in a file of its own, in the feature's `widgets` folder. One that several
  features use goes in `core/common/widgets/`. Do not write private widgets, or methods that return widgets.
- Use `spacing:` on `Row` and `Column` when gaps are equal.
- Build long lists with `ListView.builder` or `ListView.separated`, with stable keys.
- Show loaded data with `AsyncView`, and failed actions with `ref.showErrorsOf`. A sheet covers that snack bar,
  so wrap a button that runs its action in a sheet in `ErrorBelow`. Show other messages with
  `context.showSnackBar(message, type: ...)`.
- A page that needs data before it knows its own title or buttons is an `AsyncPage`. If what it is about is gone, show
  `NotFoundPage`, never an empty page. What is wrong with a part of a form is an `ErrorText`. Other content that
  cannot show is an `ErrorMessage`, with one thing to do about it in `onAction`.
- While data loads, `AsyncView` shimmers as a `ListSkeleton`. Pass `loading:` where the content has another
  shape, built from `AppSkeleton`. Use `AppSkeleton.partial` to show what is known, such as dates, and wrap only
  what is not in `Skeleton.replace` with a `Bone`. A shimmer never has colors of its own. One line of text that
  loads by itself is a `LoadingText`, never an empty text or a guess.
- Pages that the user swipes through, such as the months of the calendar, are `SwipePages`. `PageSwiper` alone follows the
  finger, also in the `BannerCarousel`. Give buttons that do the same, as not everyone can swipe.
- Every banner is an `AppMessageCard` with one solid button and an X in the corner. Home and the settings show theirs
  in a `BannerCarousel`, one at a time in the same place, which slides on by itself and always forward.
- `settingsBannerProvider` picks each `SettingsBanner`. For another offer in the settings, add a value there.
- `HomeNotices` picks those on home. Closing an offer there declines it for good. What is still open is a
  `HomeNotice`, such as a question or the sync offer, which opens as a sheet by itself (`SyncOfferOpener`).
- `BannerClosing` alone decides when a closed `SettingsBanner` or `HomeNotice` comes back.
- Finish startup work in `AppBootstrap` behind the native splash, not on a loading screen. What home needs goes
  in `homeReadyProvider`.
- Watch a provider in the smallest widget that shows it, with `select` for a part of it. Use a `StatefulWidget`
  only for what the widget itself owns, such as a controller or the month that shows.
- Check screens in light and dark mode, with large text, and on small screens.

## Tests

- Use `flutter_test` and `mocktail`. Mock services to test data sources, data sources to test
  repositories, and repositories to test screens. For drift, use an in-memory database instead of a mock, with the data sources of
  `test/local_data_sources.dart`.
- Test whole flows with `TestApp` in `test/app/`: the real app on its own database, with a `FakeSyncServer`.
- `two_phones_test.dart` also runs against the real backend, as its README says. Do that after changing either side.

## Git

- Commit each finished piece of work in logical groups, once `flutter analyze` and `flutter test`
  pass.
- Ask before pushing.
- Commit generated `*.g.dart` and `*.freezed.dart` files. Never commit secrets: `Env` holds public
  values only.

## Reviewers

Three read-only agents in `.claude/agents/` check finished work: `structure-reviewer` (folders, files
and layers), `flow-reviewer` (how things work and whether the approach is sound) and
`ui-cleanup-reviewer` (dead code, duplication and use of the shared widgets, theme and tokens).
