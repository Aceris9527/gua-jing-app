enum ShakeEventSignal { none, started, stopped }

class ShakeGestureAnalyzer {
  ShakeGestureAnalyzer({
    this.startThreshold = 12.0,
    this.continueThreshold = 6.5,
    this.quietThreshold = 2.5,
    this.stopWindow = const Duration(milliseconds: 700),
    this.hitWindow = const Duration(milliseconds: 300),
    this.minHits = 2,
  });

  final double startThreshold;
  final double continueThreshold;
  final double quietThreshold;
  final Duration stopWindow;
  final Duration hitWindow;
  final int minHits;

  bool _active = false;
  int _strongHits = 0;
  DateTime? _lastStrongAt;
  DateTime? _lastMovementAt;

  bool get isActive => _active;

  void reset() {
    _active = false;
    _strongHits = 0;
    _lastStrongAt = null;
    _lastMovementAt = null;
  }

  ShakeEventSignal ingest({
    required double magnitude,
    required DateTime timestamp,
  }) {
    if (magnitude >= startThreshold) {
      if (_lastStrongAt != null &&
          timestamp.difference(_lastStrongAt!) <= hitWindow) {
        _strongHits += 1;
      } else {
        _strongHits = 1;
      }
      _lastStrongAt = timestamp;
      _lastMovementAt = timestamp;

      if (!_active && _strongHits >= minHits) {
        _active = true;
        return ShakeEventSignal.started;
      }
      return ShakeEventSignal.none;
    }

    if (_active && magnitude >= continueThreshold) {
      _lastMovementAt = timestamp;
      return ShakeEventSignal.none;
    }

    if (_active &&
        _lastMovementAt != null &&
        magnitude <= quietThreshold &&
        timestamp.difference(_lastMovementAt!) >= stopWindow) {
      reset();
      return ShakeEventSignal.stopped;
    }

    return ShakeEventSignal.none;
  }
}
