import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/storage/shared_preferences_provider.dart';
import '../../divination/domain/divination_context_details.dart';
import '../../result/domain/hexagram_result.dart';
import '../../result/domain/interpretation_entry.dart';
import '../domain/divination_history_entry.dart';
import 'divination_history_snapshot_codec.dart';

final divinationHistoryRepositoryProvider =
    Provider<DivinationHistoryRepository>((ref) {
      return DivinationHistoryRepository(
        preferences: ref.watch(sharedPreferencesProvider),
      );
    });

final divinationHistoryListProvider =
    FutureProvider<List<DivinationHistoryEntry>>((ref) {
      return ref.watch(divinationHistoryRepositoryProvider).list();
    });

final divinationHistoryEntryProvider =
    FutureProvider.family<DivinationHistoryEntry?, String>((ref, id) {
      return ref.watch(divinationHistoryRepositoryProvider).getById(id);
    });

class DivinationHistoryRepository {
  DivinationHistoryRepository({required SharedPreferences preferences})
    : _preferences = preferences;

  static const _storageKey = 'divination-history';

  final SharedPreferences _preferences;
  final DivinationHistorySnapshotCodec _codec =
      const DivinationHistorySnapshotCodec();

  Future<void> save({
    required HexagramResult result,
    required InterpretationEntry interpretation,
    DivinationContextDetails? contextDetails,
  }) async {
    final entries = await list();
    final entry = DivinationHistoryEntry(
      id: result.generatedAt.microsecondsSinceEpoch.toString(),
      createdAt: result.generatedAt,
      result: result,
      interpretation: interpretation,
      contextDetails: contextDetails,
    );
    final nextEntries = [entry, ...entries];
    await _preferences.setString(_storageKey, _codec.encode(nextEntries));
  }

  Future<List<DivinationHistoryEntry>> list() async {
    return _codec.decode(_preferences.getString(_storageKey));
  }

  Future<DivinationHistoryEntry?> getById(String id) async {
    final entries = await list();
    for (final entry in entries) {
      if (entry.id == id) {
        return entry;
      }
    }
    return null;
  }
}
