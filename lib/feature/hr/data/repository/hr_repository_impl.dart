import '../../../../core/core.dart';
import '../../../../core/network/dashboard_request.dart';
import '../../domain/entity/hr_data.dart';
import '../../domain/repository/hr_repository.dart';
import '../hr_api.dart';

class HrRepositoryImpl implements HrRepository {
  final HrApi _api;
  final AppPreferences _prefs;

  HrRepositoryImpl(this._api, this._prefs);

  @override
  Future<Result<HrData>> getHrData() => safeApiCall(() async {
        final session = await _prefs.getUserSession();
        final request = DashboardRequest.fromSession(
          session,
          instance<DashboardFilterStore>().filter,
        );
        final response = await _api.getHrDashboard(request);
        return response.toDomain();
      });
}
