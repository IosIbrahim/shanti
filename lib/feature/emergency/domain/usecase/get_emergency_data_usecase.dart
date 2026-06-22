import '../../../../core/core.dart';
import '../entity/emergency_data.dart';
import '../repository/emergency_repository.dart';

class GetEmergencyDataUseCase extends UseCase<EmergencyData, NoParams> {
  final EmergencyRepository _repository;
  GetEmergencyDataUseCase(this._repository);

  @override
  Future<Result<EmergencyData>> call(NoParams params) =>
      _repository.getEmergencyData();
}
