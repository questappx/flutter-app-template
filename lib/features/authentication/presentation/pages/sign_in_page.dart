import 'package:blue_courage/core/theme/app_colors.dart';
import 'package:blue_courage/core/theme/app_text_styles.dart';
import 'package:blue_courage/core/theme/responsive.dart';
import 'package:blue_courage/features/authentication/presentation/providers/auth_provider.dart';
import 'package:blue_courage/features/authentication/presentation/providers/sign_in_form_provider.dart';
import 'package:blue_courage/features/authentication/presentation/widgets/auth_icon_text_field.dart';
import 'package:blue_courage/features/authentication/presentation/widgets/auth_inline_warning_banner.dart';
import 'package:blue_courage/features/authentication/presentation/widgets/auth_keyboard_inset_pad.dart';
import 'package:blue_courage/features/authentication/presentation/widgets/auth_login_success_overlay.dart';
import 'package:blue_courage/features/authentication/presentation/widgets/auth_social_icon_button.dart';
import 'package:blue_courage/gen/assets.gen.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Email/password sign-in; layout matches auth marketing screens + keyboard-safe scroll.
class SignInPage extends ConsumerStatefulWidget {
  const SignInPage({super.key});

  static const double _cardRadius = 40;

  @override
  ConsumerState<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends ConsumerState<SignInPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  bool _obscurePassword = true;
  bool _rememberMe = true;

