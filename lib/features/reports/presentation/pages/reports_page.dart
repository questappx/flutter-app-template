import 'package:blue_courage/core/widgets/mobile_scaffold.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return MobileScaffold(
      title: l10n.reportsTitle,
      body: Center(
        child: Text(
          l10n.reportsPlaceholder,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
