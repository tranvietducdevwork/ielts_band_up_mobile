import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../router/app_routes.dart';

/// FAB to open Talker logs. Hidden when on Splash or Talker screen.
class TalkerFab extends StatefulWidget {
  const TalkerFab({super.key, required this.router});

  final GoRouter router;

  @override
  State<TalkerFab> createState() => _TalkerFabState();
}

class _TalkerFabState extends State<TalkerFab> {
  bool _isOnRoute(String name, String pathSegment) {
    try {
      final config = widget.router.routerDelegate.currentConfiguration;
      final top = config.lastOrNull;
      return top?.route.name == name || config.uri.path.contains(pathSegment);
    } catch (_) {
      return false;
    }
  }

  bool get _shouldHideFab =>
      _isOnRoute(AppRouteName.talker, 'talker') ||
      _isOnRoute(AppRouteName.splash, 'splash');

  @override
  void initState() {
    super.initState();
    widget.router.routerDelegate.addListener(_onRouteChange);
  }

  @override
  void dispose() {
    widget.router.routerDelegate.removeListener(_onRouteChange);
    super.dispose();
  }

  void _onRouteChange() => setState(() {});

  Future<void> _onPressed() async {
    await widget.router.push(AppRoutePath.talker);
  }

  @override
  Widget build(BuildContext context) {
    return _shouldHideFab
        ? const SizedBox.shrink()
        : Positioned(
            right: 16,
            bottom: 80,
            child: SafeArea(
              child: FloatingActionButton.small(
                heroTag: 'talker_logs',
                onPressed: _onPressed,
                child: const Icon(Icons.article_outlined),
              ),
            ),
          );
  }
}
