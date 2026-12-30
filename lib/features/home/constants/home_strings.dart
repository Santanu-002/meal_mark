/// Text for the home feature.
abstract final class HomeStrings {
  static const settings = 'Settings';

  static String greeting(String? name) =>
      name == null ? 'Hello!' : 'Hello, $name!';
}
