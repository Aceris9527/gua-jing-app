import 'package:gua_jing_app/l10n/app_localizations.dart';

enum DivinationTopic {
  career('career'),
  love('love'),
  wealth('wealth'),
  general('general');

  const DivinationTopic(this.id);

  final String id;

  static DivinationTopic fromId(String id) {
    return DivinationTopic.values.firstWhere(
      (topic) => topic.id == id,
      orElse: () => DivinationTopic.general,
    );
  }

  String label(AppLocalizations l10n) {
    switch (this) {
      case DivinationTopic.career:
        return l10n.divinationTopicCareer;
      case DivinationTopic.love:
        return l10n.divinationTopicLove;
      case DivinationTopic.wealth:
        return l10n.divinationTopicWealth;
      case DivinationTopic.general:
        return l10n.divinationTopicGeneral;
    }
  }
}
