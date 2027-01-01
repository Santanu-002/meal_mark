/// The part of the day to greet the user for. Evening lasts through the night,
/// because "Good night" says goodbye.
enum DayPart {
  morning(startHour: 4),
  afternoon(startHour: 12),
  evening(startHour: 17);

  const DayPart({required this.startHour});

  final int startHour;

  static DayPart at(DateTime time) => values.lastWhere(
    (part) => part.startHour <= time.hour,
    orElse: () => evening,
  );

  /// When the part after the one at [time] starts.
  static DateTime nextStartAfter(DateTime time) {
    final later = values.where((part) => part.startHour > time.hour);
    return later.isEmpty
        ? DateTime(time.year, time.month, time.day + 1, morning.startHour)
        : DateTime(time.year, time.month, time.day, later.first.startHour);
  }
}
