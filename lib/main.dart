import 'dart:async';

import 'package:flutter/material.dart';
import 'package:talker_flutter/talker_flutter.dart';

import 'app.dart';
import 'core/talker/talker_log_interceptor.dart';

void main() {
  final talker = TalkerFlutter.init();

  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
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
