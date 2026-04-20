import 'package:blue_courage/core/theme/app_colors.dart';
import 'package:blue_courage/core/theme/app_text_styles.dart';
import 'package:blue_courage/core/theme/responsive.dart';
import 'package:blue_courage/features/authentication/presentation/providers/sign_up_form_provider.dart';
import 'package:blue_courage/features/authentication/presentation/widgets/auth_icon_text_field.dart';
import 'package:blue_courage/features/authentication/presentation/widgets/auth_inline_warning_banner.dart';
import 'package:blue_courage/features/authentication/presentation/widgets/auth_keyboard_inset_pad.dart';
import 'package:blue_courage/gen/assets.gen.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Sign-up form: matches auth card layout + keyboard behavior from [SignInPage].
class SignUpPage extends ConsumerStatefulWidget {
  const SignUpPage({super.key});

  static const double _cardRadius = 40;

  @override
  ConsumerState<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends ConsumerState<SignUpPage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmFocus = FocusNode();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_onFieldsEdited);
    _emailController.addListener(_onFieldsEdited);
    _passwordController.addListener(_onFieldsEdited);
    _confirmController.addListener(_onFieldsEdited);
  }

  @override
  void dispose() {
    _nameController.removeListener(_onFieldsEdited);
    _emailController.removeListener(_onFieldsEdited);
    _passwordController.removeListener(_onFieldsEdited);
    _confirmController.removeListener(_onFieldsEdited);
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  void _onFieldsEdited() {
    if (!mounted) return;
    ref.read(signUpFormProvider.notifier).onFieldsEdited();
  }

  Future<void> _submit() async {
    if (!mounted) return;
    await ref
        .read(signUpFormProvider.notifier)
        .submit(
          fullName: _nameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
          confirmPassword: _confirmController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final formState = ref.watch(signUpFormProvider);
    final bannerMessage = formState.clientValidation.bannerMessage(l10n);
    final emailFieldError = formState.emailFieldHighlighted;
    final size = MediaQuery.sizeOf(context);
    final horizontal = context.hPadding;
    final cardMaxWidth = (size.width - horizontal * 2).clamp(0.0, 480.0);
    final m = context.appMetrics;

    return Scaffold(
      backgroundColor: AppColors.scaffoldSurfaceMuted,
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
                                    SignUpPage._cardRadius,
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
                                    SignUpPage._cardRadius,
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
                                              l10n.authSignUpWelcomeTitle,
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
                                              l10n.authSignUpWelcomeSubtitle,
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
                                        if (bannerMessage != null) ...[
                                          AuthInlineWarningBanner(
                                            message: bannerMessage,
                                          ),
                                          const SizedBox(height: 12),
                                        ],
                                        Text(
                                          l10n.authFullNameLabel,
                                          style:
                                              AppTextStyles.authSignInFieldLabel(
                                                context,
                                              ).copyWith(
                                                color: AppColors.textPrimary,
                                              ),
                                        ),
                                        const SizedBox(height: 8),
                                        AuthIconTextField(
                                          focusNode: _nameFocus,
                                          controller: _nameController,
                                          leadingSvg: Assets.icons.userIcon,
                                          hintText: l10n.authFullNameFieldHint,
                                          textInputAction: TextInputAction.next,
                                          primaryFocusBorder: true,
                                          onChanged: (_) => _onFieldsEdited(),
                                          onFieldSubmitted: (_) =>
                                              _emailFocus.requestFocus(),
                                        ),
                                        SizedBox(
                                          height: m.authSignInFieldStackGap,
                                        ),
                                        Text(
                                          l10n.authSignUpEmailLabel,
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
                                          leading: Padding(
                                            padding: const EdgeInsets.only(
                                              left: 14,
                                              right: 6,
                                            ),
                                            child: Icon(
                                              Icons.mail_outline_rounded,
                                              size: 22,
                                              color: AppColors.textMuted,
                                            ),
                                          ),
                                          hintText: l10n.authEmailFieldHint,
                                          keyboardType:
                                              TextInputType.emailAddress,
                                          textInputAction: TextInputAction.next,
                                          hasError: emailFieldError,
                                          primaryFocusBorder: true,
                                          onChanged: (_) => _onFieldsEdited(),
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
                                          textInputAction: TextInputAction.next,
                                          primaryFocusBorder: true,
                                          onChanged: (_) => _onFieldsEdited(),
                                          onFieldSubmitted: (_) =>
                                              _confirmFocus.requestFocus(),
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
                                          height: m.authSignInFieldStackGap,
                                        ),
                                        Text(
                                          l10n.authConfirmPasswordLabel,
                                          style:
                                              AppTextStyles.authSignInFieldLabel(
                                                context,
                                              ).copyWith(
                                                color: AppColors.textPrimary,
                                              ),
                                        ),
                                        const SizedBox(height: 8),
                                        AuthIconTextField(
                                          focusNode: _confirmFocus,
                                          controller: _confirmController,
                                          leadingSvg: Assets.icons.lock,
                                          hintText: l10n.authPasswordFieldHint,
                                          obscureText: _obscureConfirm,
                                          textInputAction: TextInputAction.done,
                                          primaryFocusBorder: true,
                                          onChanged: (_) => _onFieldsEdited(),
                                          onFieldSubmitted: (_) => _submit(),
                                          suffixIcon: IconButton(
                                            padding: EdgeInsets.zero,
                                            onPressed: () => setState(
                                              () => _obscureConfirm =
                                                  !_obscureConfirm,
                                            ),
                                            icon: _obscureConfirm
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
                                          height:
                                              m.authSignInBeforePrimaryCtaGap,
                                        ),
                                        SizedBox(
                                          height: 52,
                                          child: OutlinedButton(
                                            onPressed: () => _submit(),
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
                                              l10n.authSignUpCta,
                                              style:
                                                  AppTextStyles.authGetStartedEmailCta(
                                                    context,
                                                  ).copyWith(
                                                    color:
                                                        AppColors.textPrimary,
                                                  ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: m.authSignInAfterSocialRowGap,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              l10n.authHaveAccountPrompt,
                                              style:
                                                  AppTextStyles.authGetStartedFooterPrompt(
                                                    context,
                                                  ).copyWith(
                                                    color: AppColors.textMuted,
                                                  ),
                                            ),
                                            TextButton(
                                              onPressed: () =>
                                                  context.push('/auth/sign-in'),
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
                                                l10n.authSignIn,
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
}
