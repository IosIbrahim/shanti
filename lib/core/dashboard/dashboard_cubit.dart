import 'package:flutter_bloc/flutter_bloc.dart';

/// Base Cubit for the dashboard screens (Outpatient, Emergency, …).
///
/// Centralizes the load lifecycle — show chart loaders, fetch, emit data — so
/// every dashboard screen behaves identically and there is a single place to
/// swap the mock [fetch] for a real use-case/repository call (and to add
/// error handling) later.
///
/// Subclasses keep their own semantic state type [S] (e.g. `EmergencyState`).
abstract class DashboardCubit<S> extends Cubit<S> {
  DashboardCubit(super.initialState);

  /// Returns the current state with its chart sections marked as loading.
  S withChartsLoading();

  /// Fetches the fully-loaded dashboard state (real use-case or mock).
  Future<S> fetch();

  /// Loads the dashboard: emit chart loaders, then the fetched state.
  Future<void> load() async {
    emit(withChartsLoading());
    emit(await fetch());
  }
}
