import '../../../../core/core.dart';
import '../entity/inpatient_models.dart';
import '../repository/inpatient_repository.dart';

class GetKpiValuesUseCase extends UseCase<List<KpiValue>, List<String>> {
  final InpatientRepository _repository;
  GetKpiValuesUseCase(this._repository);

  /// [params] is the list of KPI codes to fetch (e.g. ['221', '222']).
  @override
  Future<Result<List<KpiValue>>> call(List<String> params) =>
      _repository.getKpiValues(params);
}
