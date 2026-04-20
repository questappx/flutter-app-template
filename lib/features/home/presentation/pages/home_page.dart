import 'package:blue_courage/core/widgets/mobile_scaffold.dart';
import 'package:blue_courage/core/widgets/section_card.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return MobileScaffold(
      title: l10n.homeTitle,
      body: Column(
        children: [
          SectionCard(
            title: l10n.homeDailyGoal,
            subtitle: l10n.homeDailyGoalSubtitle,
            child: const LinearProgressIndicator(value: 0.65),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: l10n.homeQuickActions,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton(
                  onPressed: () => context.go('/ask-ai'),
                  child: Text(l10n.homeAskAi),
                ),
                FilledButton(
                  onPressed: () => context.go('/pairing'),
                  child: Text(l10n.homeFindPair),
                ),
                FilledButton(
                  onPressed: () => context.go('/training-overview'),
                  child: Text(l10n.homeOverview),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
