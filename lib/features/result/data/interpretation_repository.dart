import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/errors/app_exception.dart';
import '../../divination/domain/divination_topic.dart';
import '../domain/interpretation_entry.dart';

final interpretationRepositoryProvider = Provider<InterpretationRepository>((
  ref,
) {
  return InterpretationRepository(bundle: rootBundle);
});

class InterpretationRepository {
  InterpretationRepository({required AssetBundle bundle}) : _bundle = bundle;

  final AssetBundle _bundle;
  Map<String, dynamic>? _cache;

  Future<InterpretationEntry> getByHexagram({
    required String primary,
    String? changed,
    required DivinationTopic topic,
  }) async {
    final data = await _load();
    final entries = (data['entries'] as List<dynamic>)
        .cast<Map<String, dynamic>>();
    final defaults = (data['defaults'] as List<dynamic>)
        .cast<Map<String, dynamic>>();

    final primaryEntry = _matchEntry(entries, primary, topic.id);
    if (primaryEntry != null) {
      return InterpretationEntry.fromJson(primaryEntry);
    }

    if (changed != null && changed.isNotEmpty) {
      final changedEntry = _matchEntry(entries, changed, topic.id);
      if (changedEntry != null) {
        return InterpretationEntry.fromJson(changedEntry);
      }
    }

    final defaultEntry = defaults.firstWhere(
      (item) => item['topic'] == topic.id,
      orElse: () => <String, dynamic>{
        'hexagramCode': primary,
        'topic': topic.id,
        'summary': AppStrings.fallbackSummary,
        'detail': AppStrings.fallbackDetail,
        'tags': const ['兜底', '观察', '行动'],
      },
    );

    return InterpretationEntry.fromJson({
      'hexagramCode': primary,
      ...defaultEntry,
      'isFallback': true,
    });
  }

  Map<String, dynamic>? _matchEntry(
    List<Map<String, dynamic>> entries,
    String hexagramCode,
    String topic,
  ) {
    for (final entry in entries) {
      if (entry['hexagramCode'] == hexagramCode && entry['topic'] == topic) {
        return entry;
      }
    }
    return null;
  }

  Future<Map<String, dynamic>> _load() async {
    if (_cache != null) {
      return _cache!;
    }
    final raw = await _bundle.loadString('assets/data/interpretations.json');
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      throw const AppException('解读数据格式错误');
    }
    _cache = decoded;
    return _cache!;
  }
}
