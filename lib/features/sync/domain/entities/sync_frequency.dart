/// How often a device syncs by itself.
enum SyncFrequency {
  everyChange,
  daily(interval: Duration(days: 1)),
  weekly(interval: Duration(days: 7)),
  manual;

  const SyncFrequency({this.interval});

  final Duration? interval;
}
