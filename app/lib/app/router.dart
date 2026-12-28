import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/alerts/alerts_page.dart';
import '../features/auth/sign_in_page.dart';
import '../features/auth/signed_in.dart';
import '../features/audit/audit_page.dart';
import '../features/entry/assign_page.dart';
import '../features/entry/entry_hub_page.dart';
import '../features/entry/new_client_page.dart';
import '../features/entry/new_worker_page.dart';
import '../features/entry/payment_page.dart';
import '../features/entry/swap_page.dart';
import '../features/shell/app_shell.dart';
import 'motion.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final motion = HctMotion.page;
  final signedIn = ref.watch(signedInProvider);

  return GoRouter(
    initialLocation: '/',
    // one gate: nothing but the sign-in screen is reachable without a
    // session, and the sign-in screen is unreachable with one
    redirect: (context, state) {
      final atSignIn = state.matchedLocation == '/signin';
      if (!signedIn && !atSignIn) return '/signin';
      if (signedIn && atSignIn) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/signin',
        builder: (_, _) => const SignInPage(),
      ),
      GoRoute(path: '/', builder: (_, _) => const AppShell()),
      GoRoute(
        path: '/audit',
        pageBuilder: (context, state) =>
            _push(context, state, const AuditPage(), motion),
      ),
      GoRoute(
        path: '/alerts',
        pageBuilder: (context, state) =>
            _push(context, state, const AlertsPage(), motion),
      ),
      GoRoute(
        path: '/new',
        pageBuilder: (context, state) =>
            _push(context, state, const EntryHubPage(), motion),
      ),
      GoRoute(
        path: '/client/new',
        pageBuilder: (context, state) =>
            _push(context, state, const NewClientPage(), motion),
      ),
      GoRoute(
        path: '/worker/new',
        pageBuilder: (context, state) =>
            _push(context, state, const NewWorkerPage(), motion),
      ),
      GoRoute(
        path: '/assign',
        pageBuilder: (context, state) =>
            _push(context, state, const AssignPage(), motion),
      ),
      GoRoute(
        path: '/swap',
        pageBuilder: (context, state) =>
            _push(context, state, const SwapPage(), motion),
      ),
      GoRoute(
        path: '/payment',
        pageBuilder: (context, state) =>
            _push(context, state, const PaymentPage(), motion),
      ),
    ],
  );
});

/// Pushed screens slide in from the inline start and back out the same
/// way, which is the one transition the prototype left alone.
CustomTransitionPage<void> _push(
  BuildContext context,
  GoRouterState state,
  Widget child,
  Duration duration,
) {
  final reduced = MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  return CustomTransitionPage<void>(
    key: state.pageKey,
    transitionDuration: reduced ? Duration.zero : duration,
    reverseTransitionDuration: reduced ? Duration.zero : duration,
    child: child,
    transitionsBuilder: (context, animation, secondary, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: HctMotion.enterCurve,
        reverseCurve: HctMotion.exitCurve,
      );
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      );
    },
  );
}
