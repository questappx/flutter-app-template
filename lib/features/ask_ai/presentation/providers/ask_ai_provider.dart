import 'package:flutter_riverpod/flutter_riverpod.dart';

class AskAiState {
  const AskAiState({this.loading = false, this.lastCompletedPrompt});

  final bool loading;
  /// Set after the mock request completes; drives localized response text in UI.
  final String? lastCompletedPrompt;
}

class AskAiNotifier extends Notifier<AskAiState> {
  @override
  AskAiState build() => const AskAiState();

  Future<void> ask(String prompt) async {
    state = AskAiState(loading: true, lastCompletedPrompt: null);
    await Future<void>.delayed(const Duration(milliseconds: 700));
    state = AskAiState(loading: false, lastCompletedPrompt: prompt);
  }
}

final askAiNotifierProvider = NotifierProvider<AskAiNotifier, AskAiState>(
  AskAiNotifier.new,
);
