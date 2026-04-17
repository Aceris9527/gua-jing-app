import 'package:flutter_test/flutter_test.dart';
import 'package:gua_jing_app/features/divination/application/divination_engine.dart';
import 'package:gua_jing_app/features/divination/domain/coin_throw.dart';
import 'package:gua_jing_app/features/result/domain/hexagram_definition.dart';

void main() {
  final lookup = {
    '111111': const HexagramDefinition(
      code: '111111',
      name: '乾为天',
      palace: '乾宫',
    ),
    '111110': const HexagramDefinition(
      code: '111110',
      name: '天风姤',
      palace: '乾宫',
    ),
  };

  group('DivinationEngine', () {
    test('maps static lines to known primary hexagram', () {
      final engine = DivinationEngine(definitions: lookup);
      final result = engine.generate(
        [
          _round(1, [false, false, true]),
          _round(2, [true, true, false]),
          _round(3, [true, true, false]),
          _round(4, [true, true, false]),
          _round(5, [true, true, false]),
          _round(6, [true, true, false]),
        ].expand((item) => item).toList(),
      );

      expect(result.primaryCode, '111110');
      expect(result.primaryName, '天风姤');
      expect(result.changedCode, '111110');
      expect(result.changingLines, isEmpty);
    });

    test('tracks changing lines and changed hexagram', () {
      final engine = DivinationEngine(definitions: lookup);
      final result = engine.generate(
        [
          _round(1, [true, true, true]),
          _round(2, [true, true, false]),
          _round(3, [true, true, false]),
          _round(4, [true, true, false]),
          _round(5, [true, true, false]),
          _round(6, [true, true, false]),
        ].expand((item) => item).toList(),
      );

      expect(result.primaryCode, '111111');
      expect(result.primaryName, '乾为天');
      expect(result.changedCode, '111110');
      expect(result.changedName, '天风姤');
      expect(result.changingLines, [1]);
    });
  });
}

List<CoinThrow> _round(int round, List<bool> values) {
  return [
    for (var index = 0; index < values.length; index++)
      CoinThrow(round: round, coinIndex: index, isYang: values[index]),
  ];
}
