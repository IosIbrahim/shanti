import '../../../../core/core.dart';
import '../entity/hr_data.dart';

abstract class HrRepository {
  Future<Result<HrData>> getHrData();
}
