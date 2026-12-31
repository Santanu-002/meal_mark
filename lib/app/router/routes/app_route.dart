/// Every screen's address. Navigate with `context.pushNamed(AppRoute.x.name)`.
enum AppRoute {
  home('/'),
  day('/day/:$dateParameter'),
  settings('/settings'),
  meals('/settings/meals'),
  vendors('/settings/providers'),
  vendor('/settings/provider'),
  daysOff('/settings/days-off'),
  calendarSettings('/settings/calendar'),
  welcome('/welcome'),
  registration('/registration'),
  survey('/survey'),
  surveyVendor('/survey/provider');

  const AppRoute(this.path);

  static const dateParameter = 'date';

  /// In the query of a vendor to edit. Without it, one is added.
  static const idParameter = 'id';

  final String path;
}
