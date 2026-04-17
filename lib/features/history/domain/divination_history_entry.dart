import '../../divination/domain/divination_context_details.dart';
import '../../result/domain/hexagram_result.dart';
import '../../result/domain/interpretation_entry.dart';

class DivinationHistoryEntry {
  const DivinationHistoryEntry({
    required this.id,
    required this.createdAt,
    required this.result,
    required this.interpretation,
    this.contextDetails,
  });

  final String id;
  final DateTime createdAt;
  final HexagramResult result;
  final InterpretationEntry interpretation;
  final DivinationContextDetails? contextDetails;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdAt': createdAt.toIso8601String(),
      'result': result.toJson(),
      'interpretation': interpretation.toJson(),
      'contextDetails': contextDetails?.toJson(),
    };
  }

  factory DivinationHistoryEntry.fromJson(Map<String, dynamic> json) {
    return DivinationHistoryEntry(
      id: json['id'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      result: HexagramResult.fromJson(json['result'] as Map<String, dynamic>),
      interpretation: InterpretationEntry.fromJson(
        json['interpretation'] as Map<String, dynamic>,
      ),
      contextDetails: switch (json['contextDetails']) {
        final Map<String, dynamic> value => DivinationContextDetails.fromJson(
          value,
        ),
        _ => null,
      },
    );
  }
}
