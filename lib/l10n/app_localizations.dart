import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Blue Courage'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navAskAi.
  ///
  /// In en, this message translates to:
  /// **'Ask AI'**
  String get navAskAi;

  /// No description provided for @navTraining.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get navTraining;

  /// No description provided for @navReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get navReports;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @reportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reportsTitle;

  /// No description provided for @reportsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Your progress reports will appear here.'**
  String get reportsPlaceholder;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to\nBlue Courage'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get onboardingStart;

  /// No description provided for @onboardingTrackRecoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Track Your\nRecovery'**
  String get onboardingTrackRecoveryTitle;

  /// No description provided for @onboardingAiPoweredMotivation.
  ///
  /// In en, this message translates to:
  /// **'AI-Powered Motivation'**
  String get onboardingAiPoweredMotivation;

  /// No description provided for @onboardingBuildDiscipline.
  ///
  /// In en, this message translates to:
  /// **'Build discipline,'**
  String get onboardingBuildDiscipline;

  /// No description provided for @onboardingTrainPurposeTitle.
  ///
  /// In en, this message translates to:
  /// **'Train with\nPurpose'**
  String get onboardingTrainPurposeTitle;

  /// No description provided for @onboardingGrowCommunity.
  ///
  /// In en, this message translates to:
  /// **'Grow With Community'**
  String get onboardingGrowCommunity;

  /// No description provided for @onboardingSetYourGoal.
  ///
  /// In en, this message translates to:
  /// **'Set Your Goal'**
  String get onboardingSetYourGoal;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingMeetPrefix.
  ///
  /// In en, this message translates to:
  /// **'Meet '**
  String get onboardingMeetPrefix;

  /// No description provided for @onboardingMeetName.
  ///
  /// In en, this message translates to:
  /// **'Jordan'**
  String get onboardingMeetName;

  /// No description provided for @onboardingTrainerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your AI Master Trainer\navailable 24/7.'**
  String get onboardingTrainerSubtitle;

  /// No description provided for @onboardingChipAiMasterBlueCoverage.
  ///
  /// In en, this message translates to:
  /// **'AI Master Blue Coverage'**
  String get onboardingChipAiMasterBlueCoverage;

  /// No description provided for @onboardingSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get onboardingSignIn;

  /// No description provided for @onboardingDontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get onboardingDontHaveAccount;

  /// No description provided for @onboardingSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get onboardingSignUp;

  /// No description provided for @authGetStartedHeadline.
  ///
  /// In en, this message translates to:
  /// **'Your New Running Buddy is\nAI-Powered'**
  String get authGetStartedHeadline;

  /// No description provided for @authGetStartedBody.
  ///
  /// In en, this message translates to:
  /// **'Get real-time feedback, post-run insights, and tailored goals made just for you — no guesswork, just results.'**
  String get authGetStartedBody;

  /// No description provided for @authContinueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authContinueWithGoogle;

  /// No description provided for @authContinueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get authContinueWithApple;

  /// No description provided for @authOrSignInWith.
  ///
  /// In en, this message translates to:
  /// **'Or sign in with'**
  String get authOrSignInWith;

  /// No description provided for @authSignInWithEmail.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Email'**
  String get authSignInWithEmail;

  /// No description provided for @authDontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get authDontHaveAccount;

  /// No description provided for @authSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get authSignUp;

  /// No description provided for @authSignInWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back!'**
  String get authSignInWelcomeTitle;

  /// No description provided for @authSignInWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to your account'**
  String get authSignInWelcomeSubtitle;

  /// No description provided for @authEmailFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Fatima@runningapp.com'**
  String get authEmailFieldHint;

  /// No description provided for @authPasswordFieldHint.
  ///
  /// In en, this message translates to:
  /// **'********'**
  String get authPasswordFieldHint;

  /// No description provided for @authRememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get authRememberMe;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get authForgotPassword;

  /// No description provided for @authenticationAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Authentication'**
  String get authenticationAppBarTitle;

  /// No description provided for @authWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get authWelcomeBack;

  /// No description provided for @authSignInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue your training journey.'**
  String get authSignInSubtitle;

  /// No description provided for @authEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'E-mail or Username'**
  String get authEmailLabel;

  /// No description provided for @authPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPasswordLabel;

  /// No description provided for @authSigningIn.
  ///
  /// In en, this message translates to:
  /// **'Signing In...'**
  String get authSigningIn;

  /// No description provided for @authSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get authSignIn;

  /// No description provided for @authUnableToLogin.
  ///
  /// In en, this message translates to:
  /// **'Unable to login. Please try again.'**
  String get authUnableToLogin;

  /// No description provided for @authCredentialsIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Your email or password is incorrect'**
  String get authCredentialsIncorrect;

  /// No description provided for @authEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email or username'**
  String get authEmailRequired;

  /// No description provided for @authPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get authPasswordRequired;

  /// No description provided for @authWarningBannerIconSemantics.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get authWarningBannerIconSemantics;

  /// No description provided for @authLoginSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Login Successful! ✨'**
  String get authLoginSuccessTitle;

  /// No description provided for @authLoginSuccessSemanticsLabel.
  ///
  /// In en, this message translates to:
  /// **'Login successful'**
  String get authLoginSuccessSemanticsLabel;

  /// No description provided for @authLoginSuccessContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get authLoginSuccessContinue;

  /// No description provided for @authSignUpWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome, Runner!'**
  String get authSignUpWelcomeTitle;

  /// No description provided for @authSignUpWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Please create your account'**
  String get authSignUpWelcomeSubtitle;

  /// No description provided for @authFullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get authFullNameLabel;

  /// No description provided for @authFullNameFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Fatima'**
  String get authFullNameFieldHint;

  /// No description provided for @authFullNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get authFullNameRequired;

  /// No description provided for @authSignUpEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'E-mail'**
  String get authSignUpEmailLabel;

  /// No description provided for @authConfirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get authConfirmPasswordLabel;

  /// No description provided for @authConfirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get authConfirmPasswordRequired;

  /// No description provided for @authSignUpCta.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get authSignUpCta;

  /// No description provided for @authHaveAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'Have an account? '**
  String get authHaveAccountPrompt;

  /// No description provided for @authInvalidEmailBanner.
  ///
  /// In en, this message translates to:
  /// **'Your email is invalid'**
  String get authInvalidEmailBanner;

  /// No description provided for @authPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get authPasswordMismatch;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// No description provided for @homeDailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily Goal'**
  String get homeDailyGoal;

  /// No description provided for @homeDailyGoalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your progress today'**
  String get homeDailyGoalSubtitle;

  /// No description provided for @homeQuickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get homeQuickActions;

  /// No description provided for @homeAskAi.
  ///
  /// In en, this message translates to:
  /// **'Ask AI'**
  String get homeAskAi;

  /// No description provided for @homeFindPair.
  ///
  /// In en, this message translates to:
  /// **'Find Pair'**
  String get homeFindPair;

  /// No description provided for @homeOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get homeOverview;

  /// No description provided for @askAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask AI'**
  String get askAiTitle;

  /// No description provided for @askAiWhatHelp.
  ///
  /// In en, this message translates to:
  /// **'What do you need help with?'**
  String get askAiWhatHelp;

  /// No description provided for @askAiPromptHint.
  ///
  /// In en, this message translates to:
  /// **'Create a speed and endurance plan for this week.'**
  String get askAiPromptHint;

  /// No description provided for @askAiGenerating.
  ///
  /// In en, this message translates to:
  /// **'Generating...'**
  String get askAiGenerating;

  /// No description provided for @askAiGeneratePlan.
  ///
  /// In en, this message translates to:
  /// **'Generate Plan'**
  String get askAiGeneratePlan;

  /// No description provided for @askAiResponseTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Response'**
  String get askAiResponseTitle;

  /// No description provided for @askAiResponsePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Your response will appear here.'**
  String get askAiResponsePlaceholder;

  /// No description provided for @askAiSuggestedPlan.
  ///
  /// In en, this message translates to:
  /// **'Suggested plan for \"{prompt}\": warm-up 10 min, technique drills, and cooldown.'**
  String askAiSuggestedPlan(String prompt);

  /// No description provided for @trainingProgramsTitle.
  ///
  /// In en, this message translates to:
  /// **'Training Programs'**
  String get trainingProgramsTitle;

  /// No description provided for @programStrengthBuilder.
  ///
  /// In en, this message translates to:
  /// **'Strength Builder'**
  String get programStrengthBuilder;

  /// No description provided for @programMobilityFocus.
  ///
  /// In en, this message translates to:
  /// **'Mobility Focus'**
  String get programMobilityFocus;

  /// No description provided for @programBeginnerEndurance.
  ///
  /// In en, this message translates to:
  /// **'Beginner Endurance'**
  String get programBeginnerEndurance;

  /// No description provided for @trainingProgramWeeksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'4 weeks program'**
  String get trainingProgramWeeksSubtitle;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get viewDetails;

  /// No description provided for @trainingOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Training Overview'**
  String get trainingOverviewTitle;

  /// No description provided for @trainingProgramSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Program Summary'**
  String get trainingProgramSummaryTitle;

  /// No description provided for @trainingOverviewSummary.
  ///
  /// In en, this message translates to:
  /// **'This plan combines conditioning, mobility, and skill sessions across 4 weeks.'**
  String get trainingOverviewSummary;

  /// No description provided for @trainingThisWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get trainingThisWeekTitle;

  /// No description provided for @trainingWeekMon.
  ///
  /// In en, this message translates to:
  /// **'Mon - Cardio + Core'**
  String get trainingWeekMon;

  /// No description provided for @trainingWeekWed.
  ///
  /// In en, this message translates to:
  /// **'Wed - Strength + Mobility'**
  String get trainingWeekWed;

  /// No description provided for @trainingWeekFri.
  ///
  /// In en, this message translates to:
  /// **'Fri - Endurance Intervals'**
  String get trainingWeekFri;

  /// No description provided for @trainingPairCta.
  ///
  /// In en, this message translates to:
  /// **'Pair for this training'**
  String get trainingPairCta;

  /// No description provided for @pairingTitle.
  ///
  /// In en, this message translates to:
  /// **'Pairing'**
  String get pairingTitle;

  /// No description provided for @pairingFindPartnerTitle.
  ///
  /// In en, this message translates to:
  /// **'Find a partner'**
  String get pairingFindPartnerTitle;

  /// No description provided for @pairingFindPartnerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get matched by level and schedule'**
  String get pairingFindPartnerSubtitle;

  /// No description provided for @pairingSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching...'**
  String get pairingSearching;

  /// No description provided for @pairingFindPartner.
  ///
  /// In en, this message translates to:
  /// **'Find partner'**
  String get pairingFindPartner;

  /// No description provided for @pairingMatchResult.
  ///
  /// In en, this message translates to:
  /// **'Match Result'**
  String get pairingMatchResult;

  /// No description provided for @pairingNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No active match yet.'**
  String get pairingNoMatch;

  /// No description provided for @pairingPairedWith.
  ///
  /// In en, this message translates to:
  /// **'You are paired with {name}'**
  String pairingPairedWith(String name);

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileAthleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Athlete Profile'**
  String get profileAthleteTitle;

  /// No description provided for @profileStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get profileStatsTitle;

  /// No description provided for @profileNameLine.
  ///
  /// In en, this message translates to:
  /// **'Name: {name}'**
  String profileNameLine(String name);

  /// No description provided for @profileLevelLine.
  ///
  /// In en, this message translates to:
  /// **'Level: {level}'**
  String profileLevelLine(String level);

  /// No description provided for @profileWeeklyGoalLine.
  ///
  /// In en, this message translates to:
  /// **'Weekly Goal: {count} sessions'**
  String profileWeeklyGoalLine(int count);

  /// No description provided for @profileProgramsLine.
  ///
  /// In en, this message translates to:
  /// **'Programs: {count}'**
  String profileProgramsLine(int count);

  /// No description provided for @profileStreakLine.
  ///
  /// In en, this message translates to:
  /// **'Streak: {days} days'**
  String profileStreakLine(int days);

  /// No description provided for @profilePairsLine.
  ///
  /// In en, this message translates to:
  /// **'Pairs: {count}'**
  String profilePairsLine(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
