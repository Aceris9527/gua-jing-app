import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/l10n/app_localizations_x.dart';
import '../../../core/widgets/section_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? const [
                  Color(0xFF11232A),
                  AppColors.background,
                  Color(0xFF071014),
                ]
              : const [
                  Color(0xFFF9F1DE),
                  AppColors.lightBackground,
                  Color(0xFFF2E2BE),
                ],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Text(
                l10n.appName,
                style: textTheme.displaySmall?.copyWith(letterSpacing: 3),
              ),
              const SizedBox(height: 12),
              Text(l10n.homeSubtitle, style: textTheme.bodyLarge),
              const SizedBox(height: 24),
              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.homeCapabilitiesTitle,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(l10n.homeCapability1),
                    const SizedBox(height: 6),
                    Text(l10n.homeCapability2),
                    const SizedBox(height: 6),
                    Text(l10n.homeCapability3),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => context.push('/divination'),
                child: Text(l10n.startDivinationButton),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => context.push('/daily-reading'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  side: BorderSide(color: Theme.of(context).dividerColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(l10n.dailyReadingComingSoonButton),
              ),
              const SizedBox(height: 20),
              Text(l10n.complianceNotice, style: textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}
