import '../../../../core/core.dart';
import '../../../../core/network/dashboard_request.dart';
import '../../domain/entity/operating_data.dart';
import '../../domain/repository/operating_repository.dart';
import '../operating_api.dart';

class OperatingRepositoryImpl implements OperatingRepository {
  final OperatingApi _api;
  final AppPreferences _prefs;

  OperatingRepositoryImpl(this._api, this._prefs);

  @override
  Future<Result<OperatingData>> getOperatingData() => safeApiCall(() async {
        final session = await _prefs.getUserSession();
        final request = DashboardRequest.fromSession(
          session,
          instance<DashboardFilterStore>().filter,
        );
        final response = await _api.getOperatingDashboard(request);
        return response.toDomain();
      });
}
