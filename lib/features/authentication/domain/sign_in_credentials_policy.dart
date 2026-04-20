/// Client-side sign-in checks (no I/O, no Flutter). Used before calling [AuthRepository].
enum SignInClientValidation { none, emptyEmail, emptyPassword }

/// Pure rules for email/password fields on the sign-in screen.
abstract final class SignInCredentialsPolicy {
  SignInCredentialsPolicy._();

  static SignInClientValidation validate(String email, String password) {
    if (email.isEmpty) return SignInClientValidation.emptyEmail;
    if (password.isEmpty) return SignInClientValidation.emptyPassword;
    return SignInClientValidation.none;
  }
}
