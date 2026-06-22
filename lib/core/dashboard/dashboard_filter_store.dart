import 'package:flutter/foundation.dart';

import 'dashboard_filter.dart';

/// Single source of truth for the currently-applied [DashboardFilter].
///
/// Registered as an app-wide singleton so the data layer can read the active
/// filter when building requests, while the presentation layer mutates it from
/// the filter sheet. The selection therefore persists across dashboard screens
/// — pick a branch/period on one dashboard and the next one loads with it too.
class DashboardFilterStore extends ChangeNotifier {
  DashboardFilter _filter = DashboardFilter.initial;

  DashboardFilter get filter => _filter;

  /// Replaces the active filter and notifies listeners. No-op (and no notify)
  /// when the selection is unchanged.
  void apply(DashboardFilter filter) {
    if (filter == _filter) return;
    _filter = filter;
    notifyListeners();
  }

  /// Restores the app default (Today / default branch / no range).
  void reset() => apply(DashboardFilter.initial);
}
