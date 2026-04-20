import 'package:blue_courage/core/di/app_providers.dart';
import 'package:blue_courage/features/authentication/domain/entities/user_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

sealed class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class Authenticated extends AuthState {
  const Authenticated(this.user);
  final UserEntity user;
}

class AuthFailure extends AuthState {
  const AuthFailure();
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthInitial();

  /// Clears a failed sign-in attempt so inline errors hide when the user edits.
  void clearFailure() {
    if (state is AuthFailure) {
      state = const AuthInitial();
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    state = const AuthLoading();
    try {
      final user = await ref.read(signInUseCaseProvider)(
        email: email,
        password: password,
      );
      state = Authenticated(user);
    } catch (_) {
      state = const AuthFailure();
    }
  }
}

final authNotifierProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);
