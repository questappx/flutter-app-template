import 'package:blue_courage/core/widgets/mobile_scaffold.dart';
import 'package:blue_courage/core/widgets/section_card.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TrainingProgramsPage extends StatelessWidget {
  const TrainingProgramsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final programs = [
      l10n.programStrengthBuilder,
      l10n.programMobilityFocus,
      l10n.programBeginnerEndurance,
    ];
    return MobileScaffold(
      title: l10n.trainingProgramsTitle,
      body: Column(
        children: programs
            .map(
              (program) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SectionCard(
                  title: program,
                  subtitle: l10n.trainingProgramWeeksSubtitle,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FilledButton(
                      onPressed: () => context.go('/training-overview'),
                      child: Text(l10n.viewDetails),
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
