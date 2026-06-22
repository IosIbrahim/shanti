import '../../../../core/core.dart';
import '../../../../core/network/dashboard_request.dart';
import '../../domain/entity/inpatient_models.dart';
import '../../domain/repository/inpatient_repository.dart';
import '../inpatient_api.dart';

class InpatientRepositoryImpl implements InpatientRepository {
  final InpatientApi _api;
  final AppPreferences _appPreferences;

  InpatientRepositoryImpl(this._api, this._appPreferences);

  /// Builds the shared request body from an already-loaded [session], with the
  /// active dashboard filter (branch / date-flag / range) overlaid.
  DashboardRequest _build(UserSession? session, {String? kpiCode}) =>
      DashboardRequest.fromSession(
        session,
        instance<DashboardFilterStore>().filter,
        kpiCode: kpiCode,
      );

  @override
  Future<Result<BedCount>> getBedCount() => safeApiCall(() async {
        final session = await _appPreferences.getUserSession();
        final res = await _api.getBedCount(_build(session));
        return res.toDomain();
      });

  @override
  Future<Result<BedStatus>> getCurrentBedStatus() => safeApiCall(() async {
        final session = await _appPreferences.getUserSession();
        final res = await _api.getCurrentBedStatus(_build(session));
        return res.toDomain();
      });

  @override
  Future<Result<UnitsOccupancy>> getUnitsOccupancy() => safeApiCall(() async {
        final session = await _appPreferences.getUserSession();
        final res = await _api.getCurrentBedStatusData(_build(session));
        return UnitsOccupancy(
          wards: res.wards.map((e) => e.toDomain()).toList(),
          icus: res.icus.map((e) => e.toDomain()).toList(),
        );
      });

  @override
  Future<Result<List<KpiValue>>> getKpiValues(List<String> codes) async {
    // Fetch each KPI in parallel as an independent Result, tagging each with
    // the requested code so the row can place it in the correct tile. A single
    // failing KPI must not blank the whole row, so we collect the successes and
    // only surface an error when *every* request failed. The session is read
    // once here and shared across every request rather than per code.
    final session = await _appPreferences.getUserSession();
    final results = await Future.wait(
      codes.map((code) => safeApiCall(() async {
            final res = await _api.getKpiValues(_build(session, kpiCode: code));
            return res.toDomain(code);
          })),
    );

    final values = <KpiValue>[];
    Failure? lastFailure;
    for (final result in results) {
      switch (result) {
        case Success(:final value):
          values.add(value);
        case Error(:final failure):
          lastFailure = failure;
      }
    }

    if (values.isEmpty && lastFailure != null) {
      return Error(lastFailure);
    }
    return Success(values);
  }
}
