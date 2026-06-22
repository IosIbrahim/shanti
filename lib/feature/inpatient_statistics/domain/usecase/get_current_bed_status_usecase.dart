import '../../../../core/core.dart';
import '../entity/inpatient_models.dart';
import '../repository/inpatient_repository.dart';

class GetCurrentBedStatusUseCase extends UseCase<BedStatus, NoParams> {
  final InpatientRepository _repository;
  GetCurrentBedStatusUseCase(this._repository);

  @override
  Future<Result<BedStatus>> call(NoParams params) =>
      _repository.getCurrentBedStatus();
}
