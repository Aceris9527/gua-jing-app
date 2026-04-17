import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../divination/domain/divination_topic.dart';
import '../../result/data/hexagram_repository.dart';
import '../../result/data/interpretation_repository.dart';
import '../domain/daily_reading_entry.dart';

final dailyReadingRepositoryProvider = Provider<DailyReadingRepository>((ref) {
  return DailyReadingRepository(
    hexagramRepository: ref.watch(hexagramRepositoryProvider),
    interpretationRepository: ref.watch(interpretationRepositoryProvider),
  );
});

class DailyReadingRepository {
  DailyReadingRepository({
    required HexagramRepository hexagramRepository,
    required InterpretationRepository interpretationRepository,
  }) : _hexagramRepository = hexagramRepository,
       _interpretationRepository = interpretationRepository;

  final HexagramRepository _hexagramRepository;
  final InterpretationRepository _interpretationRepository;

  Future<DailyReadingEntry> getToday() async {
    final now = DateTime.now();
    final key = 'daily-reading-${_dateKey(now)}';
    final preferences = await SharedPreferences.getInstance();
    final definitions = await _hexagramRepository.getAll();
    final cachedCode = preferences.getString(key);
    final code =
        cachedCode ??
        definitions[_stableIndex(_dateKey(now), definitions.length)].code;
    await preferences.setString(key, code);
    final hexagram = await _hexagramRepository.requireByCode(code);
    final interpretation = await _interpretationRepository.getByHexagram(
      primary: code,
      changed: code,
      topic: DivinationTopic.general,
    );
    return DailyReadingEntry(
      date: now,
      hexagram: hexagram,
      interpretation: interpretation,
    );
  }

  int _stableIndex(String value, int length) {
    final hash = value.codeUnits.fold<int>(0, (acc, item) => acc + item);
    return hash % length;
  }

  String _dateKey(DateTime dateTime) {
    final month = dateTime.month.toString().padLeft(2, '0');
    final day = dateTime.day.toString().padLeft(2, '0');
    return '${dateTime.year}-$month-$day';
  }
}
