import '../../../../core/core.dart';
import '../entity/inpatient_models.dart';
import '../repository/inpatient_repository.dart';

/// Fetches the ward + ICU occupancy breakdown in a single call.
class GetUnitsOccupancyUseCase extends UseCase<UnitsOccupancy, NoParams> {
  final InpatientRepository _repository;
  GetUnitsOccupancyUseCase(this._repository);

  @override
  Future<Result<UnitsOccupancy>> call(NoParams params) =>
      _repository.getUnitsOccupancy();
}
