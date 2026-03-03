import 'package:flutter/material.dart';

import '../../../core/auth/auth_scope.dart';
import '../../../core/router/router_extensions.dart';
import '../../../core/talker/talker_scope.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('IELTS Band Up'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              TalkerScope.of(context).info('Home: user logged out');
              AuthScope.of(context).logout();
              context.goToLogin();
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.home, size: 64, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16),
            Text(
              'Chào mừng!',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
      ),
    );
  }
}
