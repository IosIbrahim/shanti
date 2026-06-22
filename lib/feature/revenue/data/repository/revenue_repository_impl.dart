import '../../../../core/core.dart';
import '../../../../core/network/dashboard_request.dart';
import '../../domain/entity/revenue_data.dart';
import '../../domain/repository/revenue_repository.dart';
import '../revenue_api.dart';

class RevenueRepositoryImpl implements RevenueRepository {
  final RevenueApi _api;
  final AppPreferences _prefs;

  RevenueRepositoryImpl(this._api, this._prefs);

  @override
  Future<Result<RevenueData>> getRevenueData() => safeApiCall(() async {
        final session = await _prefs.getUserSession();
        final request = DashboardRequest.fromSession(
          session,
          instance<DashboardFilterStore>().filter,
        );
        final response = await _api.getRevenueDashboard(request);
        return response.toDomain();
      });
}
