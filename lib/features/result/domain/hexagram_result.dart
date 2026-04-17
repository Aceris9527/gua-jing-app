import '../../divination/domain/divination_topic.dart';
import '../../divination/domain/line_result.dart';

class HexagramResult {
  const HexagramResult({
    required this.primaryCode,
    required this.primaryName,
    required this.changedCode,
    required this.changedName,
    required this.lines,
    required this.changingLines,
    required this.question,
    required this.topic,
    required this.generatedAt,
  });

  final String primaryCode;
  final String primaryName;
  final String changedCode;
  final String changedName;
  final List<LineResult> lines;
  final List<int> changingLines;
  final String question;
  final DivinationTopic topic;
  final DateTime generatedAt;

  HexagramResult copyWith({
    String? question,
    DivinationTopic? topic,
    DateTime? generatedAt,
  }) {
    return HexagramResult(
      primaryCode: primaryCode,
      primaryName: primaryName,
      changedCode: changedCode,
      changedName: changedName,
      lines: lines,
      changingLines: changingLines,
      question: question ?? this.question,
      topic: topic ?? this.topic,
      generatedAt: generatedAt ?? this.generatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'primaryCode': primaryCode,
      'primaryName': primaryName,
      'changedCode': changedCode,
      'changedName': changedName,
      'lines': lines.map((item) => item.toJson()).toList(),
      'changingLines': changingLines,
      'question': question,
      'topic': topic.id,
      'generatedAt': generatedAt.toIso8601String(),
    };
  }

  factory HexagramResult.fromJson(Map<String, dynamic> json) {
    return HexagramResult(
      primaryCode: json['primaryCode'] as String,
      primaryName: json['primaryName'] as String,
      changedCode: json['changedCode'] as String,
      changedName: json['changedName'] as String,
      lines: (json['lines'] as List<dynamic>)
          .whereType<Map<String, dynamic>>()
          .map(LineResult.fromJson)
          .toList(),
      changingLines: (json['changingLines'] as List<dynamic>)
          .map((item) => item as int)
          .toList(),
      question: json['question'] as String,
      topic: DivinationTopic.fromId(json['topic'] as String),
      generatedAt: DateTime.parse(json['generatedAt'] as String),
    );
  }
}
