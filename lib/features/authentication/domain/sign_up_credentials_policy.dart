/// Client-side sign-up checks (no I/O, no Flutter).
enum SignUpClientValidation {
  none,
  emptyFullName,
  emptyEmail,
  invalidEmailFormat,
  emptyPassword,
  emptyConfirmPassword,
  passwordMismatch,
}

abstract final class SignUpCredentialsPolicy {
  SignUpCredentialsPolicy._();

  static final _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  static SignUpClientValidation validate({
    required String fullName,
    required String email,
    required String password,
    required String confirmPassword,
  }) {
    if (fullName.isEmpty) return SignUpClientValidation.emptyFullName;
    if (email.isEmpty) return SignUpClientValidation.emptyEmail;
    if (!_emailRegex.hasMatch(email)) {
      return SignUpClientValidation.invalidEmailFormat;
    }
    if (password.isEmpty) return SignUpClientValidation.emptyPassword;
    if (confirmPassword.isEmpty) {
      return SignUpClientValidation.emptyConfirmPassword;
    }
    if (password != confirmPassword)
      return SignUpClientValidation.passwordMismatch;
    return SignUpClientValidation.none;
  }
}
