import 'dart:async';

import 'package:flutter/material.dart';
import 'package:talker_flutter/talker_flutter.dart';

import 'app.dart';
import 'core/supabase/supabase_config.dart';
import 'core/talker/talker_log_interceptor.dart';

void main() {
  final talker = TalkerFlutter.init(
    settings: TalkerSettings(
      titles: {
        TalkerKey.verbose: 'VERBOSE',
        TalkerKey.debug: 'DEBUG',
        TalkerKey.info: 'INFO',
        TalkerKey.warning: 'WARNING',
        TalkerKey.error: 'ERROR',
        TalkerKey.exception: 'EXCEPTION',
        TalkerKey.critical: 'CRITICAL',
        TalkerKey.route: 'ROUTE',
      },
      colors: {
        TalkerKey.verbose: (AnsiPen()..gray()),
        TalkerKey.debug: (AnsiPen()..cyan()),
        TalkerKey.info: (AnsiPen()..blue()),
        TalkerKey.warning: (AnsiPen()..yellow()),
        TalkerKey.error: (AnsiPen()..red()),
        TalkerKey.exception: (AnsiPen()..red()),
        TalkerKey.critical: (AnsiPen()..red()),
        TalkerKey.route: (AnsiPen()..magenta()),
      },
    ),
  );

  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      await initSupabase();
      setupTalkerLogInterceptor();
      await setupErrorHooks(talker, catchFlutterErrors: true);
      talker.info('App started - IELTS Band Up');
      runApp(App(talker: talker));
    },
    (Object error, StackTrace stack) {
      talker.handle(error, stack, 'Uncaught app exception');
    },
    zoneSpecification: createTalkerZoneSpecification(talker),
  );
}
