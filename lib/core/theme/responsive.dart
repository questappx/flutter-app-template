import 'package:flutter/widgets.dart';

/// Width below which [AppResponsiveMetrics] uses the compact scale.
const double kSmallMobileBreakpointWidth = 360;

@immutable
class AppResponsiveMetrics {
  const AppResponsiveMetrics._(this.isSmallMobile);

  factory AppResponsiveMetrics.of(BuildContext context) =>
      AppResponsiveMetrics._(
        MediaQuery.sizeOf(context).width < kSmallMobileBreakpointWidth,
      );

  final bool isSmallMobile;

  double _pick(double compact, double comfortable) =>
      isSmallMobile ? compact : comfortable;

  // --- Auth card (sign-in + get-started) ---

  EdgeInsets get authCardContentPadding => EdgeInsets.fromLTRB(
        _pick(20, 24),
        _pick(24, 28),
        _pick(20, 24),
        _pick(22, 26),
      );

  double get authSocialRowGap => _pick(10, 12);

  /// Sign-in: space between welcome title and subtitle.
  double get authSignInTitleToSubtitleGap => _pick(8, 10);

  /// Sign-in: space after the welcome title block before the first field.
  double get authSignInWelcomeBlockBottomGap => _pick(22, 26);

  /// Sign-in: vertical space between stacked field groups.
  double get authSignInFieldStackGap => _pick(14, 16);

  /// Sign-in: gap after password field before the remember-me row.
  double get authSignInAfterPasswordGap => _pick(10, 12);

  /// Sign-in: gap before the primary outlined CTA.
  double get authSignInBeforePrimaryCtaGap => _pick(16, 20);

  /// Sign-in: gap around the “or sign in with” divider block.
  double get authSignInAroundDividerGap => _pick(18, 22);

  /// Sign-in: gap after divider before social buttons.
  double get authSignInAfterDividerGap => _pick(14, 16);

  /// Sign-in: gap after social row before the footer.
  double get authSignInAfterSocialRowGap => _pick(18, 22);

  /// Get-started: under the headline, above body copy.
  double get authGetStartedHeadlineToBodyGap => _pick(12, 14);

  /// Get-started: under body, above social row.
  double get authGetStartedBodyToSocialGap => _pick(22, 28);

  /// Get-started: under social row, above divider.
  double get authGetStartedSocialToDividerGap => _pick(20, 24);

  /// Get-started: under divider, above email CTA.
  double get authGetStartedBeforeEmailCtaGap => _pick(18, 22);

  /// Get-started: under email CTA, above footer.
  double get authGetStartedAfterEmailCtaGap => _pick(24, 32);

  // --- Auth typography (paired with card layouts above) ---

  double get authGetStartedHeadlineFontSize => _pick(20, 24);

  double get authGetStartedBodyFontSize => _pick(14, 15);

  double get authGetStartedEmailCtaFontSize => _pick(14, 15);

  double get authSignInTitleFontSize => _pick(26, 30);

  double get authSignInSubtitleFontSize => _pick(14, 15);

  double get authSignInFieldLabelFontSize => _pick(13, 14);

  // --- Onboarding ---

  double get onboardingWelcomeLogoWidth => _pick(150, 200);

  double get onboardingWelcomeLogoHeight => _pick(100, 250);
}

extension ResponsiveX on BuildContext {
  bool get isSmallMobile =>
      MediaQuery.sizeOf(this).width < kSmallMobileBreakpointWidth;

  bool get isMobile => MediaQuery.sizeOf(this).width < 600;

  double get hPadding => isSmallMobile ? 16 : 20;

  AppResponsiveMetrics get appMetrics => AppResponsiveMetrics.of(this);
}
