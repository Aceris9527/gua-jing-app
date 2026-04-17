import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/l10n/app_localizations_x.dart';
import '../../../divination/domain/line_result.dart';

class HexagramLinesPanel extends StatelessWidget {
  const HexagramLinesPanel({super.key, required this.lines});

  final List<LineResult> lines;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final line in lines.reversed) ...[
          _HexagramLineTile(line: line),
          if (line != lines.first) const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _HexagramLineTile extends StatelessWidget {
  const _HexagramLineTile({required this.line});

  final LineResult line;

  @override
  Widget build(BuildContext context) {
    final color = line.isChanging
        ? AppColors.accent
        : Theme.of(context).colorScheme.onSurface;
    return Row(
      children: [
        SizedBox(
          width: 42,
          child: Text(
            context.l10n.hexagramLineOrdinal(line.index + 1),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: line.isYang
              ? Container(
                  height: 10,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(99),
                  ),
                )
              : Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 10,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        height: 10,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                    ),
                  ],
                ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 44,
          child: Text(
            line.label(context.l10n),
            textAlign: TextAlign.right,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}
