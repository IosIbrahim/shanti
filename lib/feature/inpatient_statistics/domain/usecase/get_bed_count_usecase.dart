import '../../../../core/core.dart';
import '../entity/inpatient_models.dart';
import '../repository/inpatient_repository.dart';

class GetBedCountUseCase extends UseCase<BedCount, NoParams> {
  final InpatientRepository _repository;
  GetBedCountUseCase(this._repository);

  @override
  Future<Result<BedCount>> call(NoParams params) => _repository.getBedCount();
}
