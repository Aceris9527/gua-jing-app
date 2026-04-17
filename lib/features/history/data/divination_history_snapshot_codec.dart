import 'dart:convert';

import '../domain/divination_history_entry.dart';

class DivinationHistorySnapshotCodec {
  const DivinationHistorySnapshotCodec();

  String encode(List<DivinationHistoryEntry> entries) {
    return jsonEncode({
      'version': 1,
      'entries': entries.map((entry) => entry.toJson()).toList(),
    });
  }

  List<DivinationHistoryEntry> decode(String? raw) {
    if (raw == null || raw.trim().isEmpty) {
      return const [];
    }

    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      return const [];
    }

    final items = decoded['entries'];
    if (items is! List<dynamic>) {
      return const [];
    }

    return items
        .whereType<Map<String, dynamic>>()
        .map(DivinationHistoryEntry.fromJson)
        .toList()
      ..sort((left, right) => right.createdAt.compareTo(left.createdAt));
  }
}
