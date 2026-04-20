import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Which onboarding slide is visible (0–3). Presentation-only flow state.
class OnboardingStepNotifier extends Notifier<int> {
  static const int _lastIndex = 3;

  @override
  int build() => 0;

  void goNext() {
    if (state < _lastIndex) {
      state = state + 1;
    }
  }
}

final onboardingStepProvider =
    NotifierProvider<OnboardingStepNotifier, int>(OnboardingStepNotifier.new);
