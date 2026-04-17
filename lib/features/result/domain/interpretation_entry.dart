class InterpretationEntry {
  const InterpretationEntry({
    required this.hexagramCode,
    required this.topic,
    required this.summary,
    required this.detail,
    required this.tags,
    this.isFallback = false,
  });

  final String hexagramCode;
  final String topic;
  final String summary;
  final String detail;
  final List<String> tags;
  final bool isFallback;

  factory InterpretationEntry.fromJson(Map<String, dynamic> json) {
    return InterpretationEntry(
      hexagramCode: (json['hexagramCode'] as String?) ?? '',
      topic: json['topic'] as String,
      summary: json['summary'] as String,
      detail: json['detail'] as String,
      tags: ((json['tags'] as List<dynamic>?) ?? <dynamic>[])
          .map((item) => item as String)
          .toList(),
      isFallback: (json['isFallback'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hexagramCode': hexagramCode,
      'topic': topic,
      'summary': summary,
      'detail': detail,
      'tags': tags,
      'isFallback': isFallback,
    };
  }
}
