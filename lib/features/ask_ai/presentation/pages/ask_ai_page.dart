import 'package:blue_courage/core/widgets/mobile_scaffold.dart';
import 'package:blue_courage/core/widgets/primary_button.dart';
import 'package:blue_courage/core/widgets/section_card.dart';
import 'package:blue_courage/features/ask_ai/presentation/providers/ask_ai_provider.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AskAiPage extends ConsumerStatefulWidget {
  const AskAiPage({super.key});

  @override
  ConsumerState<AskAiPage> createState() => _AskAiPageState();
}

class _AskAiPageState extends ConsumerState<AskAiPage> {
  final _promptController = TextEditingController();

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(askAiNotifierProvider);
    final l10n = AppLocalizations.of(context)!;
    final responseText = state.lastCompletedPrompt == null
        ? l10n.askAiResponsePlaceholder
        : l10n.askAiSuggestedPlan(state.lastCompletedPrompt!);

    return MobileScaffold(
      title: l10n.askAiTitle,
      body: Column(
        children: [
          SectionCard(
            title: l10n.askAiWhatHelp,
            child: Column(
              children: [
                TextField(
                  controller: _promptController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: l10n.askAiPromptHint,
                  ),
                ),
                const SizedBox(height: 12),
                PrimaryButton(
                  label: state.loading ? l10n.askAiGenerating : l10n.askAiGeneratePlan,
                  onPressed: state.loading
                      ? null
                      : () => ref
                            .read(askAiNotifierProvider.notifier)
                            .ask(_promptController.text.trim()),
                  icon: Icons.auto_awesome,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: l10n.askAiResponseTitle,
            child: Text(responseText),
          ),
        ],
      ),
    );
  }
}
