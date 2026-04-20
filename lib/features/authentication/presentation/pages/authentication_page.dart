import 'package:blue_courage/core/widgets/primary_button.dart';
import 'package:blue_courage/features/authentication/presentation/providers/auth_provider.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AuthenticationPage extends ConsumerStatefulWidget {
  const AuthenticationPage({super.key});

  @override
  ConsumerState<AuthenticationPage> createState() => _AuthenticationPageState();
}

class _AuthenticationPageState extends ConsumerState<AuthenticationPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AuthState>(authNotifierProvider, (_, next) {
      if (next is Authenticated) {
        context.go('/home');
      }
    });

    final state = ref.watch(authNotifierProvider);
    final isLoading = state is AuthLoading;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.authenticationAppBarTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              l10n.authWelcomeBack,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Text(l10n.authSignInSubtitle),
            const SizedBox(height: 24),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(labelText: l10n.authEmailLabel),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(labelText: l10n.authPasswordLabel),
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: isLoading ? l10n.authSigningIn : l10n.authSignIn,
              onPressed: isLoading
                  ? null
                  : () => ref
                        .read(authNotifierProvider.notifier)
                        .signIn(
                          email: _emailController.text.trim(),
                          password: _passwordController.text.trim(),
                        ),
              icon: Icons.login,
            ),
            if (state is AuthFailure) ...[
              const SizedBox(height: 12),
              Text(
                l10n.authUnableToLogin,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
