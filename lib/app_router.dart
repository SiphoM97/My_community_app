import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Auth Screens
import 'features/auth/presentation/splash_screen.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/auth/presentation/signup_screen.dart';
import 'features/auth/presentation/forgot_password_screen.dart';
import 'features/auth/presentation/select_role_screen.dart'; // ✅ updated
import 'features/auth/presentation/citizen_create_account_screen.dart';
import 'features/auth/presentation/citizen_select_region_screen.dart';

// Municipal Worker Screens
import 'features/auth/presentation/municipal_worker_create_account_screen.dart';
import 'features/auth/presentation/municipal_verification_screen.dart';

// Report / Home Screens
import 'features/report/presentation/home_screen.dart';
import 'features/report/presentation/report_issue_screen.dart';
import 'features/submissions/presentation/my_submissions_screen.dart';
import 'features/submissions/presentation/submission_details_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      // 🔹 Splash
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),

      // 🔹 Auth
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: '/select-role', // ✅ updated from select-position
        name: 'select-role',
        builder: (context, state) => const SelectRoleScreen(), // ✅ updated
      ),
      GoRoute(
        path: '/citizen/create-account',
        name: 'citizen-create-account',
        builder: (context, state) => const CitizenCreateAccountScreen(),
      ),
      GoRoute(
        path: '/citizen/select-region',
        name: 'citizen-select-region',
        builder: (context, state) => const CitizenSelectRegionScreen(),
      ),

      // 🔹 Municipal Worker
      GoRoute(
        path: '/municipal-worker/signup',
        name: 'municipal-worker-signup',
        builder: (context, state) => const MunicipalWorkerCreateAccountScreen(),
      ),
      GoRoute(
        path: '/municipal-worker/verification',
        name: 'municipal-worker-verification',
        builder: (context, state) => const MunicipalVerificationScreen(),
      ),

      // 🔹 Password Reset
      GoRoute(
        path: '/forgot-password',
        name: 'forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      // 🔹 Home / Reports
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/report-issue',
        name: 'report-issue',
        builder: (context, state) => const ReportIssueScreen(),
      ),
      GoRoute(
        path: '/my-submissions',
        name: 'my-submissions',
        builder: (context, state) => const MySubmissionsScreen(),
      ),
      GoRoute(
        path: '/submission-details',
        name: 'submission-details',
        builder: (context, state) {
          final report = state.extra as Map<String, String>?;
          if (report == null) {
            return const Scaffold(
              body: Center(child: Text('No submission data provided')),
            );
          }
          return SubmissionDetailsScreen(report: report);
        },
      ),
    ],
  );
}
