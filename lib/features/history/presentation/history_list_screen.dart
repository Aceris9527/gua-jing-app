import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/l10n/app_localizations_x.dart';
import '../../../core/widgets/section_card.dart';
import '../data/divination_history_repository.dart';

class HistoryListScreen extends ConsumerWidget {
  const HistoryListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(divinationHistoryListProvider);
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.historyTitle)),
      body: history.when(
        data: (items) {
          if (items.isEmpty) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: SectionCard(
                child: Text(
                  l10n.historyEmptyState,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final entry = items[index];
              final result = entry.result;
              final interpretation = entry.interpretation;
              final timeText = DateFormat(
                'yyyy-MM-dd HH:mm',
              ).format(entry.createdAt);

              return InkWell(
                borderRadius: BorderRadius.circular(28),
                onTap: () => context.push('/history/${entry.id}'),
                child: SectionCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        timeText,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '${result.primaryName} · ${l10n.changedHexagramLabel(result.changedName)}',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          Chip(label: Text(result.topic.label(l10n))),
                          Chip(label: Text(l10n.historySummaryChip)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        interpretation.isFallback
                            ? l10n.fallbackSummary
                            : interpretation.summary,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      if (result.question.trim().isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(
                          '${l10n.questionLabel}${result.question}',
                          style: Theme.of(context).textTheme.bodyMedium,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Padding(
          padding: const EdgeInsets.all(20),
          child: SectionCard(
            child: Text(
              l10n.historyLoadError,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ),
      ),
    );
  }
}
