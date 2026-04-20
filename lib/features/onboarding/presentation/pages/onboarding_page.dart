import 'dart:ui';

import 'package:blue_courage/core/theme/app_text_styles.dart';
import 'package:blue_courage/core/theme/responsive.dart';
import 'package:blue_courage/features/onboarding/presentation/providers/onboarding_step_provider.dart';
import 'package:blue_courage/gen/assets.gen.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  void _nextStep() {
    ref.read(onboardingStepProvider.notifier).goNext();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final step = ref.watch(onboardingStepProvider);
    return Scaffold(
      backgroundColor: const Color(0xFFECEFF3),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 150),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (child, animation) {
          return FadeTransition(opacity: animation, child: child);
        },
        child: KeyedSubtree(
          key: ValueKey<int>(step),
          child: _buildStep(context, l10n, step),
        ),
      ),
    );
  }

  Widget _buildStep(BuildContext context, AppLocalizations l10n, int step) {
    return switch (step) {
      0 => _buildWelcomeStep(context, l10n),
      1 => _buildImageStep(
        context,
        l10n,
        title: l10n.onboardingTrackRecoveryTitle,
        topChipText: l10n.onboardingAiPoweredMotivation,
        bottomChipText: l10n.onboardingBuildDiscipline,
        foregroundImage: Assets.containers.onboarding.onboardingPerson1.provider(),
        isFirstStep: true,
      ),
      2 => _buildImageStep(
        context,
        l10n,
        title: l10n.onboardingTrainPurposeTitle,
        topChipText: l10n.onboardingGrowCommunity,
        bottomChipText: l10n.onboardingSetYourGoal,
        foregroundImage: Assets.containers.onboarding.onboardingPerson2.provider(),
        isFirstStep: false,
      ),
      _ => _buildFinalStep(context, l10n),
    };
  }

  Widget _buildWelcomeStep(BuildContext context, AppLocalizations l10n) {
    final m = context.appMetrics;
    return Stack(
      fit: StackFit.expand,
      children: [
        Align(
          alignment: Alignment.bottomCenter,
          child: Assets.containers.onboarding.onboardingBottomContainer.image(
            fit: BoxFit.fitWidth,
            width: MediaQuery.sizeOf(context).width,
          ),
        ),
        SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: context.hPadding),
            child: Column(
              children: [
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Assets.icons.blueCourageLogoPng.image(
                    height: 110,
                    width: 110,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.onboardingWelcomeTitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.onboardingHeading1.copyWith(
                    color: const Color(0xFF2D2D2D),
                    fontWeight: FontWeight.w500,
                    height: 1.5,
                  ),
                ),
                Assets.icons.appLogo.image(
                  width: m.onboardingWelcomeLogoWidth,
                  height: m.onboardingWelcomeLogoHeight,
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF1E1E1E),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                      minimumSize: const Size.fromHeight(44),
                    ),
                    onPressed: _nextStep,
                    child: Text(
                      l10n.onboardingStart,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 26),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildImageStep(
    BuildContext context,
    AppLocalizations l10n, {
    required String title,
    required String topChipText,
    required String bottomChipText,
    required ImageProvider foregroundImage,
    required bool isFirstStep,
  }) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    // final imageHeight = screenHeight * 0.72;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 0,
          vertical: 0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            Padding(padding: EdgeInsets.all(20), child: Text(
              title,
              style: AppTextStyles.inter.copyWith(
                color: const Color.fromARGB(255, 0, 0, 0),
                fontWeight: FontWeight.w300,
                height: 1.0,
                fontSize: 50,
              ),
            ),),

            Expanded(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  
                 Align(
                  alignment: Alignment.centerLeft,
                  child: Assets.containers.onboarding.onboardingAsset1.image(

                      fit: BoxFit.cover,
                    ),
                  // child: Container(
                  //     color: Colors.red,
                  //     padding: EdgeInsets.all(0),
                  //     child: 
                  //   ),
                 ),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Container(
                      child: Image(
  image: foregroundImage,
  fit: BoxFit.contain,
)
                    )
                  ),
                  
                  Positioned(
                    left: isFirstStep ? 20 : null,
                    right: isFirstStep ? null : 20,
                    bottom: screenHeight * 0.42,
                    child: _buildChip(topChipText),
                  ),
                  Positioned(
                    right: isFirstStep ? 20 : null,
                    left: isFirstStep ? null : 20,
                    bottom: screenHeight * 0.30,
                    child: _buildChip(bottomChipText),
                  ),
                  Positioned(
                    right: 16,
                    bottom: 16,
                    child: SizedBox(
                      width: 100,
                      child: FilledButton(
                        
                        style: FilledButton.styleFrom(
                          padding: EdgeInsets.zero,
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF1E1E1E),
                          minimumSize: const Size.fromHeight(48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                        onPressed: _nextStep,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              l10n.onboardingNext,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(Icons.arrow_forward_ios_rounded, size: 14),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFinalStep(BuildContext context, AppLocalizations l10n) {
    return SafeArea(
      child: Container(
        // padding: EdgeInsets.symmetric(horizontal: context.hPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 45),
            Padding(padding: EdgeInsets.symmetric(horizontal: context.hPadding), child: RichText(
              text: TextSpan(
                style: AppTextStyles.inter.copyWith(
                  color: const Color(0xFF202329),
                  fontWeight: FontWeight.w300,
                  fontSize: 50,
                ),
                children: [
                  TextSpan(text: l10n.onboardingMeetPrefix),
                  TextSpan(
                    text: l10n.onboardingMeetName,
                    style: const TextStyle(color: Color(0xFF5C6068)),
                  ),
                ],
              ),
            ),),
            const SizedBox(height: 8),
            Padding(padding: EdgeInsets.symmetric(horizontal: context.hPadding), child: Text(
              l10n.onboardingTrainerSubtitle,
              style: AppTextStyles.subheading.copyWith(
                color: const Color(0xFF30343B),
                fontWeight: FontWeight.w500,  
              ),
            ),),
            const SizedBox(height: 24),
            Expanded(
              child: Stack(
                children: [

                   Align(
                  alignment: Alignment.centerLeft,
                  child: Assets.containers.onboarding.onboardingAsset1.image(
                    width: MediaQuery.sizeOf(context).width/2,
                    height: MediaQuery.sizeOf(context).height/2,
                      fit: BoxFit.cover,
                    ),
                 ),
                  Positioned(
                    left: -160,
                    top: MediaQuery.sizeOf(context).height * 0.10,
                    child: Assets.icons.appLogo.image(
                      width: 300,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Positioned(
                    left: 24,
                    bottom: MediaQuery.sizeOf(context).height * 0.4,
                    child: _buildChip(l10n.onboardingChipAiMasterBlueCoverage, isLightBlur: true),
                  ),
                  Positioned(
                    left: 24,
                    bottom: MediaQuery.sizeOf(context).height * 0.30,
                    child: _buildChip(l10n.onboardingSetYourGoal, isLightBlur: true),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: context.hPadding),
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF1E1E1E),
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                onPressed: () => context.go('/auth'),
                child:  Text(l10n.onboardingSignIn, style: AppTextStyles.bodySmall.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: TextButton(
                onPressed: () => context.go('/auth'),
                child: RichText(
                  text: TextSpan(
                    style: AppTextStyles.bodySmall.copyWith(
                      color: const Color(0xFF555A63),
                    ),
                    children:  [
                      TextSpan(text: l10n.onboardingDontHaveAccount, style: AppTextStyles.urbanist.copyWith(fontSize: 14)),
                      TextSpan(
                        text: l10n.onboardingSignUp,
                        style: AppTextStyles.urbanist.copyWith(
                          color: Color(0xFF1E1E1E),
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(String text, {isLightBlur = false}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(999),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: isLightBlur ? const Color.fromARGB(255, 103, 125, 159).withOpacity(0.2) : const Color.fromARGB(255, 46, 59, 66).withOpacity(0.2) , // lighter overlay
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          text,
          style: AppTextStyles.body.copyWith(
            color: Colors.white, // force clean readable text
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    ),
  );
}
}
