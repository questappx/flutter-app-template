import 'package:blue_courage/core/widgets/mobile_scaffold.dart';
import 'package:blue_courage/core/widgets/primary_button.dart';
import 'package:blue_courage/core/widgets/section_card.dart';
import 'package:blue_courage/features/pairing/presentation/providers/pairing_provider.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PairingPage extends ConsumerWidget {
  const PairingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(pairingNotifierProvider);
    final l10n = AppLocalizations.of(context)!;

    return MobileScaffold(
      title: l10n.pairingTitle,
      body: Column(
        children: [
          SectionCard(
            title: l10n.pairingFindPartnerTitle,
            subtitle: l10n.pairingFindPartnerSubtitle,
            child: PrimaryButton(
              label: state.searching ? l10n.pairingSearching : l10n.pairingFindPartner,
              onPressed: state.searching
                  ? null
                  : () => ref
                        .read(pairingNotifierProvider.notifier)
                        .findPartner(),
              icon: Icons.people_alt_outlined,
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: l10n.pairingMatchResult,
            child: Text(
              state.partnerName == null
                  ? l10n.pairingNoMatch
                  : l10n.pairingPairedWith(state.partnerName!),
            ),
          ),
        ],
      ),
    );
  }
}
