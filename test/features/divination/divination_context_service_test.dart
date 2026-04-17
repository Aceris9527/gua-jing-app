import 'package:flutter_test/flutter_test.dart';
import 'package:gua_jing_app/core/services/divination_context_service.dart';

void main() {
  test('builds solar, timezone and lunar snapshot strings', () {
    const service = DivinationContextService();
    final now = DateTime(2026, 4, 16, 9, 8, 7);

    final snapshot = service.buildSnapshot(now: now);

    expect(snapshot.solarLabel, '2026-04-16 09:08:07');
    expect(snapshot.timezoneLabel, contains('UTC'));
    expect(snapshot.lunarLabel, contains('年'));
    expect(snapshot.lunarLabel, contains('月'));
    expect(snapshot.lunarLabel, contains('日'));
    expect(snapshot.lunarLabel, contains('时'));
  });
}
