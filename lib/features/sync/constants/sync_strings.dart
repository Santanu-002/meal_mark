import 'package:meal_mark/features/sync/domain/entities/account_opening.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';

/// Text for the sync feature.
abstract final class SyncStrings {
  static const title = 'Sync and backup';
  static const sync = 'Sync with my account';
  static const syncHelp =
      'Also saves your meals and payments on our servers, to use them on '
      'another phone.';
  static const syncNow = 'Sync now';
  static const syncing = 'Syncing…';
  static const isOff = 'Off';
  static const everythingIsSynced = 'Everything is synced';
  static const notSyncedYet = 'Not synced yet';

  static const frequency = 'How often';
  static const recent = 'Recent syncs';
  static const nothingNew = 'Nothing new';
  static const wasStopped = 'Stopped before it finished';

  static const opening = 'Setting up your account…';
  static const restoring = 'Getting your meals back…';
  static const openingHelp =
      'This can take a minute, and only happens once on this phone.';

  static String openingStepOf(AccountOpeningStep step) => switch (step) {
    AccountOpeningStep.checking => 'Checking your account',
    AccountOpeningStep.downloading => 'Downloading your data',
    AccountOpeningStep.saving => 'Saving to this phone',
    AccountOpeningStep.finishing => 'Finishing setup',
  };

  static const signInMessage =
      'Sign in to keep your meals in your account, and to use them on another '
      'phone.';

  static const offerTitle = 'Keep your meals in your account?';
  static const offerMessage =
      'If you lose or change this phone, sign in and they are back.';
  static const turnOn = 'Turn on sync';
  static const notNow = 'Not now';

  static const chooseTitle = 'Which meals do you want to use?';
  static const chooseMessage =
      'Your account already has meals from another phone. The ones you do not '
      'choose are put away, and past days keep them.';
  static const useAccount = 'The ones in my account';
  static const useDevice = 'The ones on this phone';

  static String waiting(int count) =>
      count == 1 ? '1 change is waiting' : '$count changes are waiting';

  static String refused(int count) => count == 1
      ? '1 change could not be synced'
      : '$count changes could not be synced';

  static String lastSynced(String moment) => 'Last synced $moment';

  static String retryAt(String time) => 'trying again at $time';

  static String attempt(int attempt) => 'try $attempt';

  static String resultOf(SyncRun run) => [
    if (run.sent > 0) '${run.sent} sent',
    if (run.received > 0) '${run.received} received',
    if (run.sent + run.received == 0) nothingNew,
  ].join(', ');

  static String frequencyOf(SyncFrequency frequency) => switch (frequency) {
    SyncFrequency.everyChange => 'After every change',
    SyncFrequency.daily => 'Once a day',
    SyncFrequency.weekly => 'Once a week',
    SyncFrequency.manual => 'Only when I tap Sync now',
  };

  static String causeOf(SyncCause cause) => switch (cause) {
    SyncCause.change => 'after a change',
    SyncCause.opened => 'app opened',
    SyncCause.timer => 'by itself',
    SyncCause.background => 'in the background',
    SyncCause.byHand => 'by you',
  };
}
