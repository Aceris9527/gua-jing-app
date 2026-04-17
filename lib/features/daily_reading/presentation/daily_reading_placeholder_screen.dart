import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations_x.dart';
import '../../../core/widgets/section_card.dart';

class DailyReadingPlaceholderScreen extends StatelessWidget {
  const DailyReadingPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.dailyReadingTitle)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.dailyReadingReservedTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),
              Text(
                l10n.dailyReadingComingSoonDescription,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
