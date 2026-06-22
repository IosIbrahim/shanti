import '../../../../core/core.dart';
import '../../../../core/network/dashboard_request.dart';
import '../../domain/entity/emergency_data.dart';
import '../../domain/repository/emergency_repository.dart';
import '../emergency_api.dart';

class EmergencyRepositoryImpl implements EmergencyRepository {
  final EmergencyApi _api;
  final AppPreferences _prefs;

  EmergencyRepositoryImpl(this._api, this._prefs);

  @override
  Future<Result<EmergencyData>> getEmergencyData() => safeApiCall(() async {
        final session = await _prefs.getUserSession();
        final request = DashboardRequest.fromSession(
          session,
          instance<DashboardFilterStore>().filter,
        );
        final response = await _api.getEmergencyDashboard(request);
        return response.toDomain();
      });
}
