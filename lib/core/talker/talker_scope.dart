import 'package:flutter/material.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// InheritedWidget to provide Talker down the widget tree
/// Usage: TalkerScope.of(context).info('message')
class TalkerScope extends InheritedWidget {
  const TalkerScope({
    required this.talker,
    required super.child,
    super.key,
  });

  final Talker talker;

  static Talker of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<TalkerScope>();
    assert(scope != null, 'TalkerScope not found. Wrap app with TalkerScope.');
    return scope!.talker;
  }

  @override
  bool updateShouldNotify(TalkerScope oldWidget) => talker != oldWidget.talker;
}
