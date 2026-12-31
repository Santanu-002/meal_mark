/// What home asks or tells the user until they close it, which is not an answer.
/// It comes back after a while.
enum HomeNotice {
  syncOffer('sync_offer'),
  holiday('home_holiday'),
  gap('home_gap');

  const HomeNotice(this.key);

  /// The name that its closing is saved under.
  final String key;
}
