import 'divination_topic.dart';
import 'divination_context_details.dart';

class DivinationQuestion {
  const DivinationQuestion({
    this.text = '',
    this.topic = DivinationTopic.general,
    this.contextDetails,
  });

  final String text;
  final DivinationTopic topic;
  final DivinationContextDetails? contextDetails;

  DivinationQuestion copyWith({
    String? text,
    DivinationTopic? topic,
    DivinationContextDetails? contextDetails,
  }) {
    return DivinationQuestion(
      text: text ?? this.text,
      topic: topic ?? this.topic,
      contextDetails: contextDetails ?? this.contextDetails,
    );
  }
}
