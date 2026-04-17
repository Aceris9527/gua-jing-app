import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gua_jing_app/features/divination/domain/divination_context_details.dart';
import 'package:gua_jing_app/features/divination/domain/divination_topic.dart';
import 'package:gua_jing_app/features/divination/domain/line_result.dart';
import 'package:gua_jing_app/features/history/data/divination_history_repository.dart';
import 'package:gua_jing_app/features/result/domain/hexagram_result.dart';
import 'package:gua_jing_app/features/result/domain/interpretation_entry.dart';

void main() {
  test(
    'saves and lists history entries in reverse chronological order',
    () async {
      SharedPreferences.setMockInitialValues({});
      final preferences = await SharedPreferences.getInstance();
      final repository = DivinationHistoryRepository(preferences: preferences);

      await repository.save(
        result: _buildResult(
          primaryName: '第一卦',
          generatedAt: DateTime(2026, 4, 16, 8),
        ),
        interpretation: _buildInterpretation('第一条摘要'),
        contextDetails: _buildContext('上海'),
      );
      await repository.save(
        result: _buildResult(
          primaryName: '第二卦',
          generatedAt: DateTime(2026, 4, 16, 9),
        ),
        interpretation: _buildInterpretation('第二条摘要'),
        contextDetails: _buildContext('北京'),
      );

      final entries = await repository.list();

      expect(entries, hasLength(2));
      expect(entries.first.result.primaryName, '第二卦');
      expect(entries.first.contextDetails?.locationLabel, '北京');
      expect(entries.last.result.primaryName, '第一卦');
    },
  );

  test('can read history by id', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final repository = DivinationHistoryRepository(preferences: preferences);
    final result = _buildResult(
      primaryName: '乾为天',
      generatedAt: DateTime(2026, 4, 16, 10, 30),
    );

    await repository.save(
      result: result,
      interpretation: _buildInterpretation('摘要'),
      contextDetails: _buildContext('杭州'),
    );

    final entry = await repository.getById(
      result.generatedAt.microsecondsSinceEpoch.toString(),
    );

    expect(entry, isNotNull);
    expect(entry!.result.primaryName, '乾为天');
    expect(entry.contextDetails?.locationLabel, '杭州');
  });
}

HexagramResult _buildResult({
  required String primaryName,
  required DateTime generatedAt,
}) {
  return HexagramResult(
    primaryCode: '111111',
    primaryName: primaryName,
    changedCode: '111110',
    changedName: '天风姤',
    lines: const [
      LineResult(index: 0, value: 9, isYang: true, isChanging: true),
    ],
    changingLines: const [0],
    question: '测试问题',
    topic: DivinationTopic.general,
    generatedAt: generatedAt,
  );
}

InterpretationEntry _buildInterpretation(String summary) {
  return InterpretationEntry(
    hexagramCode: '111111',
    topic: 'general',
    summary: summary,
    detail: '详细解读',
    tags: const ['测试'],
  );
}

DivinationContextDetails _buildContext(String location) {
  return DivinationContextDetails(
    capturedAt: DateTime(2026, 4, 16, 9),
    timezoneLabel: 'CST (UTC+08:00)',
    solarLabel: '2026-04-16 09:00:00',
    lunarLabel: '丙午年 庚辰月 甲子日 巳时',
    locationLabel: location,
    country: '中国',
    administrativeArea: '测试省',
    locality: location,
  );
}
