import 'package:flutter/material.dart';

import 'auth_state.dart';

/// InheritedWidget to provide AuthState down the widget tree
class AuthScope extends InheritedWidget {
  const AuthScope({
    required this.authState,
    required super.child,
    super.key,
  });

  final AuthState authState;

  static AuthState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AuthScope>();
    assert(scope != null, 'AuthScope not found. Wrap app with AuthScope.');
    return scope!.authState;
  }

  @override
  bool updateShouldNotify(AuthScope oldWidget) =>
      authState != oldWidget.authState;
}
