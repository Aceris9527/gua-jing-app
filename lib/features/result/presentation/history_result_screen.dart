import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/l10n/app_localizations_x.dart';
import '../../../core/widgets/section_card.dart';
import '../../history/data/divination_history_repository.dart';
import '../../share/application/share_formatter.dart';
import 'widgets/result_content.dart';

class HistoryResultScreen extends ConsumerWidget {
  const HistoryResultScreen({super.key, required this.entryId});

  final String entryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entry = ref.watch(divinationHistoryEntryProvider(entryId));
    final formatter = ref.watch(shareFormatterProvider);
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.historyResultTitle)),
      body: entry.when(
        data: (value) {
          if (value == null) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: SectionCard(
                child: Text(
                  l10n.historyResultMissing,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            );
          }

          final payload = formatter.build(
            value.result,
            value.interpretation,
            l10n: l10n,
          );
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: ResultContent(
                result: value.result,
                interpretation: value.interpretation,
                contextDetails: value.contextDetails,
                onShare: () async {
                  await SharePlus.instance.share(
                    ShareParams(subject: payload.subject, text: payload.text),
                  );
                },
              ),
            ),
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
