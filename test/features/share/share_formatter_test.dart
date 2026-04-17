import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:gua_jing_app/features/divination/domain/divination_topic.dart';
import 'package:gua_jing_app/features/divination/domain/line_result.dart';
import 'package:gua_jing_app/features/result/domain/hexagram_result.dart';
import 'package:gua_jing_app/features/result/domain/interpretation_entry.dart';
import 'package:gua_jing_app/features/share/application/share_formatter.dart';
import 'package:gua_jing_app/l10n/app_localizations.dart';

void main() {
  test('builds sanitized share payload', () async {
    const formatter = ShareFormatter();
    final l10n = await AppLocalizations.delegate.load(const Locale('zh'));
    final result = HexagramResult(
      primaryCode: '111111',
      primaryName: '乾为天',
      changedCode: '111110',
      changedName: '天风姤',
      lines: const <LineResult>[],
      changingLines: const <int>[1],
      question: '这次合作一定能成吗？',
      topic: DivinationTopic.general,
      generatedAt: DateTime(2026, 4, 16),
    );
    const interpretation = InterpretationEntry(
      hexagramCode: '111111',
      topic: 'general',
      summary: '一定会有机会。',
      detail: '这不是绝对结果，但可以继续推进。',
      tags: ['测试'],
    );

    final payload = formatter.build(result, interpretation, l10n: l10n);

    expect(payload.subject, '卦境 | 乾为天');
    expect(payload.text, contains('更适合会有机会'));
    expect(payload.text, contains('这不是较为明确结果'));
  });
}
