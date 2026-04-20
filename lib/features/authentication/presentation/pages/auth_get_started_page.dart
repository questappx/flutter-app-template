import 'package:blue_courage/core/theme/app_colors.dart';
import 'package:blue_courage/core/theme/app_text_styles.dart';
import 'package:blue_courage/core/theme/responsive.dart';
import 'package:blue_courage/features/authentication/presentation/widgets/auth_keyboard_inset_pad.dart';
import 'package:blue_courage/features/authentication/presentation/widgets/auth_social_icon_button.dart';
import 'package:blue_courage/gen/assets.gen.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Design-only entry: social + email paths will wire to real flows later.
class AuthGetStartedPage extends StatelessWidget {
  const AuthGetStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final size = MediaQuery.sizeOf(context);
    final horizontal = context.hPadding;
    final cardMaxWidth = (size.width - horizontal * 2).clamp(0.0, 480.0);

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
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.cardShadow,
                                  blurRadius: 24,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(28),
                              child: Padding(
                                padding: m.authCardContentPadding,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Text(
                                      l10n.authGetStartedHeadline,
                                      style:
                                          AppTextStyles.authGetStartedHeadline(
                                            context,
                                          ).copyWith(
                                            color: AppColors.textPrimary,
                                          ),
                                    ),
                                    SizedBox(
                                      height: m.authGetStartedHeadlineToBodyGap,
                                    ),
                                    Text(
                                      l10n.authGetStartedBody,
                                      style: AppTextStyles.authGetStartedBody(
                                        context,
                                      ).copyWith(color: AppColors.textMuted),
                                    ),
                                    SizedBox(
                                      height: m.authGetStartedBodyToSocialGap,
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: AuthSocialIconButton(
                                            icon: Assets.icons.google.svg(
                                              width: 28,
                                              height: 28,
                                              semanticsLabel:
                                                  l10n.authContinueWithGoogle,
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
                                              semanticsLabel:
                                                  l10n.authContinueWithApple,
                                            ),
                                            onPressed: () {},
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height:
                                          m.authGetStartedSocialToDividerGap,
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
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                          ),
                                          child: Text(
                                            l10n.authOrSignInWith,
                                            style: AppTextStyles
                                                .authGetStartedDividerLabel
                                                .copyWith(
                                                  color: AppColors.textMuted,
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
                                      height: m.authGetStartedBeforeEmailCtaGap,
                                    ),
                                    SizedBox(
                                      width: double.infinity,
                                      height: 52,
                                      child: OutlinedButton(
                                        onPressed: () =>
                                            context.push('/auth/sign-in'),
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor:
                                              AppColors.textPrimary,
                                          side: const BorderSide(
                                            color: AppColors.borderSubtle,
                                            width: 1,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              999,
                                            ),
                                          ),
                                          backgroundColor: AppColors.surface,
                                        ),
                                        child: Text(
                                          l10n.authSignInWithEmail,
                                          style:
                                              AppTextStyles.authGetStartedEmailCta(
                                                context,
                                              ).copyWith(
                                                color: AppColors.textPrimary,
                                              ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: m.authGetStartedAfterEmailCtaGap,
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
                                        GestureDetector(
                                          onTap: () =>
                                              context.push('/auth/sign-up'),
                                          child: Text(
                                            l10n.authSignUp,
                                            style:
                                                AppTextStyles.authGetStartedFooterLink(
                                                  context,
                                                ).copyWith(
                                                  color: AppColors.textPrimary,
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
