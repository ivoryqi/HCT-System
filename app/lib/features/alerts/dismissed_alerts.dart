import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/demo.dart';

/// Alerts hidden on this device, and nowhere else.
///
/// Nothing is written: the database is out of scope, so hiding an alert
/// keeps it out of the list for as long as the app runs and no longer.
/// Every screen that lists alerts reads this one set, so the home card and
/// the alerts screen cannot disagree about what was dismissed.
final dismissedAlertsProvider =
    NotifierProvider<DismissedAlerts, Set<DemoAlert>>(DismissedAlerts.new);

class DismissedAlerts extends Notifier<Set<DemoAlert>> {
  @override
  Set<DemoAlert> build() => const {};

  void hide(DemoAlert alert) => state = {...state, alert};

  void restore(DemoAlert alert) => state = {...state}..remove(alert);
}
