import '../../../../core/core.dart';
import '../entity/outpatient_data.dart';
import '../repository/outpatient_repository.dart';

class GetOutpatientDataUseCase extends UseCase<OutpatientData, NoParams> {
  final OutpatientRepository _repository;
  GetOutpatientDataUseCase(this._repository);

  @override
  Future<Result<OutpatientData>> call(NoParams params) =>
      _repository.getOutpatientData();
}
