import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_exception.dart';
import '../domain/hexagram_definition.dart';

final hexagramRepositoryProvider = Provider<HexagramRepository>((ref) {
  return HexagramRepository(bundle: rootBundle);
});

class HexagramRepository {
  HexagramRepository({required AssetBundle bundle}) : _bundle = bundle;

  final AssetBundle _bundle;
  List<HexagramDefinition>? _cache;

  Future<List<HexagramDefinition>> getAll() async {
    if (_cache != null) {
      return _cache!;
    }
    final raw = await _bundle.loadString('assets/data/hexagrams.json');
    final decoded = jsonDecode(raw) as List<dynamic>;
    _cache = decoded
        .map(
          (item) => HexagramDefinition.fromJson(item as Map<String, dynamic>),
        )
        .toList();
    return _cache!;
  }

  Future<Map<String, HexagramDefinition>> getLookup() async {
    final items = await getAll();
    return {for (final item in items) item.code: item};
  }

  Future<HexagramDefinition> requireByCode(String code) async {
    final lookup = await getLookup();
    final item = lookup[code];
    if (item == null) {
      throw AppException('未找到卦象映射: $code');
    }
    return item;
  }
}