  late final ProviderSubscription<AuthState> _authNavSubscription;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_onCredentialsEdited);
    _passwordController.addListener(_onCredentialsEdited);
    _authNavSubscription = ref.listenManual<AuthState>(authNotifierProvider, (
      previous,
      next,
    ) {
      if (next is Authenticated) {
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          if (!mounted) return;
          await showAuthLoginSuccessOverlay(context);
          if (!mounted) return;
          context.go('/home');
        });
      }
    });
  }

  @override
  void dispose() {
    _emailController.removeListener(_onCredentialsEdited);
    _passwordController.removeListener(_onCredentialsEdited);
    _authNavSubscription.close();
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final size = MediaQuery.sizeOf(context);
    final horizontal = context.hPadding;
    final cardMaxWidth = (size.width - horizontal * 2).clamp(0.0, 480.0);

    final authUiPhase = ref.watch(
      authNotifierProvider.select(
        (s) => s is AuthLoading
            ? 1
            : s is AuthFailure
            ? 2
            : 0,
      ),
    );
    final isLoading = authUiPhase == 1;
    final showAuthFailure = authUiPhase == 2;

    final formState = ref.watch(signInFormProvider);
    final inlineBannerMessage =
        formState.clientValidation.bannerMessage(l10n) ??
        (showAuthFailure ? l10n.authCredentialsIncorrect : null);
    final emailFieldError = formState.emailFieldHighlighted || showAuthFailure;
    final passwordFieldError = formState.passwordFieldHighlighted;

    return Scaffold(
      backgroundColor: AppColors.scaffoldSurfaceMuted,
      // Manual bottom padding in [AuthKeyboardInsetPad] so only that subtree
      // rebuilds on IME animation frames; avoids relayouting the background art.
      resizeToAvoidBottomInset: false,
      body: Stack(
        fit: StackFit.expand,
        children: [
          RepaintBoundary(
            child: MediaQuery.removeViewInsets(
              removeBottom: true,
              context: context,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Assets.containers.onboarding.onboardingBottomContainer
                    .image(fit: BoxFit.fitWidth, width: size.width),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontal),
              child: AuthKeyboardInsetPad(
                child: LayoutBuilder(
                  builder: (context, viewport) {
                    final m = context.appMetrics;
                    return SingleChildScrollView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      physics: const BouncingScrollPhysics(),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: viewport.maxHeight,
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: cardMaxWidth),
                            child: RepaintBoundary(
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(
                                    SignInPage._cardRadius,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.cardShadow,
                                      blurRadius: 24,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                    SignInPage._cardRadius,
                                  ),
                                  child: Padding(
                                    padding: m.authCardContentPadding,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Text(
                                              l10n.authSignInWelcomeTitle,
                                              style:
                                                  AppTextStyles.authSignInTitle(
                                                    context,
                                                  ).copyWith(
                                                    color:
                                                        AppColors.textPrimary,
                                                  ),
                                            ),
                                            SizedBox(
                                              height: m
                                                  .authSignInTitleToSubtitleGap,
                                            ),
                                            Text(
                                              l10n.authSignInWelcomeSubtitle,
                                              style:
                                                  AppTextStyles.authSignInSubtitle(
                                                    context,
                                                  ).copyWith(
                                                    color: AppColors.textMuted,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height:
                                              m.authSignInWelcomeBlockBottomGap,
                                        ),
                                        if (inlineBannerMessage != null) ...[
                                          AuthInlineWarningBanner(
                                            message: inlineBannerMessage,
                                          ),
                                          const SizedBox(height: 12),
                                        ],
                                        Text(
                                          l10n.authEmailLabel,
                                          style:
                                              AppTextStyles.authSignInFieldLabel(
                                                context,
                                              ).copyWith(
                                                color: AppColors.textPrimary,
                                              ),
                                        ),
                                        const SizedBox(height: 8),
                                        AuthIconTextField(
                                          focusNode: _emailFocus,
                                          controller: _emailController,
                                          leadingSvg: Assets.icons.userIcon,
                                          hintText: l10n.authEmailFieldHint,
                                          keyboardType:
                                              TextInputType.emailAddress,
                                          textInputAction: TextInputAction.next,
                                          hasError: emailFieldError,
                                          onChanged: (_) =>
                                              _onCredentialsEdited(),
                                          onFieldSubmitted: (_) =>
                                              _passwordFocus.requestFocus(),
                                        ),
                                        SizedBox(
                                          height: m.authSignInFieldStackGap,
                                        ),
                                        Text(
                                          l10n.authPasswordLabel,
                                          style:
                                              AppTextStyles.authSignInFieldLabel(
                                                context,
                                              ).copyWith(
                                                color: AppColors.textPrimary,
                                              ),
                                        ),
                                        const SizedBox(height: 8),
                                        AuthIconTextField(
                                          focusNode: _passwordFocus,
                                          controller: _passwordController,
                                          leadingSvg: Assets.icons.lock,
                                          hintText: l10n.authPasswordFieldHint,
                                          obscureText: _obscurePassword,
                                          textInputAction: TextInputAction.done,
                                          hasError: passwordFieldError,
                                          onChanged: (_) =>
                                              _onCredentialsEdited(),
                                          onFieldSubmitted: (_) => _submit(),
                                          suffixIcon: IconButton(
                                            padding: EdgeInsets.zero,
                                            onPressed: () => setState(
                                              () => _obscurePassword =
                                                  !_obscurePassword,
                                            ),
                                            icon: _obscurePassword
                                                ? Assets.icons.eyeOff.svg(
                                                    width: 22,
                                                    height: 22,
                                                    colorFilter:
                                                        const ColorFilter.mode(
                                                          AppColors.textMuted,
                                                          BlendMode.srcIn,
                                                        ),
                                                  )
                                                : Icon(
                                                    Icons.visibility_outlined,
                                                    color: AppColors.textMuted,
                                                    size: 22,
                                                  ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: m.authSignInAfterPasswordGap,
                                        ),
                                        Row(
                                          children: [
                                            Theme(
                                              data: Theme.of(context).copyWith(
                                                checkboxTheme: CheckboxThemeData(
                                                  fillColor:
                                                      WidgetStateProperty.resolveWith(
                                                        (states) {
                                                          if (states.contains(
                                                            WidgetState
                                                                .selected,
                                                          )) {
                                                            return AppColors
                                                                .primary;
                                                          }
                                                          return AppColors
                                                              .surface;
                                                        },
                                                      ),
                                                  checkColor:
                                                      WidgetStateProperty.all(
                                                        AppColors.surface,
                                                      ),
                                                  side: const BorderSide(
                                                    color:
                                                        AppColors.borderSubtle,
                                                    width: 1.2,
                                                  ),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          4,
                                                        ),
                                                  ),
                                                  materialTapTargetSize:
                                                      MaterialTapTargetSize
                                                          .shrinkWrap,
                                                  visualDensity:
                                                      VisualDensity.compact,
                                                ),
                                              ),
                                              child: Checkbox(
                                                value: _rememberMe,
                                                onChanged: (v) => setState(
                                                  () =>
                                                      _rememberMe = v ?? false,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              l10n.authRememberMe,
                                              style: AppTextStyles.bodySmall
                                                  .copyWith(
                                                    color:
                                                        AppColors.textPrimary,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                            ),
                                            const Spacer(),
                                            TextButton(
                                              onPressed: () {},
                                              style: TextButton.styleFrom(
                                                foregroundColor:
                                                    AppColors.primary,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                    ),
                                                minimumSize: Size.zero,
                                                tapTargetSize:
                                                    MaterialTapTargetSize
                                                        .shrinkWrap,
                                              ),
                                              child: Text(
                                                l10n.authForgotPassword,
                                                style: AppTextStyles.bodySmall
                                                    .copyWith(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color:
                                                          AppColors.textPrimary,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height:
                                              m.authSignInBeforePrimaryCtaGap,
                                        ),
                                        SizedBox(
                                          height: 52,
                                          child: OutlinedButton(
                                            onPressed: isLoading
                                                ? null
                                                : _submit,
                                            style: OutlinedButton.styleFrom(
                                              foregroundColor:
                                                  AppColors.textPrimary,
                                              side: const BorderSide(
                                                color: AppColors.borderSubtle,
                                                width: 1,
                                              ),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(999),
                                              ),
                                              backgroundColor:
                                                  AppColors.surface,
                                            ),
                                            child: Text(
                                              isLoading
                                                  ? l10n.authSigningIn
                                                  : l10n.authSignIn,
                                              style:
                                                  AppTextStyles.authGetStartedEmailCta(
                                                    context,
                                                  ).copyWith(
                                                    color:
                                                        AppColors.textPrimary,
                                                    fontWeight: FontWeight.w100,
                                                  ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: m.authSignInAroundDividerGap,
                                        ),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Divider(
                                                height: 1,
                                                thickness: 1,
                                                color: AppColors.borderSubtle,
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 12,
                                                  ),
                                              child: Text(
                                                l10n.authOrSignInWith,
                                                style: AppTextStyles
                                                    .authGetStartedDividerLabel
                                                    .copyWith(
                                                      color:
                                                          AppColors.textMuted,
                                                    ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Divider(
                                                height: 1,
                                                thickness: 1,
                                                color: AppColors.borderSubtle,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: m.authSignInAfterDividerGap,
                                        ),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: AuthSocialIconButton(
                                                icon: Assets.icons.google.svg(
                                                  width: 28,
                                                  height: 28,
                                                  semanticsLabel: l10n
                                                      .authContinueWithGoogle,
                                                ),
                                                onPressed: () {},
                                              ),
                                            ),
                                            SizedBox(width: m.authSocialRowGap),
                                            Expanded(
                                              child: AuthSocialIconButton(
                                                icon: Assets.icons.apple.svg(
                                                  width: 28,
                                                  height: 28,
                                                  semanticsLabel: l10n
                                                      .authContinueWithApple,
                                                ),
                                                onPressed: () {},
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: m.authSignInAfterSocialRowGap,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              l10n.authDontHaveAccount,
                                              style:
                                                  AppTextStyles.authGetStartedFooterPrompt(
                                                    context,
                                                  ).copyWith(
                                                    color: AppColors.textMuted,
                                                  ),
                                            ),
                                            TextButton(
                                              onPressed: () =>
                                                  context.push('/auth/sign-up'),
                                              style: TextButton.styleFrom(
                                                foregroundColor:
                                                    AppColors.textPrimary,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 4,
                                                    ),
                                                minimumSize: Size.zero,
                                                tapTargetSize:
                                                    MaterialTapTargetSize
                                                        .shrinkWrap,
                                              ),
                                              child: Text(
                                                l10n.authSignUp,
                                                style:
                                                    AppTextStyles.authGetStartedFooterLink(
                                                      context,
                                                    ).copyWith(
                                                      color:
                                                          AppColors.textPrimary,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _onCredentialsEdited() {
    if (!mounted) return;
    ref.read(signInFormProvider.notifier).onCredentialsEdited();
  }

  Future<void> _submit() async {
    if (!mounted) return;
    if (ref.read(authNotifierProvider) is AuthLoading) return;
    await ref
        .read(signInFormProvider.notifier)
        .submit(_emailController.text.trim(), _passwordController.text.trim());
  }
}
