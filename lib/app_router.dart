// lib/routing/app_router.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:heimwatt_flutter/ui/auth/login/login_page.dart';
import 'package:heimwatt_flutter/ui/auth/check_email/check_email_page.dart';
import 'package:heimwatt_flutter/ui/auth/password_status/password_status_page.dart';
import 'package:heimwatt_flutter/ui/auth/password_reset/password_reset_page.dart';
import 'package:heimwatt_flutter/ui/auth/registration/registration_page.dart';
import 'package:heimwatt_flutter/ui/dashboard/dashboard_page.dart';
import 'package:heimwatt_flutter/ui/deal/deal_page.dart';
import 'package:heimwatt_flutter/ui/profile/profile_page.dart';

import 'core/firebase/auth_service.dart';

/// Bridges a Stream to GoRouter's refreshListenable
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    _sub = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _sub;

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}

GoRouter buildAppRouter(AuthService auth) {
  const loginPath = '/';
  const registrationPath = '/registration';
  const resetPath = '/password-reset';
  const checkEmailPath = '/check-email';
  const passwordStatusPath = '/password-status';

  const dashboardPath = '/dashboard';
  const profilePath = '/profile';

  return GoRouter(
    initialLocation: loginPath,
    debugLogDiagnostics: false,
    refreshListenable: Listenable.merge([
      GoRouterRefreshStream(auth.authState),
      auth.authFlowBusy,
    ]),
    redirect: (context, state) {
      final user = auth.user;
      final loc = state.matchedLocation;

      final isAuthPage =
          loc == loginPath ||
          loc == registrationPath ||
          loc == resetPath ||
          loc == checkEmailPath ||
          loc == passwordStatusPath;

      final isResetFlow = 
          loc == resetPath || 
          loc == checkEmailPath || 
          loc == passwordStatusPath;

      // ✅ while registration/login flow is busy, do not redirect
      if (auth.authFlowBusy.value) return null;

      if (user == null && !isAuthPage) {
        final from = Uri.encodeComponent(state.uri.toString());
        return '$loginPath?from=$from';
      }

      if (user != null && isAuthPage && !isResetFlow) {
        final from = state.uri.queryParameters['from'];
        return (from != null && from.isNotEmpty)
            ? Uri.decodeComponent(from)
            : dashboardPath;
      }

      return null;
    },
    routes: [
      // Optional: splash while Firebase warms up (very first frame)
      GoRoute(path: '/_splash', builder: (ctx, st) => const _SplashPage()),
      GoRoute(path: loginPath, builder: (ctx, st) => LoginPage()),
      GoRoute(
        path: registrationPath,
        builder: (context, state) {
          final qp = state.uri.queryParameters;

          final contactId = qp['contact_id'];
          final email = qp['email'];

          return RegistrationPage(
            email: email ?? '',
            contactId: contactId ?? '',
          );
        },
      ),
      GoRoute(path: resetPath, builder: (ctx, st) => const PasswordResetPage()),
      GoRoute(
        path: checkEmailPath,
        builder: (context, state) {
          final email = state.extra as String? ?? '';
          return CheckEmailPage(email: email);
        },
      ),
      GoRoute(
        path: passwordStatusPath,
        builder: (context, state) {
          final isSuccess = state.extra as bool? ?? false;
          return PasswordStatusPage(isSuccess: isSuccess);
        },
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardPage(),
        routes: [
          GoRoute(
            path: 'deal/:dealId', // /dashboard/deal/123
            builder: (context, state) {
              final dealId = state.pathParameters['dealId']!;
              return DealPage(dealId: dealId);
            },
          ),
          GoRoute(
            path: profilePath, // becomes /dashboard/profile
            builder: (context, state) => const ProfilePage(),
          ),
        ],
      ),
    ],
  );
}

class _SplashPage extends StatelessWidget {
  const _SplashPage();

  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: CircularProgressIndicator()));
}