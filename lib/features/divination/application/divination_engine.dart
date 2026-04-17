import '../domain/coin_throw.dart';
import '../domain/line_result.dart';
import '../../result/domain/hexagram_definition.dart';
import '../../result/domain/hexagram_result.dart';
import '../domain/divination_topic.dart';

class DivinationEngine {
  DivinationEngine({required Map<String, HexagramDefinition> definitions})
    : _definitions = definitions;

  final Map<String, HexagramDefinition> _definitions;

  HexagramResult generate(List<CoinThrow> coinThrows) {
    if (coinThrows.length != 18) {
      throw ArgumentError('起卦需要 18 枚铜钱结果');
    }

    final lines = <LineResult>[];
    for (var round = 0; round < 6; round++) {
      final segment = coinThrows.skip(round * 3).take(3).toList();
      final yangCount = segment.where((item) => item.isYang).length;
      final isYang = yangCount >= 2;
      final isChanging = yangCount == 0 || yangCount == 3;
      final value = switch (yangCount) {
        3 => 9,
        2 => 7,
        1 => 8,
        _ => 6,
      };
      lines.add(
        LineResult(
          index: round,
          value: value,
          isYang: isYang,
          isChanging: isChanging,
        ),
      );
    }

    final primaryCode = lines.reversed
        .map((line) => line.isYang ? '1' : '0')
        .join();
    final changedCode = lines.reversed
        .map((line) => line.changedPolarity ? '1' : '0')
        .join();

    final primary = _definitions[primaryCode];
    final changed = _definitions[changedCode];
    if (primary == null || changed == null) {
      throw StateError('卦象映射缺失: $primaryCode / $changedCode');
    }

    return HexagramResult(
      primaryCode: primaryCode,
      primaryName: primary.name,
      changedCode: changedCode,
      changedName: changed.name,
      lines: lines,
      changingLines: lines
          .where((line) => line.isChanging)
          .map((line) => line.index + 1)
          .toList(),
      question: '',
      topic: DivinationTopic.general,
      generatedAt: DateTime.now(),
    );
  }
}
