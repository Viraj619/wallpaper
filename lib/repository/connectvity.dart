import 'dart:async';
import 'dart:io';


typedef InternetStatusCallback = void Function(bool hasInternet);

class InternetChecker{
  /// Timer for periodic checks
  Timer? _timer;

  /// Current internet status
  bool hasInternet = false;

  /// How often to check internet
  final Duration interval;

  /// Callback when status changes
  final InternetStatusCallback onStatusChange;

  InternetChecker({
    required this.onStatusChange,
    this.interval = const Duration(seconds: 3),
  });

  /// Start checking internet periodically
  void start() {
    _checkInternet(); // initial check
    _timer = Timer.periodic(interval, (_) => _checkInternet());
  }

  /// Stop the periodic check
  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  /// Manual check
  Future<void> _checkInternet() async {
    final connected = await checkInternet();
    if (connected != hasInternet) {
      hasInternet = connected;
      onStatusChange(connected);
    }
  }

  /// Pure Dart internet check
  Future<bool> checkInternet() async {
    try {
      final lookup = await InternetAddress.lookup('google.com')
          .timeout(const Duration(seconds: 2));
      return lookup.isNotEmpty && lookup[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}
