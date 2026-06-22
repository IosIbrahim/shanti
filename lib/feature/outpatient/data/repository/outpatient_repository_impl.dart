import '../../../../core/core.dart';
import '../../../../core/network/dashboard_request.dart';
import '../../domain/entity/outpatient_data.dart';
import '../../domain/repository/outpatient_repository.dart';
import '../outpatient_api.dart';

class OutpatientRepositoryImpl implements OutpatientRepository {
  final OutpatientApi _api;
  final AppPreferences _prefs;

  OutpatientRepositoryImpl(this._api, this._prefs);

  @override
  Future<Result<OutpatientData>> getOutpatientData() => safeApiCall(() async {
        final session = await _prefs.getUserSession();
        final request = DashboardRequest.fromSession(
          session,
          instance<DashboardFilterStore>().filter,
        );
        final response = await _api.getOutpatientDashboard(request);
        return response.toDomain();
      });
}
