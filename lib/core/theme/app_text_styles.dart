import 'package:blue_courage/core/theme/responsive.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  static TextTheme textTheme() {
    final base = GoogleFonts.interTextTheme();
    return base.copyWith(
      headlineLarge: heading1,
      headlineMedium: heading2,
      headlineSmall: heading3,
      titleLarge: subheading,
      titleMedium: sectionTitle,
      bodyLarge: body,
      bodyMedium: bodySmall,
      labelLarge: button,
    );
  }

  static TextStyle get onboardingHeading1 => GoogleFonts.urbanist(
    fontSize: 40,
    fontWeight: FontWeight.w500,
    height: 1.2,
  );

  static TextStyle get inter => GoogleFonts.inter(fontSize: 32);

  static TextStyle get heading1 =>
      GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w700, height: 1.2);

  static TextStyle get heading2 =>
      GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w700, height: 1.2);

  static TextStyle get heading3 => GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 1.25,
  );

  static TextStyle get subheading =>
      GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w600, height: 1.3);

  static TextStyle get sectionTitle =>
      GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, height: 1.3);

  static TextStyle get body => GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.45,
  );

  static TextStyle get urbanist => GoogleFonts.urbanist(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.45,
  );

  static TextStyle get bodySmall => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.45,
  );

  static TextStyle get bold =>
      GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, height: 1.4);

  static TextStyle get button =>
      GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, height: 1.2);

  // --- Auth get-started (responsive via [context]) ---

  static TextStyle authGetStartedHeadline(BuildContext context) =>
      GoogleFonts.urbanist(
        fontSize: context.appMetrics.authGetStartedHeadlineFontSize,
        fontWeight: FontWeight.w600,
        height: 1.25,
      );

  static TextStyle authGetStartedBody(BuildContext context) =>
      GoogleFonts.inter(
        fontSize: context.appMetrics.authGetStartedBodyFontSize,
        fontWeight: FontWeight.w400,
        height: 1.5,
      );

  static TextStyle get authGetStartedDividerLabel =>
      bodySmall.copyWith(fontSize: 13, fontWeight: FontWeight.w500);

  static TextStyle authGetStartedEmailCta(BuildContext context) =>
      bodySmall.copyWith(
        fontWeight: FontWeight.w600,
        fontSize: context.appMetrics.authGetStartedEmailCtaFontSize,
      );

  static TextStyle authGetStartedFooterPrompt(BuildContext context) =>
      urbanist.copyWith(fontSize: 14);

  static TextStyle authGetStartedFooterLink(BuildContext context) =>
      urbanist.copyWith(fontSize: 14, fontWeight: FontWeight.w700);

  // --- Auth sign-in ---

  static TextStyle authSignInTitle(BuildContext context) =>
      GoogleFonts.urbanist(
        fontSize: context.appMetrics.authSignInTitleFontSize,
        fontWeight: FontWeight.w600,
        height: 1.2,
      );

  static TextStyle authSignInSubtitle(BuildContext context) =>
      GoogleFonts.inter(
        fontSize: context.appMetrics.authSignInSubtitleFontSize,
        fontWeight: FontWeight.w400,
        height: 1.45,
      );

  static TextStyle authSignInFieldLabel(BuildContext context) =>
      bodySmall.copyWith(
        fontWeight: FontWeight.w600,
        fontSize: context.appMetrics.authSignInFieldLabelFontSize,
      );
}
