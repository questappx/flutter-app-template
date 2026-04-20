import 'package:blue_courage/features/authentication/domain/sign_up_credentials_policy.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

@immutable
class SignUpFormUiState {
  const SignUpFormUiState({
    this.clientValidation = SignUpClientValidation.none,
  });

  final SignUpClientValidation clientValidation;

  bool get emailFieldHighlighted =>
      clientValidation == SignUpClientValidation.emptyEmail ||
      clientValidation == SignUpClientValidation.invalidEmailFormat;
}

extension SignUpClientValidationMessage on SignUpClientValidation {
  String? bannerMessage(AppLocalizations l10n) {
    switch (this) {
      case SignUpClientValidation.none:
        return null;
      case SignUpClientValidation.emptyFullName:
        return l10n.authFullNameRequired;
      case SignUpClientValidation.emptyEmail:
        return l10n.authEmailRequired;
      case SignUpClientValidation.invalidEmailFormat:
        return l10n.authInvalidEmailBanner;
      case SignUpClientValidation.emptyPassword:
        return l10n.authPasswordRequired;
      case SignUpClientValidation.emptyConfirmPassword:
        return l10n.authConfirmPasswordRequired;
      case SignUpClientValidation.passwordMismatch:
        return l10n.authPasswordMismatch;
    }
  }
}

/// Sign-up form UI state and submit orchestration (use case wiring TODO).
class SignUpFormNotifier extends AutoDisposeNotifier<SignUpFormUiState> {
  @override
  SignUpFormUiState build() => const SignUpFormUiState();

  void onFieldsEdited() {
    if (state.clientValidation != SignUpClientValidation.none) {
      state = const SignUpFormUiState();
    }
  }

  Future<void> submit({
    required String fullName,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    final issue = SignUpCredentialsPolicy.validate(
      fullName: fullName,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
    );
    if (issue != SignUpClientValidation.none) {
      state = SignUpFormUiState(clientValidation: issue);
      return;
    }
    state = const SignUpFormUiState();
    // TODO: ref.read(signUpUseCaseProvider)(...)
  }
}

final signUpFormProvider =
    NotifierProvider.autoDispose<SignUpFormNotifier, SignUpFormUiState>(
      SignUpFormNotifier.new,
    );
