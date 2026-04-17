import 'package:flutter/material.dart';

import '../../../../core/l10n/app_localizations_x.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../divination/domain/divination_context_details.dart';
import '../../domain/hexagram_result.dart';
import '../../domain/interpretation_entry.dart';
import 'hexagram_lines_panel.dart';

class ResultContent extends StatelessWidget {
  const ResultContent({
    super.key,
    required this.result,
    required this.interpretation,
    this.contextDetails,
    this.onShare,
  });

  final HexagramResult result;
  final InterpretationEntry interpretation;
  final DivinationContextDetails? contextDetails;
  final VoidCallback? onShare;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final summary = interpretation.isFallback
        ? l10n.fallbackSummary
        : interpretation.summary;
    final detail = interpretation.isFallback
        ? l10n.fallbackDetail
        : interpretation.detail;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(result.primaryName, style: textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(
                l10n.changedHexagramLabel(result.changedName),
                style: textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.generatedAtLabel(result.generatedAt.toLocal().toString()),
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 14),
              Text(
                summary,
                style: textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(label: Text(result.topic.label(l10n))),
                  if (!interpretation.isFallback)
                    for (final tag in interpretation.tags)
                      Chip(label: Text(tag)),
                ],
              ),
            ],
          ),
        ),
        if (contextDetails != null) ...[
          const SizedBox(height: 20),
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.contextSnapshotTitle, style: textTheme.titleLarge),
                const SizedBox(height: 12),
                Text(
                  '${l10n.timezoneLabel}${contextDetails!.timezoneLabel}',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  '${l10n.currentTimeLabel}${contextDetails!.solarLabel}',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  '${l10n.lunarLabel}${contextDetails!.lunarLabel}',
                  style: textTheme.bodyMedium,
                ),
                if ((contextDetails!.locationLabel ?? '')
                    .trim()
                    .isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    '${l10n.locationLabel}${contextDetails!.locationLabel!}',
                    style: textTheme.bodyMedium,
                  ),
                ],
              ],
            ),
          ),
        ],
        const SizedBox(height: 20),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.hexagramStructureTitle, style: textTheme.titleLarge),
              const SizedBox(height: 16),
              HexagramLinesPanel(lines: result.lines),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.resultDetailTitle, style: textTheme.titleLarge),
              const SizedBox(height: 12),
              if (result.question.trim().isNotEmpty) ...[
                Text(
                  '${l10n.questionLabel}${result.question}',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
              ],
              Text(detail, style: textTheme.bodyLarge),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(l10n.complianceNotice, style: textTheme.bodyMedium),
        if (onShare != null) ...[
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: onShare,
            child: Text(l10n.shareResultButton),
          ),
        ],
      ],
    );
  }
}
