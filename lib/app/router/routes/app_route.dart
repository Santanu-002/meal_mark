/// Every screen's address. Navigate with `context.pushNamed(AppRoute.x.name)`.
enum AppRoute {
  home('/'),
  day('/day/:$dateParameter'),
  settings('/settings'),
  meals('/settings/meals'),
  vendors('/settings/providers'),
  vendor('/settings/provider'),
  vendorAccount('/settings/provider/account'),
  vendorPayment('/settings/provider/payment'),
  vendorMenu('/settings/provider/menu'),
  vendorBills('/settings/provider/bills'),
  bill('/settings/provider/bills/:$dateParameter'),
  daysOff('/settings/days-off'),
  marking('/settings/marking'),
  calendarSettings('/settings/calendar'),
  sync('/settings/sync'),
  welcome('/welcome'),
  registration('/registration'),
  survey('/survey'),
  surveyVendor('/survey/provider'),
  surveyPayment('/survey/payment');

  const AppRoute(this.path);

  static const dateParameter = 'date';

  /// The ID of a vendor, in the query. A page that edits vendors adds one
  /// without it.
  static const idParameter = 'id';

  /// The ID of a menu of that vendor, in the query. Without it, one is added.
  static const menuParameter = 'menu';

  final String path;
}
