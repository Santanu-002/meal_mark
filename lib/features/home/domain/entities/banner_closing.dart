import 'package:equatable/equatable.dart';

/// When the user closed a banner. It stays away for a while, not forever.
class BannerClosing extends Equatable {
  const BannerClosing({required this.at, required this.launch});

  static const _days = Duration(days: 2);
  static const _launches = 3;

  final DateTime at;

  /// How many times the app was opened by then.
  final int launch;

  /// Whether the banner may show again. After [_days] or [_launches], whichever
  /// comes first.
  bool isOver(DateTime now, {required int launch}) =>
      now.difference(at) >= _days || launch - this.launch >= _launches;

  @override
  List<Object?> get props => [at, launch];
}
