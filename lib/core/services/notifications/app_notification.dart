/// A notification for the phone to show at a set time.
typedef AppNotification = ({
  /// Another one with the same ID replaces it.
  int id,
  String title,
  String body,
  DateTime at,

  /// Comes back when the user opens it.
  String? payload,
});
