import '../../../../core/core.dart';
import '../entity/emergency_data.dart';

abstract class EmergencyRepository {
  Future<Result<EmergencyData>> getEmergencyData();
}
