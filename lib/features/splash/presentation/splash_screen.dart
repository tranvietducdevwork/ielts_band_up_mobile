import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/auth/auth_scope.dart';
import '../../../core/router/router_extensions.dart';
import '../../../core/talker/talker_scope.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    final talker = TalkerScope.of(context);
    final isLoggedIn = AuthScope.of(context).isLoggedIn;
    talker.debug('Splash: navigating to ${isLoggedIn ? "Home" : "Login"}');
    if (isLoggedIn) {
      context.goToHome();
    } else {
      context.goToLogin();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.school, size: 80, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 24),
            Text(
              'IELTS Band Up',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
