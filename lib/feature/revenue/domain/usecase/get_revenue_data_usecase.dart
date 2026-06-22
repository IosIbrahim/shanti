import '../../../../core/core.dart';
import '../entity/revenue_data.dart';
import '../repository/revenue_repository.dart';

class GetRevenueDataUseCase extends UseCase<RevenueData, NoParams> {
  final RevenueRepository _repository;
  GetRevenueDataUseCase(this._repository);

  @override
  Future<Result<RevenueData>> call(NoParams params) =>
      _repository.getRevenueData();
}
