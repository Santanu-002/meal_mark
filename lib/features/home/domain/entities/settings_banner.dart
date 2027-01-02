/// What the settings may offer at the top, in this order.
enum SettingsBanner {
  /// To guests, who have no backup.
  signIn,

  /// To those who signed in, but were never asked about sync.
  sync,

  /// To those whose meals are marked automatically, if the phone does not let
  /// the app tell them.
  notifications,
}
