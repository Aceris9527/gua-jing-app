import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gua_jing_app/features/divination/domain/divination_topic.dart';
import 'package:gua_jing_app/features/result/data/interpretation_repository.dart';

void main() {
  test(
    'falls back to topic default when specific hexagram is missing',
    () async {
      final repository = InterpretationRepository(
        bundle: _StringAssetBundle('''
{
  "defaults": [
    {
      "topic": "career",
      "summary": "默认事业摘要",
      "detail": "默认事业解读",
      "tags": ["事业", "默认"]
    }
  ],
  "entries": []
}
'''),
      );

      final entry = await repository.getByHexagram(
        primary: '111111',
        changed: '111110',
        topic: DivinationTopic.career,
      );

      expect(entry.hexagramCode, '111111');
      expect(entry.summary, '默认事业摘要');
      expect(entry.detail, '默认事业解读');
      expect(entry.tags, ['事业', '默认']);
      expect(entry.isFallback, isTrue);
    },
  );
}

class _StringAssetBundle extends CachingAssetBundle {
  _StringAssetBundle(this.contents);

  final String contents;

  @override
  Future<ByteData> load(String key) async {
    throw UnimplementedError(
      'Binary asset loading is not needed in this test.',
    );
  }

  @override
  Future<String> loadString(String key, {bool cache = true}) async => contents;
}
