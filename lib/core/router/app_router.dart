import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talker_flutter/talker_flutter.dart';

import '../auth/auth_state.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/login/presentation/login_screen.dart';
import '../../features/splash/presentation/splash_screen.dart';
import 'app_routes.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

/// GoRouter configuration - best practice: tách riêng, dễ test và maintain
GoRouter createAppRouter({AuthState? authState, Talker? talker}) {
  final auth = authState ?? AuthState();
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutePath.splash,
    debugLogDiagnostics: false, // Tắt log GoRouter - TalkerRouteObserver đã log route
    refreshListenable: auth,
    redirect: (context, state) => _redirect(context, state, auth),
    observers: talker != null ? [TalkerRouteObserver(talker)] : [],
    routes: [
      GoRoute(
        name: AppRouteName.splash,
        path: AppRoutePath.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        name: AppRouteName.login,
        path: AppRoutePath.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        name: AppRouteName.home,
        path: AppRoutePath.home,
        builder: (context, state) => const HomeScreen(),
      ),
      if (talker != null)
        GoRoute(
          name: AppRouteName.talker,
          path: AppRoutePath.talker,
          builder: (context, state) => TalkerScreen(talker: talker),
        ),
    ],
  );
}

/// Redirect logic: bảo vệ routes cần auth
/// Splash tự xử lý điều hướng sau khi hiển thị (trong SplashScreen)
String? _redirect(
  BuildContext context,
  GoRouterState state,
  AuthState authState,
) {
  final isLoggedIn = authState.isLoggedIn;
  final isOnSplash = state.matchedLocation == AppRoutePath.splash;
  final isOnLogin = state.matchedLocation == AppRoutePath.login;
  final isOnTalker = state.matchedLocation == AppRoutePath.talker;

  // Splash giữ nguyên - screen tự navigate sau delay
  if (isOnSplash) return null;

  // Talker (logs) - cho phép truy cập mọi lúc (màn debug)
  if (isOnTalker) return null;

  // Chưa đăng nhập nhưng cố truy cập route protected -> redirect login
  if (!isLoggedIn && !isOnLogin) {
    return AppRoutePath.login;
  }

  return null;
}
