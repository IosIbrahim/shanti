import '../../../../core/core.dart';
import '../entity/hr_data.dart';
import '../repository/hr_repository.dart';

class GetHrDataUseCase extends UseCase<HrData, NoParams> {
  final HrRepository _repository;
  GetHrDataUseCase(this._repository);

  @override
  Future<Result<HrData>> call(NoParams params) => _repository.getHrData();
}
