import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talker_flutter/talker_flutter.dart';

import 'core/auth/auth_scope.dart';
import 'core/auth/auth_state.dart';
import 'core/router/app_router.dart';
import 'core/talker/talker_fab.dart';
import 'core/talker/talker_scope.dart';

class App extends StatefulWidget {
  const App({super.key, required this.talker});

  final Talker talker;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final _authState = AuthState();
  late final GoRouter _router = createAppRouter(
    authState: _authState,
    talker: widget.talker,
  );

  @override
  Widget build(BuildContext context) {
    return TalkerScope(
      talker: widget.talker,
      child: AuthScope(
        authState: _authState,
        child: TalkerWrapper(
          talker: widget.talker,
          child: MaterialApp.router(
            title: 'IELTS Band Up',
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
            ),
            routerConfig: _router,
            builder: (context, child) {
              return Stack(
                children: [
                  child!,
                  if (kDebugMode) TalkerFab(router: _router),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
