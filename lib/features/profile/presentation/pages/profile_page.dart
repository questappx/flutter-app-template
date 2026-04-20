import 'package:blue_courage/core/widgets/mobile_scaffold.dart';
import 'package:blue_courage/core/widgets/section_card.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return MobileScaffold(
      title: l10n.profileTitle,
      body: Column(
        children: [
          SectionCard(
            title: l10n.profileAthleteTitle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.profileNameLine('Blue Courage User')),
                Text(l10n.profileLevelLine('Intermediate')),
                Text(l10n.profileWeeklyGoalLine(5)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: l10n.profileStatsTitle,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(l10n.profileProgramsLine(6)),
                Text(l10n.profileStreakLine(11)),
                Text(l10n.profilePairsLine(4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
