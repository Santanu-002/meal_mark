import 'package:meal_mark/features/home/domain/entities/day_part.dart';

/// Text for the home feature.
abstract final class HomeStrings {
  static const settings = 'Settings';
  static const yourMeals = 'Your meals';
  static const preferences = 'Preferences';
  static const account = 'Account';
  static const about = 'About';
  static const starOnGitHub = 'Star on GitHub';
  static const reportProblem = 'Report a problem';
  static const linkFailed = 'Could not open the page. Please try again.';
  static const copyright = '© 2027 Santanu Pramanik';

  static const turnOnNotifications = 'Turn on notifications';

  static const notificationsTitle = 'Know when your meals are marked';
  static const notificationsMessage =
      'Get a notification each time, so you can change it if you didn’t eat.';

  static String greetingFor(DayPart part) => switch (part) {
    DayPart.morning => 'Good morning',
    DayPart.afternoon => 'Good afternoon',
    DayPart.evening => 'Good evening',
  };

  /// Short, so that it fits beside the buttons of the app bar.
  static String greetingOf(String firstName, DayPart part) => switch (part) {
    DayPart.morning => 'Morning, $firstName',
    DayPart.afternoon => 'Afternoon, $firstName',
    DayPart.evening => 'Evening, $firstName',
  };

  static String bannerOf(int number, int count) => 'Message $number of $count';

  static String versionOf(String version) => 'Version $version';
}
