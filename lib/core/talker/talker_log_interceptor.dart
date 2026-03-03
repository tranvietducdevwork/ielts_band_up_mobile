import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// Chuyển mọi print/debugPrint sang Talker để log thống nhất
void setupTalkerLogInterceptor() {
  debugPrint = (String? message, {int? wrapWidth}) {
    if (message != null && message.isNotEmpty) {
      // ignore: avoid_print - Cố ý dùng print để Zone intercept chuyển sang Talker
      print(message);
    }
  };
}

/// ZoneSpecification để intercept print() và forward sang Talker
ZoneSpecification createTalkerZoneSpecification(Talker talker) {
  return ZoneSpecification(
    print: (self, parent, zone, line) {
      // Log từ Talker - cho qua console, không forward (tránh loop)
      if (line.contains('[Talker]')) {
        parent.print(zone, line);
        return;
      }
      // Log từ thư viện khác - chuyển sang Talker, không in trực tiếp
      talker.verbose('[External] $line');
    },
  );
}
