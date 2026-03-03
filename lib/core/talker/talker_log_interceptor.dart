import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// Redirect all print/debugPrint to Talker for unified logging
void setupTalkerLogInterceptor() {
  debugPrint = (String? message, {int? wrapWidth}) {
    if (message != null && message.isNotEmpty) {
      // ignore: avoid_print - Intentional: use print so Zone intercepts and forwards to Talker
      print(message);
    }
  };
}

/// ZoneSpecification to intercept print() and forward to Talker
ZoneSpecification createTalkerZoneSpecification(Talker talker) {
  return ZoneSpecification(
    print: (self, parent, zone, line) {
      // Log from Talker - pass through to console, do not forward (avoid loop)
      if (line.contains('[Talker]')) {
        parent.print(zone, line);
        return;
      }
      // Log from other libraries - forward to Talker, do not print directly
      talker.verbose('[External] $line');
    },
  );
}
