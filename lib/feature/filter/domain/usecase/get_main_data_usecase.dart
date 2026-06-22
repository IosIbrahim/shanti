import '../../../../core/core.dart';
import '../entity/filter_options.dart';
import '../repository/filter_repository.dart';

class GetMainDataUseCase extends UseCase<MainData, NoParams> {
  final FilterRepository _repository;
  GetMainDataUseCase(this._repository);

  @override
  Future<Result<MainData>> call(NoParams params) => _repository.getMainData();
}
