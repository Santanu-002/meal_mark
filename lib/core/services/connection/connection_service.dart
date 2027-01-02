import 'dart:async';
import 'dart:io';

/// Tells whether the phone has internet, before something that needs it.
class ConnectionService {
  const ConnectionService(this._host);

  /// Whom the app talks to.
  final String _host;

  static const _patience = Duration(seconds: 5);

  Future<bool> isOnline() async {
    try {
      final addresses = await InternetAddress.lookup(_host).timeout(_patience);
      return addresses.isNotEmpty;
    } on SocketException {
      return false;
    } on TimeoutException {
      return false;
    }
  }
}
