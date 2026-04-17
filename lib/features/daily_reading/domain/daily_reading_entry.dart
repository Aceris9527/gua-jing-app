import '../../result/domain/hexagram_definition.dart';
import '../../result/domain/interpretation_entry.dart';

class DailyReadingEntry {
  const DailyReadingEntry({
    required this.date,
    required this.hexagram,
    required this.interpretation,
  });

  final DateTime date;
  final HexagramDefinition hexagram;
  final InterpretationEntry interpretation;
}
