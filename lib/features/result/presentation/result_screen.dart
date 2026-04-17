import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/l10n/app_localizations_x.dart';
import '../../../core/widgets/section_card.dart';
import '../../divination/application/divination_controller.dart';
import '../../share/application/share_formatter.dart';
import 'widgets/result_content.dart';

class ResultScreen extends ConsumerWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(divinationControllerProvider);
    final formatter = ref.watch(shareFormatterProvider);
    final l10n = context.l10n;
    final result = state.result;
    final interpretation = state.interpretation;
    if (result == null || interpretation == null) {
      final textTheme = Theme.of(context).textTheme;
      return Scaffold(
        appBar: AppBar(title: Text(l10n.resultPageTitle)),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: SectionCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.resultEmptyTitle, style: textTheme.headlineMedium),
                const SizedBox(height: 12),
                Text(l10n.resultEmptyMessage, style: textTheme.bodyMedium),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => context.go('/divination'),
                  child: Text(l10n.resultEmptyAction),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final payload = formatter.build(result, interpretation, l10n: l10n);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.resultPageTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ResultContent(
            result: result,
            interpretation: interpretation,
            contextDetails: state.question.contextDetails,
            onShare: () async {
              await SharePlus.instance.share(
                ShareParams(subject: payload.subject, text: payload.text),
              );
            },
          ),
        ),
      ),
    );
  }
}
