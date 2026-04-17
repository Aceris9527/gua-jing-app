import 'package:flutter_test/flutter_test.dart';
import 'package:gua_jing_app/features/divination/application/shake_gesture_analyzer.dart';

void main() {
  test('detects shake start and stop after quiet window', () {
    final analyzer = ShakeGestureAnalyzer();
    final startedAt = DateTime(2026, 4, 16, 12, 0, 0);

    expect(
      analyzer.ingest(magnitude: 12.8, timestamp: startedAt),
      ShakeEventSignal.none,
    );
    expect(
      analyzer.ingest(
        magnitude: 13.6,
        timestamp: startedAt.add(const Duration(milliseconds: 120)),
      ),
      ShakeEventSignal.started,
    );
    expect(analyzer.isActive, isTrue);

    expect(
      analyzer.ingest(
        magnitude: 1.4,
        timestamp: startedAt.add(const Duration(milliseconds: 420)),
      ),
      ShakeEventSignal.none,
    );
    expect(
      analyzer.ingest(
        magnitude: 1.2,
        timestamp: startedAt.add(const Duration(milliseconds: 980)),
      ),
      ShakeEventSignal.stopped,
    );
    expect(analyzer.isActive, isFalse);
  });
}
