import 'package:blue_courage/features/authentication/domain/sign_in_credentials_policy.dart';
import 'package:blue_courage/features/authentication/presentation/providers/auth_provider.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

@immutable
class SignInFormUiState {
  const SignInFormUiState({
    this.clientValidation = SignInClientValidation.none,
  });

  final SignInClientValidation clientValidation;

  bool get emailFieldHighlighted =>
      clientValidation == SignInClientValidation.emptyEmail;

  bool get passwordFieldHighlighted =>
      clientValidation == SignInClientValidation.emptyPassword;
}

extension SignInClientValidationMessage on SignInClientValidation {
  /// Maps domain validation to a user-visible banner; [none] → null.
  String? bannerMessage(AppLocalizations l10n) {
    switch (this) {
      case SignInClientValidation.none:
        return null;
      case SignInClientValidation.emptyEmail:
        return l10n.authEmailRequired;
      case SignInClientValidation.emptyPassword:
        return l10n.authPasswordRequired;
    }
  }
}

/// Holds sign-in **form** UI state (client validation). Delegates credential
/// submission to [AuthNotifier].
class SignInFormNotifier extends AutoDisposeNotifier<SignInFormUiState> {
  @override
  SignInFormUiState build() => const SignInFormUiState();

  /// Clears server failure when editing; drops client validation when present.
  void onCredentialsEdited() {
    ref.read(authNotifierProvider.notifier).clearFailure();
    if (state.clientValidation != SignInClientValidation.none) {
      state = const SignInFormUiState();
    }
  }

  /// Validates with [SignInCredentialsPolicy], then calls [AuthNotifier.signIn].
  Future<void> submit(String email, String password) async {
    final issue = SignInCredentialsPolicy.validate(email, password);
    if (issue != SignInClientValidation.none) {
      state = SignInFormUiState(clientValidation: issue);
      return;
    }
    state = const SignInFormUiState();
    await ref
        .read(authNotifierProvider.notifier)
        .signIn(email: email, password: password);
  }
}

final signInFormProvider =
    NotifierProvider.autoDispose<SignInFormNotifier, SignInFormUiState>(
      SignInFormNotifier.new,
    );
