import '../data/demo.dart';
import 'strings.dart';

/// Words for the fixture's kinds, so a screen never invents its own name
/// for the same thing.
String activityKindLabel(DemoActivityKind kind) => switch (kind) {
      DemoActivityKind.client => S.kindClient,
      DemoActivityKind.payment => S.kindPayment,
      DemoActivityKind.swap => S.kindSwap,
      DemoActivityKind.assignment => S.kindAssignment,
    };
