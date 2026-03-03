import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';

/// Extension methods for navigation - shorter calls
/// Usage: context.goToHome() instead of context.goNamed(AppRouteName.home)
extension AppRouterExtensions on BuildContext {
  void goToSplash() => goNamed(AppRouteName.splash);
  void goToLogin() => goNamed(AppRouteName.login);
  void goToHome() => goNamed(AppRouteName.home);
  void goToTalker() => goNamed(AppRouteName.talker);
}
