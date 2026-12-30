/// Every screen's address. Navigate with `context.pushNamed(AppRoute.x.name)`.
enum AppRoute {
  home('/'),
  day('/day/:$dateParameter'),
  settings('/settings'),
  meals('/settings/meals'),
  vendors('/settings/providers'),
  welcome('/welcome'),
  registration('/registration'),
  survey('/survey');

  const AppRoute(this.path);

  static const dateParameter = 'date';

  final String path;
}
