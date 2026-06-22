import '../../../../core/core.dart';
import '../entity/operating_data.dart';
import '../repository/operating_repository.dart';

class GetOperatingDataUseCase extends UseCase<OperatingData, NoParams> {
  final OperatingRepository _repository;
  GetOperatingDataUseCase(this._repository);

  @override
  Future<Result<OperatingData>> call(NoParams params) =>
      _repository.getOperatingData();
}
