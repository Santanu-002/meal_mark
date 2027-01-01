# Meal Mark: progress so far

Meal Mark is an Android app for tracking meals from tiffin services, messes and cooks, and what is owed for them.
It works offline and as a guest. With a Google account, the data is also kept on our server.

*Last updated: 31 December 2026, evening.*

## At a glance

| Part | State |
|---|---|
| App (`meal_mark/`, Flutter) | Phases 1 to 6 are written, 154 commits |
| Server (`backend/`, FastAPI) | Live at https://mealmark-bakend.fastapicloud.dev, 15 commits |
| Database (Supabase) | All 13 tables are in place and still empty |
| Automated tests | App: 459, plus 10 against the real server code. Server: 117. All pass |
| On a real phone | **Notifications and sync have not been tried yet** |
| Android build | Phase 6 builds, 23.8 MB. It is in `meal_mark/build/app/outputs/flutter-apk/app-release.apk` |
| Still running | Three code reviews of phase 6 |

## What the app can do

**Getting started**
- Google sign-in, or skip it and use the app as a guest
- A short survey: name, meals, providers, payments, how to mark, days off, and sync for signed-in users
- The survey continues where it stopped if the app is closed

**Meals**
- Any meals, each with its own provider, time and plates, also different by weekday
- Month and week calendar that you swipe through, filtered by provider. Days off have a red date, and a legend
  explains the colors
- An icon and a color for each meal and provider. Without one, the app picks a meal's color
- Home greets you by name, by the time of day
- Mark a meal as eaten or skipped, change plates, price or provider, and give an optional reason
- Every change is kept in that day's history

**Automatic marking and days off**
- Meals are marked by themselves after their time, with a delay you choose for all of them or for each
- The app never replaces a mark that already exists, and asks first after a gap of more than 7 days
- Days off, alternate Saturdays, other times for one date, and "I'm away"

**Payments**
- Per plate, weekly menu with daily prices, or a fixed amount for each bill
- Paid in advance, paid later, or old dues. Due and Advance are shown separately
- Bills day by day, and a way to match the provider's total
- A late price change shows what it does to old meals before it is saved

**Notifications**
- "Lunch marked as eaten" arrives even if the app is closed
- Off by default, and handles permission that was refused or blocked

**Sync and backup**
- Everything is saved on the phone first, and the user never waits for the internet
- After every change, once a day, once a week, or only by hand, with **Sync now** and a list of recent syncs
- Signing in on a new phone brings everything back

## How it was built

| When | Step |
|---|---|
| 29–30 Dec | Server, database, Google sign-in, app structure, themes, icon, welcome page, shared widgets |
| 30 Dec | **Phase 1:** meals, providers, marking by hand, survey, settings |
| 31 Dec | **Phase 2:** automatic marking and days off |
| 31 Dec | **Phase 3:** payments, dues and advances |
| 31 Dec | **Phase 4:** weekly menus and bills |
| 31 Dec | Home page polish, loading states and faster saving |
| 31 Dec | **Phase 5:** notifications |
| 31 Dec | **Phase 6:** sync and backup |

## How sync works

1. A change is saved on the phone, together with a note that it still has to be sent.
2. The sync worker wakes up by itself. It first gets what is new from the server, then sends what is waiting.
3. If that fails, it tries again after 30 seconds, then waits longer each time, up to 15 minutes.

| The app is… | What happens |
|---|---|
| Open | Changes are sent about 3 seconds later |
| Left | Whatever is waiting is sent at once |
| Closed or offline | An Android job sends it once there is internet. Android picks the exact moment |

**If two phones change the same thing**

| Conflict | Result |
|---|---|
| Changed by the user, and by the app | The user's change stays |
| Changed by the user on both phones | The later change stays |
| Different days or meals | No conflict, both stay |

**Signing in**

| Who signs in | What they see |
|---|---|
| Used the app on another phone | A progress line, then the home page. No survey |
| Someone new | The normal survey, straight from the welcome page |
| A guest with meals, and a new account | Their meals move to the account. Sync is offered in a sheet on home, and in the settings |
| A guest with meals, and an account that has meals too | A question about which to keep. The other side is deleted, with its name and picture |
| Someone who turns sync on later, and an account that has meals too | The same question |

## Main decisions

- **The app talks only to our server.** Only the server can read or change the database tables.
- **Normal tables on the server.** They have the same columns as on the phone, plus the owner in every key, so no
  account can touch another's rows.
- **Change the server first.** When an app table gets a new column, the server needs it before the new app is released.
- **Turning sync off keeps the server's copy.**
- **Meals and providers are archived, never deleted,** because past days still need them. Only choosing between the
  phone and a backup deletes the other one.
- **What is on the phone comes first.** Signing in only gives it a backup.
- **The phone never says whose data it is.** The owner always comes from the sign-in, never from what the phone sends.
- **Hosted Supabase is used directly** until the first launch.

## What is left

**Now**
- [x] Build the phase 6 app for Android
- [ ] Fix what the three code reviews find
- [ ] Commit one last change: home shows one offer card at a time
- [ ] Push the newest commits to GitHub (4 in the app, 1 in the server)

**Try on a phone**
- [ ] Notifications with the app closed, and after a restart
- [ ] Sync, then sign in on a second phone or after reinstalling
- [ ] Make a change in flight mode, swipe the app away, turn the internet on, and later check **Recent syncs**
- [ ] Check that you are still signed in the next day
- [ ] Battery settings on realme, which can delay background work

**Before real users join**
- [ ] Change the database password, because it was once posted in chat
- [ ] Add **Delete account**, and a web page to ask for it, which Google Play requires
- [ ] Privacy policy and Play Store data form: they must say that meals and payments are stored on our server
- [ ] Think about the server's sleep: the first request after a quiet time took more than 25 seconds

**Later, if asked for**
- Reminders for people who mark by hand
- Meal packs with a count, deposits, and sharing a bill

## Useful commands

```sh
# App, in meal_mark/
flutter analyze
flutter test

# Server, in backend/
uv run pytest
uv run fastapi deploy
```

More detail is in `meal_mark/CLAUDE.md` (structure and rules) and `backend/README.md` (server and sync).
