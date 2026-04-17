import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gua_jing_app/l10n/app_localizations.dart';

import '../../result/domain/hexagram_result.dart';
import '../../result/domain/interpretation_entry.dart';
import '../domain/share_payload.dart';

final shareFormatterProvider = Provider<ShareFormatter>((ref) {
  return const ShareFormatter();
});

class ShareFormatter {
  const ShareFormatter();

  SharePayload build(
    HexagramResult result,
    InterpretationEntry interpretation, {
    required AppLocalizations l10n,
  }) {
    final summary = _sanitize(
      interpretation.isFallback ? l10n.fallbackSummary : interpretation.summary,
    );
    final detail = _sanitize(
      interpretation.isFallback ? l10n.fallbackDetail : interpretation.detail,
    );
    final question = result.question.trim().isEmpty
        ? l10n.shareQuestionEmpty
        : result.question;

    return SharePayload(
      subject: '${l10n.appName} | ${result.primaryName}',
      text: [
        l10n.shareTitle,
        '${l10n.questionLabel}$question',
        l10n.primaryHexagramLabel(result.primaryName),
        l10n.changedHexagramLabel(result.changedName),
        l10n.shareSummaryLabel(summary),
        l10n.shareDetailLabel(detail),
        l10n.complianceNotice,
      ].join('\n'),
    );
  }

  String _sanitize(String value) {
    return value
        .replaceAll('一定', '更适合')
        .replaceAll('必然', '较有可能')
        .replaceAll('注定', '更偏向')
        .replaceAll('绝对', '较为明确')
        .replaceAll('保证', '建议');
  }
}
