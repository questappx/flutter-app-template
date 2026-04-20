import 'package:blue_courage/core/widgets/mobile_scaffold.dart';
import 'package:blue_courage/core/widgets/section_card.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TrainingOverviewPage extends StatelessWidget {
  const TrainingOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return MobileScaffold(
      title: l10n.trainingOverviewTitle,
      body: Column(
        children: [
          SectionCard(
            title: l10n.trainingProgramSummaryTitle,
            child: Text(l10n.trainingOverviewSummary),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: l10n.trainingThisWeekTitle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.trainingWeekMon),
                Text(l10n.trainingWeekWed),
                Text(l10n.trainingWeekFri),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => context.go('/pairing'),
              child: Text(l10n.trainingPairCta),
            ),
          ),
        ],
      ),
    );
  }
}
