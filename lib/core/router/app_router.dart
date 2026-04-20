import 'package:blue_courage/core/shell/main_dashboard_shell.dart';
import 'package:blue_courage/features/ask_ai/presentation/pages/ask_ai_page.dart';
import 'package:blue_courage/features/authentication/presentation/pages/auth_get_started_page.dart';
import 'package:blue_courage/features/authentication/presentation/pages/authentication_page.dart';
import 'package:blue_courage/features/authentication/presentation/pages/sign_in_page.dart';
import 'package:blue_courage/features/authentication/presentation/pages/sign_up_page.dart';
import 'package:blue_courage/features/home/presentation/pages/home_page.dart';
import 'package:blue_courage/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:blue_courage/features/pairing/presentation/pages/pairing_page.dart';
import 'package:blue_courage/features/profile/presentation/pages/profile_page.dart';
import 'package:blue_courage/features/reports/presentation/pages/reports_page.dart';
import 'package:blue_courage/features/training_overview/presentation/pages/training_overview_page.dart';
import 'package:blue_courage/features/training_programs/presentation/pages/training_programs_page.dart';
import 'package:go_router/go_router.dart';

GoRouter getAppRouter() {
  return GoRouter(
    initialLocation: '/onboarding',
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/auth',
        builder: (context, state) => const AuthGetStartedPage(),
      ),
      GoRoute(
        path: '/auth/sign-in',
        builder: (context, state) => const SignInPage(),
      ),
      GoRoute(
        path: '/auth/sign-up',
        builder: (context, state) => const SignUpPage(),
      ),
      GoRoute(
        path: '/auth/email',
        builder: (context, state) => const AuthenticationPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainDashboardShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/training-programs',
                builder: (context, state) => const TrainingProgramsPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/ask-ai',
                builder: (context, state) => const AskAiPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/reports',
                builder: (context, state) => const ReportsPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/training-overview',
        builder: (context, state) => const TrainingOverviewPage(),
      ),
      GoRoute(
        path: '/pairing',
        builder: (context, state) => const PairingPage(),
      ),
    ],
  );
}
